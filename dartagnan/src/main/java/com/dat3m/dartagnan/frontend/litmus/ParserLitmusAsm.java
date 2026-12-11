package com.dat3m.dartagnan.frontend.litmus;

import com.dat3m.dartagnan.exception.AbortErrorListener;
import com.dat3m.dartagnan.exception.ParsingException;
import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.ExpressionFactory;
import com.dat3m.dartagnan.expression.type.FunctionType;
import com.dat3m.dartagnan.expression.type.IntegerType;
import com.dat3m.dartagnan.expression.type.TypeFactory;
import com.dat3m.dartagnan.frontend.ParserInterface;
import com.dat3m.dartagnan.frontend.llvm.asm.ParserAsm;
import com.dat3m.dartagnan.parsers.LitmusAsm;
import com.dat3m.dartagnan.parsers.LitmusAsm.*;
import com.dat3m.dartagnan.parsers.LitmusAsmBaseVisitor;
import com.dat3m.dartagnan.parsers.LitmusAsmLexer;
import com.dat3m.dartagnan.program.Entrypoint;
import com.dat3m.dartagnan.program.Function;
import com.dat3m.dartagnan.program.Program;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.Thread;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.EventFactory;
import com.dat3m.dartagnan.program.memory.FinalMemoryValue;
import com.dat3m.dartagnan.program.memory.Memory;
import com.dat3m.dartagnan.program.memory.MemoryObject;
import org.antlr.v4.runtime.CharStream;
import org.antlr.v4.runtime.CharStreams;
import org.antlr.v4.runtime.CommonTokenStream;
import org.antlr.v4.runtime.DiagnosticErrorListener;
import org.antlr.v4.runtime.Token;
import org.antlr.v4.runtime.tree.TerminalNode;

import java.math.BigInteger;
import java.util.ArrayList;
import java.util.List;

import static com.dat3m.dartagnan.program.Program.SpecificationType.*;

class ParserLitmusAsm implements ParserInterface<Program> {

    private static final TypeFactory types = TypeFactory.getInstance();
    private static final ExpressionFactory expressions = ExpressionFactory.getInstance();

    private final ParserAsmSupplier asmParser;
    private final IntegerType archType;

    ParserLitmusAsm(ParserAsmSupplier asmParser, boolean mode32) {
        this.asmParser = asmParser;
        this.archType = types.getIntegerType(mode32 ? 32 : 64);
    }

    interface ParserAsmSupplier {
        ParserAsm create(Function function);
    }

    @Override
    public Program parse(CharStream charStream) {
        final var lexer = new LitmusAsmLexer(charStream);
        lexer.addErrorListener(new AbortErrorListener());
        lexer.addErrorListener(new DiagnosticErrorListener(true));
        final var parser = new LitmusAsm(new CommonTokenStream(lexer));
        parser.addErrorListener(new AbortErrorListener());
        parser.addErrorListener(new DiagnosticErrorListener(true));
        final var program = new Program(new Memory(), Program.SourceLanguage.LITMUS);//TODO name
        final MainContext main = parser.main();
        parseThreads(program, main.threads());
        parseDeclarators(program, main.declarators());
        parseInstructions(program, main.instructions(), asmParser);
        parseLocations(program, main.locations());
        parseFilter(program, main.filter());
        parseAssertion(program, main.assertion());
        program.setEntrypoint(new Entrypoint.Resolved());
        program.getMemory().getObjects().forEach(object -> {
            if (object.getInitializedFields().isEmpty()) {
                object.setInitialValue(0, expressions.makeZero(types.getIntegerType(bits(object))));
            }
        });
        return program;
    }

    private void parseDeclarators(Program program, DeclaratorsContext ctx) {
        for (DeclaratorContext declarator : ctx.declarator()) {
            switch (declarator) {
                case DeclaratorArrayContext c -> declareArray(program, c);
                case DeclaratorObjectContext c -> declareObject(program, c);
                case DeclaratorRegisterContext c -> declareRegister(program, c);
                default -> {}
            }
        }
    }

    private void declareArray(Program program, DeclaratorArrayContext ctx) {
        final IntegerType type = type(ctx.type);
        final long arraySize = Long.parseLong(ctx.size.getText());
        //TODO check for redefinition
        final MemoryObject array = program.getMemory().allocate(arraySize * types.getMemorySizeInBytes(type));
        array.setName(ctx.object().getText());
    }

    private void declareObject(Program program, DeclaratorObjectContext ctx) {
        final IntegerType type = type(ctx.type);
        final Expression value = constant(program, ctx.constant(), type);
        //TODO check for redefinition
        final MemoryObject location = program.getMemory().allocate(types.getMemorySizeInBytes(type));
        location.setName(ctx.object().getText());
        location.setInitialValue(0, value != null ? value : expressions.makeZero(type));
    }

    private void declareRegister(Program program, DeclaratorRegisterContext ctx) {
        //FIXME we ignore type specifiers, as some litmus tests violate the architecture's type system.
        // e.g. `uint32_t X1` on AArch64.
        final IntegerType type = archType;
        final Expression value = constant(program, ctx.constant(), type);
        final Thread thread = parseThreadFromRegister(ctx.register(), program);
        final Register register = thread.getOrNewRegister(ctx.register().name.getText().toUpperCase(), type);
        if (value != null) {
            thread.append(EventFactory.newLocal(register, value));
        }
    }

    private Expression constant(Program program, ConstantContext ctx, IntegerType type) {
        if (ctx == null) {
            return null;
        }
        if (ctx.location() != null) {
            final String name = ctx.location().getText();
            final MemoryObject foundObject =
                    program.getMemory().getObjects().stream().filter(o -> name.equals(o.getName())).findAny()
                            .orElse(null);
            if (foundObject != null) {
                return foundObject;
            }
            final MemoryObject newObject = program.getMemory().allocate(types.getMemorySizeInBytes(archType));
            newObject.setName(name);
            newObject.setInitialValue(0, expressions.makeZero(archType));
            return newObject;
        }
        return parseLiteral(ctx.literal(), type);
    }

    private IntegerType type(Token identifier) {
        if (identifier == null) {
            return archType;
        }
        return switch (identifier.getText()) {
            case "uint8_t" -> types.getIntegerType(8);
            case "uint16_t" -> types.getIntegerType(16);
            case "uint32_t" -> types.getIntegerType(32);
            case "uint64_t" -> types.getIntegerType(64);
            default -> throw new UnsupportedOperationException("type identifier %s".formatted(identifier.getText()));
        };
    }

    private static void parseThreads(Program program, ThreadsContext ctx) {
        final List<TerminalNode> declarators = ctx.Thread();
        final FunctionType threadType = types.getFunctionType(types.getVoidType(), List.of());
        for (int i = 0; i < declarators.size(); i++) {
            final String name = declarators.get(i).getText();
            final Thread thread = new Thread(name, threadType, List.of(), i, EventFactory.newThreadStart(null));
            program.addThread(thread);
        }
    }

    private static void parseInstructions(Program program, InstructionsContext ctx, ParserAsmSupplier assembler) {
        final var threads = new StringBuilder[program.getThreads().size()];
        for (int i = 0; i < threads.length; i++) {
            threads[i] = new StringBuilder();
        }
        for (InstructionRowContext row : ctx.instructionRow()) {
            final List<InstructionContext> cells = row.instruction();
            for (int i = 0; i < threads.length; i++) {
                final String text = cells.get(i).getText();
                threads[i].append(text).append('\n');
            }
        }
        for (int i = 0; i < threads.length; i++) {
            final Thread thread = program.getThreads().get(i);
            final ParserAsm parser = assembler.create(thread);
            final List<Event> events = parser.parse(CharStreams.fromString(threads[i].toString()));
            thread.append(events);
        }
    }

    private static void parseLocations(Program program, LocationsContext locations) {
        if (locations == null) {
            return;
        }
        final var programLocations = new ArrayList<Expression>();
        for (final LocationContext location : locations.location()) {
            if (location.object() != null) {
                final MemoryObject base = parseObject(location.object(), program);
                final var value = new FinalMemoryValue(types.getIntegerType(bits(base)), base, 0);
                programLocations.add(expressions.makeNamedExpression(base.getName(), value));
            } else {
                assert location.register() != null;
                programLocations.add(parseRegister(location.register(), program));
            }
        }
        program.setLocations(programLocations);
    }

    private static void parseFilter(Program program, FilterContext filter) {
        if (filter != null) {
            program.setFilterSpecification(filter.condition().accept(new ConditionVisitor(program)));
        }
    }

    private static void parseAssertion(Program program, AssertionContext ctx) {
        if (ctx != null) {
            final boolean exists = ctx.Exists() != null || ctx.Final() != null;
            final boolean notExists = ctx.Notexists() != null;
            final boolean forall = ctx.Forall() != null;
            if (!exists && !notExists && !forall) {
                throw new ParsingException("Unrecognised assertion type");
            }
            final Program.SpecificationType type = exists ? EXISTS : notExists ? NOT_EXISTS : FORALL;
            program.setSpecification(type, ctx.condition().accept(new ConditionVisitor(program)));
        }
    }

    private static final class ConditionVisitor extends LitmusAsmBaseVisitor<Expression> {

        private final Program program;

        private ConditionVisitor(Program p) { program = p; }

        @Override
        public Expression visitConditionPar(ConditionParContext ctx) {
            return ctx.condition().accept(this);
        }

        @Override
        public Expression visitConditionNot(ConditionNotContext ctx) {
            return expressions.makeNot(ctx.condition().accept(this));
        }

        @Override
        public Expression visitConditionAnd(ConditionAndContext ctx) {
            return expressions.makeAnd(ctx.condition(0).accept(this), ctx.condition(1).accept(this));
        }

        @Override
        public Expression visitConditionOr(ConditionOrContext ctx) {
            return expressions.makeOr(ctx.condition(0).accept(this), ctx.condition(1).accept(this));
        }

        @Override
        public Expression visitConditionEq(ConditionEqContext ctx) {
            final Expression lhs = parseValue(ctx.lvalue(), false);
            return expressions.makeEQ(lhs, parseValue(ctx.rvalue(), lhs));
        }

        private Expression parseValue(LvalueContext ctx, boolean right) {
            final RegisterContext register = ctx.register();
            if (register != null) {
                return parseRegister(register, program);
            }
            final MemoryObject base = parseObject(ctx.object(), program);
            if (right) {
                assert base != null;
                return base;
            }
            final int offset = ctx.Digits() == null ? 0 : Integer.parseInt(ctx.Digits().getText());
            final IntegerType type = types.getIntegerType(Math.min(64, bits(base)));
            return new FinalMemoryValue(type, base, offset);
        }

        private Expression parseValue(RvalueContext ctx, Expression lhs) {
            final var type = lhs.getType() instanceof IntegerType t ? t : null;
            return ctx.lvalue() != null ? parseValue(ctx.lvalue(), true) : parseLiteral(ctx.literal(), type);
        }
    }

    private static int bits(MemoryObject object) {
        return 8 * object.getKnownSize().intValueExact();
    }

    private static MemoryObject parseObject(ObjectContext ctx, Program program) {
        final String name = ctx.name.getText();
        return program.getMemory().getObjects().stream()
                .filter(o -> o.hasName() && o.getName().equals(name))
                .findAny().orElse(null);
    }

    private static Expression parseLiteral(LiteralContext ctx, IntegerType type) {
        final String text = ctx.getText();
        if (ctx.Hexdigits() != null) {
            return expressions.makeValue(new BigInteger(text.substring(2), 16), type);
        }
        return expressions.makeValue(new BigInteger(text), type);
    }

    private static Register parseRegister(RegisterContext register, Program program) {
        return parseThreadFromRegister(register, program).getRegister(register.name.getText().toUpperCase());
    }

    private static Thread parseThreadFromRegister(RegisterContext register, Program program) {
        if (register.threadId != null) {
            return program.getThreads().get(Integer.parseInt(register.threadId.getText()));
        }
        final String name = register.threadName.getText();
        return program.getThreads().stream()
                .filter(t -> name.equals(t.getName()))
                .findAny().orElseThrow();
    }
}
