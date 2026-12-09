package com.dat3m.dartagnan.frontend.llvm;

import com.dat3m.dartagnan.configuration.Arch;
import com.dat3m.dartagnan.exception.ParsingException;
import com.dat3m.dartagnan.expression.*;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.expression.type.*;
import com.dat3m.dartagnan.frontend.llvm.asm.*;
import com.dat3m.dartagnan.metadata.Metadata;
import com.dat3m.dartagnan.metadata.SourceLocation;
import com.dat3m.dartagnan.parsers.LLVMIRParser.*;
import com.dat3m.dartagnan.parsers.LLVMIRBaseVisitor;
import com.dat3m.dartagnan.frontend.utils.ProgramBuilder;
import com.dat3m.dartagnan.program.Entrypoint;
import com.dat3m.dartagnan.program.Function;
import com.dat3m.dartagnan.program.Program;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.EventFactory;
import com.dat3m.dartagnan.program.event.Tag;
import com.dat3m.dartagnan.program.event.core.Label;
import com.dat3m.dartagnan.program.event.core.Local;
import com.dat3m.dartagnan.program.memory.Memory;
import com.dat3m.dartagnan.program.memory.MemoryObject;
import com.dat3m.dartagnan.utils.OperatingSystem;
import com.google.common.base.Preconditions;
import com.google.common.collect.ImmutableList;
import com.google.common.collect.ImmutableSet;
import com.google.common.collect.Lists;
import org.antlr.v4.runtime.CharStream;
import org.antlr.v4.runtime.CharStreams;
import org.antlr.v4.runtime.ParserRuleContext;
import org.antlr.v4.runtime.Token;
import org.antlr.v4.runtime.misc.Interval;
import org.antlr.v4.runtime.tree.TerminalNode;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.math.BigDecimal;
import java.math.BigInteger;
import java.nio.file.Path;
import java.util.*;
import java.util.stream.Collectors;
import java.util.stream.IntStream;

import static com.dat3m.dartagnan.expression.utils.ExpressionHelper.isAggregateLike;
import static com.dat3m.dartagnan.program.event.EventFactory.*;
import static com.google.common.base.Preconditions.checkState;
import static com.google.common.base.Verify.verify;

public class VisitorLlvm extends LLVMIRBaseVisitor<Expression> {

    private static final Logger logger = LoggerFactory.getLogger(VisitorLlvm.class);
    private static final String DEFAULT_ENTRY_FUNCTION = "main";

    // Global context
    private final Program program;
    private final TypeFactory types = TypeFactory.getInstance();
    private final ExpressionFactory expressions = ExpressionFactory.getInstance();
    private final Type pointerType;
    private final IntegerType integerType;
    private final Map<String, Expression> constantMap = new HashMap<>();
    private final Map<String, TypeDefContext> typeDefinitionMap = new HashMap<>();
    private final DataLayout dataLayout;
    private final Map<String, ParsedType> typeMap = new HashMap<>();
    private final Map<String, MdNode> metadataSymbolTable = new LinkedHashMap<>();
    private int functionCounter;
    // Nonnull, if the visitor is inside a function body.
    private Function function;
    private final Map<String, Block> basicBlocks = new HashMap<>();
    private final Map<String, Map<String, List<Event>>> phiNodes = new HashMap<>();
    // Nonnull, if the visitor is inside a basic block.
    private Block block;
    // Nonnull, if the visitor is inside a value instruction.  Resolve overloading, like in literals.
    private Type expectedType;
    // Nonnull, if the visitor is inside a named instruction.
    private String currentRegisterName;
    // Nonnull, if a type has been parsed.
    private ParsedType parsedType;

    public VisitorLlvm(CompilationUnitContext ctx) {
        dataLayout = parseDataLayout(ctx);
        program = new Program(new Memory(dataLayout.bigEndian, dataLayout.pointerSize),
                Program.SourceLanguage.LLVM);
        pointerType = program.getPointerType();
        integerType = program.getArchType();
    }

    private static DataLayout parseDataLayout(CompilationUnitContext ctx) {
        final String targetDataLayout = ctx.topLevelEntity().stream()
                .map(TopLevelEntityContext::targetDef)
                .map(t -> t == null ? null : t.targetDataLayout())
                .filter(Objects::nonNull)
                .findFirst()
                .map(c -> c.StringLit().getText())
                .map(s -> s.substring(1, s.length() - 1))
                .orElse("");
        return new DataLayout(targetDataLayout);
    }

    public Program buildProgram() {
        ProgramBuilder.processAfterParsing(program);
        return program;
    }

    @Override
    public Expression visitCompilationUnit(CompilationUnitContext ctx) {
        // Create the metadata mapping beforehand, so that instructions can get all attachments.
        // Also parse all type definitions.
        for (final TopLevelEntityContext entity : ctx.topLevelEntity()) {
            if (entity.metadataDef() != null) {
                entity.accept(this);
            }
            if (entity.typeDef() != null) {
                entity.accept(this);
            }
        }

        // Declare all globals (functions and variables).
        for (final TopLevelEntityContext entity : ctx.topLevelEntity()) {
            if (entity.funcDecl() != null) {
                visitFuncHeader(entity.funcDecl().funcHeader());
            }
            if (entity.funcDef() != null) {
                visitFuncHeader(entity.funcDef().funcHeader());
            }
            if (entity.globalDef() != null) {
                visitGlobalDeclaration(entity.globalDef());
            }
        }

        // Parse global definitions after declarations.
        for (final TopLevelEntityContext entity : ctx.topLevelEntity()) {
            if (entity.globalDef() != null) {
                visitGlobalDef(entity.globalDef());
            }
        }

        // Parse definitions
        for (final TopLevelEntityContext entity : ctx.topLevelEntity()) {
            if (entity.metadataDef() == null &&
                    entity.globalDef() == null &&
                    entity.typeDef() == null &&
                    entity.funcDecl() == null) {
                entity.accept(this);
            }
        }
        return null;
    }

    // ----------------------------------------------------------------------------------------------------------------
    // Top Level Entities

    @Override
    public Expression visitTargetTriple(TargetTripleContext ctx) {
        final String triple = parseQuotedString(ctx.StringLit());
        program.setArch(parseTargetArch(triple));
        final Program.TargetSystem targetSystem = parseTargetSystem(triple);
        if (targetSystem != null) {
            program.setMetadata(targetSystem);
        } else {
            logger.warn("Unrecognized target system in target triple \"{}\".", triple);
        }
        return null;
    }

    // see https://llvm.org/doxygen/Triple_8cpp_source.html#l00596
    private static Arch parseTargetArch(String triple) {
        final String[] components = triple.split("-");
        final String archComponent = components.length == 0 ? "unknown" : components[0].toLowerCase();
        if (archComponent.startsWith("aarch64") || archComponent.startsWith("arm64")) {
            return Arch.ARM8;
        }
        if (archComponent.startsWith("arm")) {
            return Arch.ARM7;
        }
        if (archComponent.startsWith("powerpc") || archComponent.startsWith("ppc")) {
            return Arch.POWER;
        }
        if (archComponent.startsWith("riscv")) {
            return Arch.RISCV;
        }
        if (archComponent.startsWith("x86") || archComponent.startsWith("i386")) {
            return Arch.TSO;
        }
        logger.warn("Unrecognized target architecture in target triple \"{}\"", triple);
        return Arch.C11;
    }

    // Target triples have the shape <arch>-<vendor>-<os>[-<environment>], e.g.,
    // "x86_64-pc-linux-gnu", "arm64-apple-macosx14.0.0", or "x86_64-pc-windows-msvc".
    // The vendor component may be omitted, so we inspect all components after the architecture.
    private static Program.TargetSystem parseTargetSystem(String triple) {
        final String[] components = triple.toLowerCase().split("-");
        for (int i = 1; i < components.length; i++) {
            final String c = components[i];
            if (c.startsWith("linux")) {
                return new Program.TargetSystem(OperatingSystem.LINUX);
            }
            if (c.startsWith("macos") || c.startsWith("darwin")) {
                return new Program.TargetSystem(OperatingSystem.MACOS);
            }
            if (c.startsWith("windows") || c.startsWith("win32") || c.startsWith("mingw")) {
                return new Program.TargetSystem(OperatingSystem.WINDOWS);
            }
        }
        return null;
    }

    @Override
    public Expression visitTypeDef(TypeDefContext ctx) {
        final String name = localIdent(ctx.LocalIdent());
        typeDefinitionMap.put(name, ctx);
        return null;
    }

    @Override
    public Expression visitFuncHeader(FuncHeaderContext ctx) {
        final String name = globalIdent(ctx.GlobalIdent());
        final Type returnType = parseType(ctx.type());
        final List<Type> parameterTypes = new ArrayList<>();
        final List<String> parameterNames = new ArrayList<>();
        int unnamedParameters = 0;
        for (ParamContext parameter : ctx.params().param()) {
            if (parameter.type().getText().equals("metadata")) {
                //TODO also declare this.
                return null;
            }
            parameterTypes.add(parseType(parameter.type()));
            final String parameterName = parameter.LocalIdent() != null ?
                    localIdent(parameter.LocalIdent()) :
                    "dummy_" + (unnamedParameters++);
            parameterNames.add(adjustRegisterName(parameterName));
        }
        final boolean isVarArgs = ctx.params().ellipsis != null;
        final FunctionType functionType = types.getFunctionType(returnType, parameterTypes, isVarArgs);
        //TODO there are more attributes in ctx
        final var declaredFunction = new Function(name, functionType, parameterNames, functionCounter++, null);

        program.addFunction(declaredFunction);
        constantMap.put(name, declaredFunction);

        if (name.equals(DEFAULT_ENTRY_FUNCTION)) {
            program.setEntrypoint(new Entrypoint.Simple(declaredFunction));
        }
        return null;
    }

    @Override
    public Expression visitFuncDecl(FuncDeclContext ctx) {
        // Do nothing, already declared from visitFuncHeader
        return null;
    }

    @Override
    public Expression visitFuncDef(FuncDefContext ctx) {
        // Assert the function was already declared from visitFuncHeader
        final String name = globalIdent(ctx.funcHeader().GlobalIdent());
        function = program.getFunctionByName(name).orElseThrow();
        // The grammar requires at least one block, thus an entry and an exit.
        for (final BasicBlockContext basicBlockContext : ctx.funcBody().basicBlock()) {
            block = getBlock(basicBlockContext.LabelIdent());
            final List<Metadata> blockHeaderMetadata;
            if (!basicBlockContext.instruction().isEmpty()) {
                blockHeaderMetadata = parseMetadataAttachment(basicBlockContext.instruction(0).metadataAttachment());
            } else {
                blockHeaderMetadata = parseMetadataAttachment(basicBlockContext.terminator().metadataAttachment());
            }
            blockHeaderMetadata.forEach(block.label::setMetadata);
            for (final InstructionContext instructionContext : basicBlockContext.instruction()) {
                parseBlockInstructionWithMetadata(instructionContext, instructionContext.metadataAttachment());
            }
            parseBlockInstructionWithMetadata(basicBlockContext.terminator(), basicBlockContext.terminator().metadataAttachment());
            // We copy the source information of the first block event to the block label.
            // This might give slightly wrong source information for labels.
            block.label.copyMetadataFrom(block.events.getFirst(), SourceLocation.class);
            block = null;
        }
        //TODO validate: all basic blocks have a terminator, there is one entry, at least one exit, etc.
        for (final BasicBlockContext basicBlockContext : ctx.funcBody().basicBlock()) {
            final Block block = getBlock(basicBlockContext.LabelIdent());
            function.append(block.label);
            for (final Event event : block.events) {
                function.append(event);
            }

            final Event terminator = block.events.getLast();
            for (final Map.Entry<String, List<Event>> phiNode : phiNodes.getOrDefault(block.name, Map.of()).entrySet()) {
                for (Event event : sequentializePhiAssignments(phiNode.getValue())) {
                    event.copyAllMetadataFrom(terminator);
                    function.append(event);
                }
                final Event gotoTargetBlock = newGoto(basicBlocks.get(phiNode.getKey()).label);
                gotoTargetBlock.copyAllMetadataFrom(terminator);
                function.append(gotoTargetBlock);
            }
        }
        function.validate();
        function = null;
        basicBlocks.clear();
        phiNodes.clear();
        return null;
    }

    private void parseBlockInstructionWithMetadata(ParserRuleContext instructionCtx,
                                                   List<MetadataAttachmentContext> metadataContexts) {
        final List<Metadata> currentMetadata = parseMetadataAttachment(metadataContexts);
        final int prevBlockSize = block.events.size();
        instructionCtx.accept(this);
        block.events.subList(prevBlockSize, block.events.size()).forEach(
                e -> currentMetadata.forEach(e::setMetadata)
        );
    }

    private Block getBlock(TerminalNode node) {
        final String ident = node == null ? null : node.getText();
        assert ident == null || ident.endsWith(":");
        // In serialized form, only the entry block should be able to omit its label.
        // The label is named using a counter for temporaries, which resets for each function.
        // see https://llvm.org/docs/LangRef.html#functions
        // This code assumes that all function parameters are also using this counter.
        final String labelName = ident == null ?
                String.valueOf(function.getParameterRegisters().size()) :
                //FIXME this replacing avoids conflicts with LoopAnalysis
                ident.substring(0, ident.length() - 1).replace(".loop", ".\\loop");
        return getBlock(labelName);
    }

    public void visitGlobalDeclaration(GlobalDefContext ctx) {
        checkPointerAddressSpace(ctx.addrSpace());
        final String name = globalIdent(ctx.GlobalIdent());
        check(!constantMap.containsKey(name), "Redeclared constant in %s.", ctx);
        final ParsedType type = parseTypeLayout(ctx.type());
        final int size = type.allocationSize();
        if (size > 0) {
            final AlignContext explicitAlignment = ctx.globalField().stream()
                    .map(GlobalFieldContext::align).filter(Objects::nonNull).findFirst().orElse(null);
            final long alignment = getAllocationAlignment(type, explicitAlignment);
            final MemoryObject globalObject = program.getMemory().allocate(size, alignment);
            globalObject.setName(name);
            if (ctx.threadLocal() != null) {
                globalObject.setIsThreadLocal(true);
            }
            // TODO: mark the global as constant, if possible.
            constantMap.put(name, globalObject);
            return;
        }
        throw new ParsingException(String.format("Cannot compute memory size for '%s'", name));
    }

    @Override
    public Expression visitGlobalDef(GlobalDefContext ctx) {
        final String name = globalIdent(ctx.GlobalIdent());
        final MemoryObject globalObject = (MemoryObject) constantMap.get(name);
        final Type type = parseType(ctx.type());
        final boolean isExternal = ctx.externalLinkage() != null;
        final boolean hasInitializer = ctx.constant() != null;

        check (!(isExternal && hasInitializer), "External global cannot have initializer: %s", ctx);
        check (isExternal || hasInitializer, "Global without initializer; %s", ctx);

        final Expression value;
        value = hasInitializer ? checkExpression(type, ctx.constant()) : program.newConstant(type);
        globalObject.setInitialValue(0, value);
        return null;
    }

    private Block getBlock(String label) {
        return basicBlocks.computeIfAbsent(label,
                k -> {
                    final Label l = newLabel("l" + k);
                    l.setFunction(function);
                    return new Block(k, l, new ArrayList<>());
                });
    }

    private List<Metadata> parseMetadataAttachment(List<MetadataAttachmentContext> metadataAttachmentContexts) {
        if (metadataAttachmentContexts.isEmpty()) {
            return List.of();
        }

        final List<Metadata> metadata = new ArrayList<>();
        //FIXME: This code only looks for DILocation metadata,
        // and it only extracts the information needed to construct SourceLocation metadata
        for (MetadataAttachmentContext metadataCtx:  metadataAttachmentContexts) {
            MdNode mdNode = (MdNode) metadataCtx.accept(this);
            assert mdNode instanceof MdReference;
            mdNode = metadataSymbolTable.get(((MdReference) mdNode).mdName());

            if (mdNode instanceof SpecialMdTupleNode diLocationNode && diLocationNode.nodeType() == SpecialMdTupleNode.Type.DILocation) {
                SpecialMdTupleNode scope = diLocationNode;
                while (scope.getField("scope").isPresent()) {
                    scope = (SpecialMdTupleNode) metadataSymbolTable.get(scope.<MdReference>getField("scope").orElseThrow().mdName());
                }
                assert scope.nodeType() == SpecialMdTupleNode.Type.DIFile;
                // https://llvm.org/docs/LangRef.html#difile suggests that "file" and "directory" 
                // are mandatory fields and thus the ElseThrow
                final String filename = scope.<MdGenericValue<String>>getField("filename").orElseThrow().value();
                final String directory = scope.<MdGenericValue<String>>getField("directory").orElseThrow().value();
                // Field "line" is optional. When missing we assume value 0
                final int lineNumber = diLocationNode.<MdGenericValue<BigInteger>>getField("line")
                        .orElse(new MdGenericValue<>(BigInteger.ZERO)).value().intValue();
                metadata.add(new SourceLocation.Generic(Path.of(directory, filename), lineNumber));
            }
        }

        return metadata;
    }

    // ----------------------------------------------------------------------------------------------------------------
    // Terminators

    @Override
    public Expression visitBrTerm(BrTermContext ctx) {
        block.events.add(newGoto(getJumpLabel(ctx.label())));
        return null;
    }

    @Override
    public Expression visitCondBrTerm(CondBrTermContext ctx) {
        final Type type = parseIntType(ctx.IntType());
        final Expression guard = checkExpression(type, ctx.value());
        final Expression cast = expressions.makeBooleanCast(guard);
        block.events.add(newJump(cast, getJumpLabel(ctx.label(0))));
        block.events.add(newGoto(getJumpLabel(ctx.label(1))));
        return null;
    }

    @Override
    public Expression visitSwitchTerm(SwitchTermContext ctx) {
        final Expression switchValue = visitTypeValue(ctx.typeValue());
        final Label defaultTarget = getJumpLabel(ctx.label());
        for (LlvmcaseContext caseCtx : ctx.llvmcase()) {
            final Label jumpTarget = getJumpLabel(caseCtx.label());
            final Expression caseCheck = expressions.makeEQ(switchValue, visitTypeConst(caseCtx.typeConst()));
            block.events.add(newJump(caseCheck, jumpTarget));
        }
        block.events.add(newGoto(defaultTarget));

        return null;
    }

    @Override
    public Expression visitCallInst(CallInstContext ctx) {
        // see https://llvm.org/docs/LangRef.html#call-instruction
        final Type type = parseType(ctx.type());
        // Calls can either list the full function type or just the return type.
        final Type returnType = type instanceof FunctionType funcType ? funcType.getReturnType() : type;

        final var arguments = new ArrayList<Expression>();
        for (final ArgContext argument : ctx.args().arg()) {
            if (argument.value() == null) {
                //TODO metadata calls are ignored
                return null;
            }
            assert argument.concreteType() != null;
            final Type argumentType = parseType(argument.concreteType());
            arguments.add(checkExpression(argumentType, argument.value()));
        }

        final Register resultRegister = currentRegisterName == null ? null :
                getOrNewRegister(currentRegisterName, returnType);

        if (ctx.inlineAsm() != null) {
            parseInlineAsm(resultRegister, arguments, ctx.inlineAsm());
            return resultRegister;
        }

        final Expression callTarget = checkPointerExpression(ctx.value());
        if (callTarget == null) {
            //FIXME ignores metadata functions, but also undeclared functions
            return null;
        }

        // Build FunctionType from return type and argument types
        final FunctionType funcType = type instanceof FunctionType t ? t :
                types.getFunctionType(returnType, Lists.transform(arguments, Expression::getType));

        final Event call = currentRegisterName == null ?
                newVoidFunctionCall(funcType, callTarget, arguments) :
                newValueFunctionCall(resultRegister, funcType, callTarget, arguments);
        block.events.add(call);
        return resultRegister;
    }

    private void parseInlineAsm(Register resultRegister, List<Expression> arguments, InlineAsmContext ctx) {
        // The trickiest part of handling inline assembly is matching input and output registers on the LLVM side with the registers in the assembly.
        // The matching depends on what is specified in the constraints.
        // On the LLVM side, the inline assembly is called as follows
        //      Register = Type call asm sideeffect 'asm code', 'constraints, clobbers' ('args')
        // We call "asm registers" the ones appearing inside 'asm code'.
        // We call "llvm registers" the ones passed in 'args' (i.e. the function parameters) plus Register.
        // The asm registers must only refer to the llvm registers and the return register. Otherwise, the inline assembly is malformed.
        // We therefore assume the input to be well formed.
        // The "clobbers" helps the compiler understand if the inline asm code is going to set conditional flags, perform memory operation and so on.
        // Examples are ~{memory}, ~{flags}, ...
        // The constraints tell us how to map asm registers to LLVM ones.
        // Constraints form a list where each entry can be one of the following:
        // =r or =&r means we need to map an asm register to the return register. These are called Output constraints
        // Q, *Q or r means we need to map an LLVM register from 'args' to an asm register. These are called Input constraints
        // =*m means that the register is a memory location, and is not mapped to any register. These are called Indirect constraints.
        // a constant X means that a register from 'args' is mapped to the Xth asm register which in turn is mapped to the return register.
        // Here are some examples to understand what is happening.
        // We are going to use ARMV7 names for readability "$0, $1, $2, ...", but other inline asm formats follow the same pattern
        // a) BASE CASE
        // asm: r10 = i32 call asm "ldr $0, $1"," =r, *Q"(ptr r9)
        // Code variables: asmRegisters := [asm_0, asm_1] ; argsRegisters := [r9] ; constraints := [=r, *Q]
        // Logic:
        //     1. the first asm register maps to the output, i.e. r10 <- asm_0
        //     2. the first args register maps to the next asm register, i.e. asm_1 <- r9
        // b) RETURN REGISTER IS AGGREGATE TYPE
        // asm: r10 = { i32, i32, i32 } asm "ldr $0, $3 ; ldr $1, $3 ; ldr $2, $3","=r, =r, =r, *Q"(ptr r9)
        // Code variables asmRegisters := [asm_0, asm_1, asm_2, asm_3] ; argsRegisters := [r9] ; constraints := [=r, =r, =r, *Q]
        // Logic:
        //     1. the first 3 asm registers map to the output, i.e.
        //         - r10[0] <- asm_0
        //         - r10[1] <- asm_1
        //         - r10[2] <- asm_2
        //      2. the first args register maps to the next asm register, i.e. asm_3 <- r9
        // c) MULTIPLE ARGS
        // asm: r10 = i32 call asm "ldr $0, $1 ; ldr $0, $2 "," =r, r, *Q"(i32 r8, ptr r9)
        // Code variables: asmRegisters := [asm_0, asm_1, asm_2] ; argsRegisters := [r8, r9] ; constraints := [=r, r, *Q]
        //    1. the first asm register maps to the output, i.e. r10 <- asm_0
        //    2. the two args registers map to the next two asm registers, i.e.
        //       - asm_1 <- r8
        //       - asm_2 <- r9
        // d) THERE IS NO RETURN REGISTER
        // asm: call void asm "stlr $0, $1", "r,*Q"(ptr r5, ptr r7)
        // Code variables: asmRegisters := [asm_0, asm_1] ; argsRegisters := [r5, r7] ; constraints := [r, *Q]
        //    1. nothing to be done regarding output, i.e. there is no return register
        //    2. the two args registers map to the next two asm registers, i.e.
        //       - asm_0 <- r5
        //       - asm_1 <- r7
        // e) THERE IS A MEMORY LOCATION
        // asm: r10 = i32 call asm "ldr $0, $2 ; ldr $0, $3","=&r, =*m, r, r"(ptr r7, i32 r8)
        // Code variables: asmRegisters := [asm_0, asm_2, asm_3] ; argsRegisters := [r7, r8] ; constraints := [=&r, =*m, r, r]
        //    1. r10 <- asm_0
        //    2. we see that =*m is a reference to a memory location, so it would be asm_1 -> MEM and we do nothing
        //    3. the two args registers map to the next two asm registers,
        //       - asm_2 <- r7
        //       - asm_3 <- r8
        // f) WE HAVE AN OVERLAP IN THE RETURN REGISTER AND THE ARGS
        // asm: r11 = call { i32, i32, i32, i32 } asm "ldr $0, $4 ; add $1, $0, $3 ; add $2, $1, $4 ; ldr $2, $0", "=&r,=&r,=&r,=&r,*Q,3"(ptr r10, i32 r8)
        // Code variables: asmRegisters := [asm_0, asm_1, asm_2, asm_3, asm_4] ; argsRegisters := [r10, r8] ; constraints := [=&r, =&r, =&r, =&r, *Q, 3]
        //    1. we have 4 output constraints, so we have an aggregate type for the return register
        //       - r11[0] <- asm_0
        //       - r11[1] <- asm_1
        //       - r11[2] <- asm_2
        //       - r11[3] <- asm_3
        //    2. map function parameter to next asm register, i.e. asm_4 <- r10
        //    3. the third asm register is related both to the return register (already above in r11[3] <- asm_3) and to an args register, i.e. asm_3 <- r8
        // see https://llvm.org/docs/LangRef.html#inline-assembler-expressions
        final ParserAsm parser = ParserAsm.forTarget(program.getArch(), function);
        final var inputAssignments = new ArrayList<Event>();
        final var asmRegisters = new ArrayList<Register>();
        final var constraintCodes = new StringBuilder();
        final List<Type> outTypes = resultRegister == null ? List.of() : switch (resultRegister.getType()) {
            case VoidType _ -> List.of();
            case BooleanType t -> List.of(t);
            case IntegerType t -> List.of(t);
            case AggregateType t -> t.getFields().stream().map(TypeOffset::type).toList();
            default -> throw new ParsingException("Unknown inline asm return type " + resultRegister.getType());
        };
        final var out = new Expression[outTypes.size()];
        // We iterate until we find the first non-output constraint. Then we immediately initialize the return register
        // (the right-hand side of the assignment will be either a single register or an aggregate type depending on how many output constraints we processed).
        // We then map args registers to asm registers (we need to shift the register ID to find the corresponding args position of the matching register).
        // Numeric constraint just map the registerID with the corresponding numeric position. (https://llvm.org/docs/LangRef.html#input-constraints)
        final String[] operandConstraints = unescape(ctx.operandConstraints.getText()).split(",");
        int nonArguments = 0;
        for (int i = 0; i < operandConstraints.length; i++) {
            final String constraint = operandConstraints[i].strip();
            if (constraint.charAt(0) == '~') {
                // Clobbers
                continue;
            }
            // Constraints match `'='? [*&]? ([A-Za-z] | [0-9]+)`
            // Marks output constraints.
            final boolean eq = constraint.charAt(0) == '=';
            // Marks indirect constraints.
            final boolean ast = constraint.charAt(eq ? 1 : 0) == '*';
            // Marks early-clobber.  We ignore this because we have infinite registers.
            final boolean amp = constraint.charAt(eq ? 1 : 0) == '&';
            check(!ast || !amp, "Unexpected indirect early-clobber parameter of inline assembly.", ctx);
            final String rest = constraint.substring(ast || amp ? eq ? 2 : 1 : eq ? 1 : 0);
            check(!eq || nonArguments == i, "Mixed-up inline-assembly constraints", ctx);
            nonArguments += eq && !ast ? 1 : 0;
            final char code = rest.charAt(0);
            final Register asmRegister = parser.formatLlvmRegister(i, code);
            constraintCodes.append(code);
            asmRegisters.add(asmRegister);
            if (eq && !ast) {
                // Output variables
                out[i] = expressions.makeCast(asmRegister, outTypes.get(i));
            } else {
                // Input variables
                final Register inputRegister = rest.matches("[0-9]+") ? asmRegisters.get(Integer.parseInt(rest)) : asmRegister;
                inputAssignments.add(newLocal(inputRegister, expressions.makeCast(arguments.get(i - nonArguments), integerType)));
            }
        }
        // Parse the instruction sequence in the template string.
        final String asmCode = ctx.template.getText();
        final StringBuilder asmCodeReplacement = new StringBuilder();
        for (int i = 1; ;) {
            final int dollar = asmCode.indexOf('$', i);
            final int escape = asmCode.indexOf('\\', i);
            if (escape < 0 && dollar < 0) {
                asmCodeReplacement.append(asmCode, i, asmCode.length() - 1);
                break;
            }
            if (escape >= 0 && (dollar < 0 || escape < dollar)) {
                asmCodeReplacement.append(asmCode, i, escape);
                // either `\\` or `\ff`
                final boolean slash = asmCode.charAt(escape + 1) == '\\';
                final char c = slash ? '\\' : (char) Integer.parseInt(asmCode.substring(escape + 1, escape + 3), 16);
                asmCodeReplacement.append(c);
                i = escape + (slash ? 2 : 3);
                continue;
            }
            asmCodeReplacement.append(asmCode, i, dollar);
            if (asmCode.charAt(dollar + 1) == '$') {
                asmCodeReplacement.append('$');
                i = dollar + 2;
                continue;
            }
            final int endSimpleForm = IntStream.range(dollar + 1, asmCode.length())
                    .filter(j -> !Character.isDigit(asmCode.charAt(j)))
                    .findFirst().orElse(asmCode.length());
            final boolean isSimpleForm = dollar + 1 < endSimpleForm;
            check(isSimpleForm || asmCode.charAt(dollar + 1) == '{', "Invalid '$'", ctx);
            final int colon = isSimpleForm ? -1 : asmCode.indexOf(':', dollar + 2);
            final int end = isSimpleForm ? -1 : asmCode.indexOf('}', dollar + 2);
            check(isSimpleForm || end != -1, "Missing '}'", ctx);
            if (asmCode.startsWith("${:uid}", i)) {
                asmCodeReplacement.append("__Dat3M_assembler_unique_id");
            } else if (asmCode.startsWith("${:comment}")) {
                asmCodeReplacement.append(parser.formatComment());
            } else if (asmCode.startsWith("${:private}")) {
                asmCodeReplacement.append(parser.formatPrivateLabelPrefix());
            } else {
                final boolean hasColon = colon != -1 && colon < end;
                final int endIndex = isSimpleForm ? endSimpleForm : hasColon ? colon : end;
                final int index = Integer.parseInt(asmCode.substring(dollar + (isSimpleForm ? 1 : 2), endIndex));
                final String modifier = isSimpleForm ? "" : asmCode.substring(hasColon ? colon + 1 : dollar + 2, end);
                final char constraintCode = constraintCodes.charAt(index);
                asmCodeReplacement.append(parser.formatArgument(index, constraintCode, modifier));
            }
            i = isSimpleForm ? endSimpleForm : end + 1;
        }
        //FIXME ignore side effects of inline assembly
        List<Event> events = null;
        final CharStream charStream = CharStreams.fromString(asmCodeReplacement.toString());
        try {
            events = parser.parse(charStream);
        } catch (UnsupportedOperationException e) {
            logger.warn("Support for inline assembly instruction '{}' is not available for parser '{}'. Setting non deterministic value ", e.getMessage(), parser.getClass().getSimpleName());
            if (resultRegister != null) {
                Event nonDeterministicValue = EventFactory.newNonDetChoice(resultRegister);
                events = List.of(nonDeterministicValue);
            }
        }
        if (events != null) {
            block.events.addAll(inputAssignments);
            block.events.addAll(events);
            if (resultRegister != null && out.length == 1) {
                block.events.add(EventFactory.newLocal(resultRegister, out[0]));
            } else if (resultRegister != null) {
                final Expression construct = expressions.makeConstruct(resultRegister.getType(), List.of(out));
                block.events.add(EventFactory.newLocal(resultRegister, construct));
            }
        }
    }

    @Override
    public Expression visitRetTerm(RetTermContext ctx) {
        final Expression value;
        if (ctx.concreteType() != null) {
            final Type type = parseType(ctx.concreteType());
            value = type instanceof VoidType ? null : checkExpression(type, ctx.value());
        } else {
            value = null;
        }
        block.events.add(newFunctionReturn(value));
        return null;
    }

    @Override
    public Expression visitUnreachableTerm(UnreachableTermContext ctx) {
        block.events.add(newAbort());
        return null;
    }

    private Label getJumpLabel(LabelContext context) {
        final Block target = getBlock(localIdent(context.LocalIdent()));
        final Event label = getPhiNode(block, target).getFirst();
        verify(label instanceof Label);
        return (Label) label;
    }

    private List<Event> getPhiNode(Block from, Block to) {
        final Map<String, List<Event>> phiNodesFrom = phiNodes.computeIfAbsent(from.name, _ -> new HashMap<>());
        final List<Event> find = phiNodesFrom.get(to.name);
        if (find != null) {
            return find;
        }
        final var newNode = new ArrayList<Event>();
        newNode.add(newLabel(from.name + "." + to.name));
        phiNodesFrom.put(to.name, newNode);
        return newNode;
    }

    // LLVM evaluates all phi nodes at the start of a block in parallel, i.e., every incoming value is read
    // before any phi register gets assigned.
    // The assignments of an edge are executed sequentially, so an assignment that reads a phi register
    // already overwritten by a previous assignment of the same edge would observe the new value.
    // Such assignments first compute their value into a fresh register, before any phi register is assigned.
    private List<Event> sequentializePhiAssignments(List<Event> phiNode) {
        final List<Event> assignments = phiNode.subList(1, phiNode.size());
        final Set<Register> assigned = new HashSet<>();
        final List<Event> prologue = new ArrayList<>();
        for (Event event : assignments) {
            final Local assignment = (Local) event;
            final boolean readsAssigned = assignment.getRegisterReads().stream()
                    .anyMatch(read -> assigned.contains(read.register()));
            if (readsAssigned) {
                final Register oldValue = function.newUniqueRegister(assignment.getResultRegister().getName(),
                        assignment.getExpr().getType());
                prologue.add(newLocal(oldValue, assignment.getExpr()));
                assignment.setExpr(oldValue);
            }
            assigned.add(assignment.getResultRegister());
        }
        if (prologue.isEmpty()) {
            return phiNode;
        }
        final List<Event> result = new ArrayList<>(phiNode.size() + prologue.size());
        result.add(phiNode.getFirst());
        result.addAll(prologue);
        result.addAll(assignments);
        return result;
    }

    // ----------------------------------------------------------------------------------------------------------------
    // Instructions

    @Override
    public Expression visitLocalDefInst(LocalDefInstContext ctx) {
        // each visitor may treat the register differently
        // i.e. a loadInst generates a load event
        currentRegisterName = localIdent(ctx.LocalIdent());
        final Expression expression = ctx.valueInstruction().accept(this);
        currentRegisterName = null;

        if (!(expression instanceof Register)) {
            throw new UnsupportedOperationException(String.format("Parsing of instruction %s.", ctx.getText()));
        }
        return null;
    }

    private Register getOrNewCurrentRegister(Type type) {
        return getOrNewRegister(currentRegisterName, type);
    }

    private Register assignToRegister(Expression expression) {
        Register register = getOrNewCurrentRegister(expression.getType());
        block.events.add(newLocal(register, expression));
        return register;
    }

    @Override
    public Expression visitStoreInst(StoreInstContext ctx) {
        final var atomic = ctx.atomic != null;
        final Expression value = visitTypeValue(ctx.typeValue(0));
        final Expression address = visitTypeValue(ctx.typeValue(1));
        check(address.getType().equals(pointerType), "Non-pointer type in %s.", ctx);
        final String mo = atomic ? parseMemoryOrder(ctx.atomicOrdering()) : "";
        final Event store = atomic ? Llvm.newStore(address, value, mo) : newStore(address, value);
        block.events.add(store);
        return null;
    }

    @Override
    public Expression visitFenceInst(FenceInstContext ctx) {
        final String mo = parseMemoryOrder(ctx.atomicOrdering());
        block.events.add(Llvm.newFence(mo));
        return null;
    }

    // ----------------------------------------------------------------------------------------------------------------
    // Instructions producing a value
    @Override
    public Expression visitAllocaInst(AllocaInstContext ctx) {
        checkPointerAddressSpace(ctx.addrSpace());
        // see https://llvm.org/docs/LangRef.html#alloca-instruction
        final Register register = getOrNewCurrentRegister(pointerType);
        //final var inalloca = ctx.inAllocaTok != null;
        //final var swifterror = ctx.swiftError != null;
        final ParsedType elementType = parseTypeLayout(ctx.type());
        final Expression sizeExpression;
        if (ctx.typeValue() == null) {
            sizeExpression = expressions.makeOne(integerType);
        } else {
            final Type sizeType = parseType(ctx.typeValue().firstClassType());
            sizeExpression = checkExpression(sizeType, ctx.typeValue().value());
        }
        final long alignment = getAllocationAlignment(elementType, ctx.align());
        final Expression alignmentExpression = expressions.makeValue(alignment, integerType);
        final Event alloc = EventFactory.newAlignedAlloc(register, elementType.allocationType(), sizeExpression,
                alignmentExpression, false, false);
        //final int addressSpace = parseAddressSpace(ctx.addrSpace());
        block.events.add(alloc);
        return register;
    }

    @Override
    public Expression visitLoadInst(LoadInstContext ctx) {
        final var atomic = ctx.atomic != null;
        final Register register = getOrNewCurrentRegister(parseType(ctx.type()));
        //final var isVolatile = ctx.llvmvolatile != null;
        //final SyncScopeContext syncScope = ctx.syncScope(); // == null || atomic
        //final AlignContext align = ctx.align(); // nullable
        final String mo = atomic ? parseMemoryOrder(ctx.atomicOrdering()) : "";
        checkPointerType(ctx.typeValue());
        final Expression address = checkPointerExpression(ctx.typeValue().value());
        final Event load = atomic ? Llvm.newLoad(register, address, mo) : newLoad(register, address);
        block.events.add(load);
        return register;
    }

    @Override
    public Expression visitPhiInst(PhiInstContext ctx) {
        final Type type = parseType(ctx.type());
        final Register register = getOrNewCurrentRegister(type);
        for (final IncContext inc : ctx.inc()) {
            final Block target = getBlock(localIdent(inc.LocalIdent()));
            final Expression expression = checkExpression(type, inc.value());
            getPhiNode(target, block).add(newLocal(register, expression));
        }
        return register;
    }

    // ----------------------------------------------------------------------------------------------------------------
    // Calculations

    @Override
    public Expression visitICmpInst(ICmpInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        final String operator = ctx.iPred().getText();
        final Expression compared = switch (operator) {
            case "eq" -> expressions.makeEQ(left, right);
            case "ne" -> expressions.makeNEQ(left, right);
            case "slt", "ult" -> expressions.makeLT(left, right, operator.startsWith("s"));
            case "sle", "ule" -> expressions.makeLTE(left, right, operator.startsWith("s"));
            case "sgt", "ugt" -> expressions.makeGT(left, right, operator.startsWith("s"));
            case "sge", "uge" -> expressions.makeGTE(left, right, operator.startsWith("s"));
            default -> throw new ParsingException(String.format("Unknown predicate in %s.", ctx.getText()));
        };
        // LLVM does not support a distinct boolean type.
        return assignToRegister(expressions.makeIntegerCast(compared, getIntegerType(1), false));
    }

    @Override
    public Expression visitFCmpInst(FCmpInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        final String operator = ctx.fPred().getText();
        final Expression compared = switch (operator) {
            case "oeq" -> expressions.makeFEQ(left, right, true);
            case "one" -> expressions.makeFNEQ(left, right, true);
            case "olt" -> expressions.makeOLT(left, right);
            case "ole" -> expressions.makeOLTE(left, right);
            case "ogt" -> expressions.makeOGT(left, right);
            case "oge" -> expressions.makeOGTE(left, right);
            case "ord" -> expressions.makeORD(left, right);
            case "ueq" -> expressions.makeFEQ(left, right, false);
            case "une" -> expressions.makeFNEQ(left, right, false);
            case "ult" -> expressions.makeULT(left, right);
            case "ule" -> expressions.makeULTE(left, right);
            case "ugt" -> expressions.makeUGT(left, right);
            case "uge" -> expressions.makeUGTE(left, right);
            case "uno" -> expressions.makeUNO(left, right);
            default -> throw new ParsingException(String.format("Unknown predicate in %s.", ctx.getText()));
        };
        // LLVM does not support a distinct boolean type.
        return assignToRegister(expressions.makeIntegerCast(compared, getIntegerType(1), false));
    }

    @Override
    public Expression visitFNegInst(FNegInstContext ctx) {
        final Expression operand = visitTypeValue(ctx.typeValue());
        return assignToRegister(expressions.makeFNeg(operand));
    }

    @Override
    public Expression visitAddInst(AddInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        return assignToRegister(expressions.makeAdd(left, right));
    }

    @Override
    public Expression visitFAddInst(FAddInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        return assignToRegister(expressions.makeFAdd(left, right));
    }

    @Override
    public Expression visitSubInst(SubInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        return assignToRegister(expressions.makeSub(left, right));
    }

    @Override
    public Expression visitFSubInst(FSubInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        return assignToRegister(expressions.makeFSub(left, right));
    }

    @Override
    public Expression visitMulInst(MulInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        return assignToRegister(expressions.makeMul(left, right));
    }

    @Override
    public Expression visitFMulInst(FMulInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        return assignToRegister(expressions.makeFMul(left, right));
    }

    @Override
    public Expression visitShlInst(ShlInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        return assignToRegister(expressions.makeLshift(left, right));
    }

    @Override
    public Expression visitLShrInst(LShrInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        return assignToRegister(expressions.makeRshift(left, right, false));
    }

    @Override
    public Expression visitAShrInst(AShrInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        return assignToRegister(expressions.makeRshift(left, right, true));
    }

    @Override
    public Expression visitAndInst(AndInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        return assignToRegister(expressions.makeIntAnd(left, right));
    }

    @Override
    public Expression visitOrInst(OrInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        return assignToRegister(expressions.makeIntOr(left, right));
    }

    @Override
    public Expression visitXorInst(XorInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        final Expression xorExpr = expressions.makeIntXor(left, right);
        return assignToRegister(xorExpr);
    }

    @Override
    public Expression visitSRemInst(SRemInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        return assignToRegister(expressions.makeRem(left, right, true));
    }

    @Override
    public Expression visitURemInst(URemInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        return assignToRegister(expressions.makeRem(left, right, false));
    }

    @Override
    public Expression visitFRemInst(FRemInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        return assignToRegister(expressions.makeFRem(left, right));
    }

    @Override
    public Expression visitUDivInst(UDivInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        return assignToRegister(expressions.makeDiv(left, right, false));
    }

    @Override
    public Expression visitSDivInst(SDivInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        return assignToRegister(expressions.makeDiv(left, right, true));
    }

    @Override
    public Expression visitFDivInst(FDivInstContext ctx) {
        final Expression left = visitTypeValue(ctx.typeValue());
        final Expression right = checkExpression(left.getType(), ctx.value());
        return assignToRegister(expressions.makeFDiv(left, right));
    }

    // Aggregate instructions

    @Override
    public Expression visitExtractValueInst(ExtractValueInstContext ctx) {
        final Type type = parseType(ctx.typeValue().firstClassType());
        check(isAggregateLike(type), "Non-aggregate type in %s.", ctx);
        final Expression aggregate = checkExpression(type, ctx.typeValue().value());
        final ImmutableList<Integer> indices =
                ctx.IntLit().stream().map(n -> Integer.parseInt(n.getText())).collect(ImmutableList.toImmutableList());
        return assignToRegister(expressions.makeExtract(aggregate, indices));
    }

    @Override
    public Expression visitInsertValueInst(InsertValueInstContext ctx) {
        final Type typeAgg = parseType(ctx.typeValue(0));
        final Type insertType = parseType(ctx.typeValue(1));
        check(isAggregateLike(typeAgg), "Non-aggregate type in %s.", ctx);
        final Expression aggregate = checkExpression(typeAgg, ctx.typeValue(0));
        final Expression insertValue = checkExpression(insertType, ctx.typeValue(1));
        final ImmutableList<Integer> indices =
                ctx.IntLit().stream().map(n -> Integer.parseInt(n.getText())).collect(ImmutableList.toImmutableList());
        return assignToRegister(expressions.makeInsert(aggregate, insertValue, indices));
    }

    @Override
    public Expression visitGetElementPtrInst(GetElementPtrInstContext ctx) {
        final ParsedType type = parseTypeLayout(ctx.type());
        final var operands = new ArrayList<Expression>();
        for (final TypeValueContext typeValue : ctx.typeValue()) {
            operands.add(visitTypeValue(typeValue));
        }
        assert !operands.isEmpty();
        return assignToRegister(
                expressions.makeGetElementPointer(type.type(), operands.getFirst(), operands.subList(1, operands.size()), type.allocationSize()));
    }

    @Override
    public Expression visitSelectInst(SelectInstContext ctx) {
        assert ctx.typeValue().size() == 3;
        final Expression guard = visitTypeValue(ctx.typeValue(0));
        final Expression trueValue = visitTypeValue(ctx.typeValue(1));
        final Expression falseValue = visitTypeValue(ctx.typeValue(2));
        final Expression cast = expressions.makeBooleanCast(guard);
        return assignToRegister(expressions.makeITE(cast, trueValue, falseValue));
    }

    @Override
    public Expression visitCmpXchgInst(CmpXchgInstContext ctx) {
        // see https://llvm.org/docs/LangRef.html#cmpxchg-instruction
        // TODO LLVM has no distinguished boolean type.
        final Expression address = visitTypeValue(ctx.typeValue(0));
        final Expression comparator = visitTypeValue(ctx.typeValue(1));
        final Expression substitute = visitTypeValue(ctx.typeValue(2));
        check(comparator.getType().equals(substitute.getType()), "Type mismatch for comparator and new in %s.", ctx);
        final boolean strong = ctx.weak == null;
        final String mo = parseMemoryOrder(ctx.atomicOrdering(0));
        final ParsedType valueType = parseTypeLayout(ctx.typeValue(1).firstClassType());
        final Register register = currentRegisterName == null ? null :
                getOrNewCurrentRegister(dataLayout.structType(List.of(
                        valueType, dataLayout.valueType(getIntegerType(1))), false).type());
        block.events.add(Llvm.newCompareExchange(register, address, comparator, substitute, mo, strong));
        return register;
    }

    @Override
    public Expression visitAtomicRMWInst(AtomicRMWInstContext ctx) {
        final Expression address = visitTypeValue(ctx.typeValue(0));
        final Expression operand = visitTypeValue(ctx.typeValue(1));
        final Type valueType = operand.getType();
        final Register register = getOrNewCurrentRegister(valueType);
        final String operator = ctx.atomicOp().getText();
        final String mo = parseMemoryOrder(ctx.atomicOrdering());
        final Event event;
        if (operator.equals("xchg")) {
            event = Llvm.newExchange(register, address, operand, mo);
        } else {
            final IntBinaryOp op = switch (operator) {
                case "add" -> IntBinaryOp.ADD;
                case "sub" -> IntBinaryOp.SUB;
                case "and" -> IntBinaryOp.AND;
                case "or" -> IntBinaryOp.OR;
                case "xor" -> IntBinaryOp.XOR;
                case "max" -> IntBinaryOp.SMAX;
                case "min" -> IntBinaryOp.SMIN;
                case "umax" -> IntBinaryOp.UMAX;
                case "umin" -> IntBinaryOp.UMIN;
                //TODO nand, uinc_wrap, udec_wrap, fadd, fsub, fmax, fmin
                default -> throw new UnsupportedOperationException(String.format("Unknown atomic operand %s.", ctx.getText()));
            };
            event = Llvm.newRMW(register, address, operand, op, mo);
        }
        block.events.add(event);
        return register;
    }

    // Conversions

    @Override
    public Expression visitTruncInst(TruncInstContext ctx) {
        return conversionInstruction(ctx.typeValue(), ctx.type(), false);
    }

    @Override
    public Expression visitFpTruncInst(FpTruncInstContext ctx) {
        return conversionInstruction(ctx.typeValue(), ctx.type(), true);
    }

    @Override
    public Expression visitZExtInst(ZExtInstContext ctx) {
        return conversionInstruction(ctx.typeValue(), ctx.type(), false);
    }

    @Override
    public Expression visitSExtInst(SExtInstContext ctx) {
        return conversionInstruction(ctx.typeValue(), ctx.type(), true);
    }

    @Override
    public Expression visitFpExtInst(FpExtInstContext ctx) {
        return conversionInstruction(ctx.typeValue(), ctx.type(), true);
    }

    @Override
    public Expression visitFpToUiInst(FpToUiInstContext ctx) {
        return conversionInstruction(ctx.typeValue(), ctx.type(), false);
    }

    @Override
    public Expression visitFpToSiInst(FpToSiInstContext ctx) {
        return conversionInstruction(ctx.typeValue(), ctx.type(), true);
    }

    @Override
    public Expression visitSiToFpInst(SiToFpInstContext ctx) {
        return conversionInstruction(ctx.typeValue(), ctx.type(), true);
    }

    @Override
    public Expression visitUiToFpInst(UiToFpInstContext ctx) {
        return conversionInstruction(ctx.typeValue(), ctx.type(), false);
    }

    @Override
    public Expression visitPtrToIntInst(PtrToIntInstContext ctx) {
        return conversionInstruction(ctx.typeValue(), ctx.type(), false);
    }

    @Override
    public Expression visitIntToPtrInst(IntToPtrInstContext ctx) {
        return conversionInstruction(ctx.typeValue(), ctx.type(), false);
    }

    @Override
    public Expression visitBitCastInst(BitCastInstContext ctx) {
        final Expression operandExpression = visitTypeValue(ctx.typeValue());
        final Type targetType = parseType(ctx.type());
        checkSupport(targetType instanceof IntegerType || targetType instanceof FloatType, "Neither integer nor float in %s.", ctx.type());
        final Expression result = expressions.makeBitcast(operandExpression, targetType);
        return assignToRegister(result);
    }

    @Override
    public Expression visitAddrSpaceCastInst(AddrSpaceCastInstContext ctx) {
        return conversionInstruction(ctx.typeValue(), ctx.type(), true);
    }

    private Register conversionInstruction(TypeValueContext operand, TypeContext target, boolean signed) {
        final Expression operandExpression = visitTypeValue(operand);
        final Type targetType = parseType(target);
        checkSupport(targetType instanceof IntegerType || targetType instanceof FloatType, "Neither integer nor float in %s.", target);
        final Expression result = expressions.makeCast(operandExpression, targetType, signed);
        return assignToRegister(result);
    }

    // =================================================================================================================
    // Expressions

    @Override
    public Expression visitConstant(ConstantContext ctx) {
        if (ctx.GlobalIdent() == null) {
            return super.visitConstant(ctx);
        }
        final String name = globalIdent(ctx.GlobalIdent());
        //TODO check for null.  Currently, this ignores metadata functions.
        return constantMap.get(name);
    }

    @Override
    public Expression visitNullConst(NullConstContext ctx) {
        return expressions.makeGeneralZero(pointerType);
    }

    @Override
    public Expression visitBoolConst(BoolConstContext ctx) {
        BigInteger value = Boolean.parseBoolean(ctx.getText()) ? BigInteger.ONE : BigInteger.ZERO;
        return expressions.makeValue(value, getIntegerType(1));
    }

    @Override
    public Expression visitIntConst(IntConstContext ctx) {
        final BigInteger value = parseBigInteger(ctx.IntLit());
        checkState(expectedType instanceof IntegerType, "Expected non-integer type.");
        return expressions.makeValue(value, (IntegerType) expectedType);
    }

    @Override
    public Expression visitFloatConst(FloatConstContext ctx) {
        checkState(expectedType instanceof FloatType, "Expected float type.");
        final FloatType fType = (FloatType) expectedType;
        if (ctx.getText().startsWith("0x") || ctx.getText().startsWith("0X")) {
            long bits = Long.parseUnsignedLong(ctx.getText().substring(2), 16);
            double value = Double.longBitsToDouble(bits);

            if (Double.isInfinite(value)) {
                return value > 0 ? expressions.makePlusInf(fType) : expressions.makeMinusInf(fType);
            } else if (Double.isNaN(value)) {
                return expressions.makeNan(fType);
            } else {
                final boolean sign = Double.compare(value, 0.0) < 0; // -0.0 < +0.0
                return expressions.makeValue(BigDecimal.valueOf(value), sign, fType);
            }
        } else {
            final String text = ctx.getText();
            final boolean sign = text.startsWith("-");
            return expressions.makeValue(new BigDecimal(text), sign, fType);
        }
    }

    @Override
    public Expression visitValue(ValueContext ctx) {
        if (ctx.constant() != null) {
            return visitConstant(ctx.constant());
        }
        assert expectedType != null : "No expected type.";
        final String id = localIdent(ctx.LocalIdent());
        return getOrNewRegister(id, expectedType);
    }

    @Override
    public Expression visitTypeValue(TypeValueContext ctx) {
        final Type type = parseType(ctx.firstClassType());
        return checkExpression(type, ctx.value());
    }

    @Override
    public Expression visitArrayConst(ArrayConstContext ctx) {
        assert expectedType instanceof ArrayType;
        final ArrayType arrayType = (ArrayType) expectedType;
        if (ctx.StringLit() != null) {
            //TODO handle strings
            return expressions.makeGeneralZero(expectedType); // We make a 0 for now.
        }
        final List<Expression> arrayValues = new ArrayList<>();
        for (TypeConstContext typeConst : ctx.typeConst()) {
            arrayValues.add(visitTypeConst(typeConst));
        }
        return expressions.makeArray(arrayType, arrayValues);
    }

    @Override
    public Expression visitPoisonConst(PoisonConstContext ctx) {
        // It is correct to replace a poison value with an undef value or any value of the type.
        return program.newConstant(expectedType);
    }

    @Override
    public Expression visitStructConst(StructConstContext ctx) {
        final Type type = expectedType;
        final List<Expression> structMembers = ctx.typeConst().stream().map(this::visitTypeConst).toList();
        return expressions.makeConstruct(type, structMembers);
    }

    @Override
    public Expression visitZeroInitializerConst(ZeroInitializerConstContext ctx) {
        return expressions.makeGeneralZero(expectedType);
    }

    // Operations

    @Override
    public Expression visitTypeConst(TypeConstContext ctx) {
        final Type type = parseType(ctx.firstClassType());
        return checkExpression(type, ctx.constant());
    }

    @Override
    public Expression visitAddExpr(AddExprContext ctx) {
        assert ctx.typeConst().size() == 2;
        final Expression left = visitTypeConst(ctx.typeConst(0));
        final Expression right = visitTypeConst(ctx.typeConst(1));
        return expressions.makeAdd(left, right);
    }

    @Override
    public Expression visitSubExpr(SubExprContext ctx) {
        assert ctx.typeConst().size() == 2;
        final Expression left = visitTypeConst(ctx.typeConst(0));
        final Expression right = visitTypeConst(ctx.typeConst(1));
        return expressions.makeSub(left, right);
    }

    @Override
    public Expression visitMulExpr(MulExprContext ctx) {
        assert ctx.typeConst().size() == 2;
        final Expression left = visitTypeConst(ctx.typeConst(0));
        final Expression right = visitTypeConst(ctx.typeConst(1));
        return expressions.makeMul(left, right);
    }

    @Override
    public Expression visitShlExpr(ShlExprContext ctx) {
        assert ctx.typeConst().size() == 2;
        final Expression left = visitTypeConst(ctx.typeConst(0));
        final Expression right = visitTypeConst(ctx.typeConst(1));
        return expressions.makeLshift(left, right);
    }

    @Override
    public Expression visitLShrExpr(LShrExprContext ctx) {
        assert ctx.typeConst().size() == 2;
        final Expression left = visitTypeConst(ctx.typeConst(0));
        final Expression right = visitTypeConst(ctx.typeConst(1));
        return expressions.makeRshift(left, right, false);
    }

    @Override
    public Expression visitAShrExpr(AShrExprContext ctx) {
        assert ctx.typeConst().size() == 2;
        final Expression left = visitTypeConst(ctx.typeConst(0));
        final Expression right = visitTypeConst(ctx.typeConst(1));
        return expressions.makeRshift(left, right, true);
    }

    @Override
    public Expression visitAndExpr(AndExprContext ctx) {
        assert ctx.typeConst().size() == 2;
        final Expression left = visitTypeConst(ctx.typeConst(0));
        final Expression right = visitTypeConst(ctx.typeConst(1));
        return expressions.makeIntAnd(left, right);
    }

    @Override
    public Expression visitOrExpr(OrExprContext ctx) {
        assert ctx.typeConst().size() == 2;
        final Expression left = visitTypeConst(ctx.typeConst(0));
        final Expression right = visitTypeConst(ctx.typeConst(1));
        return expressions.makeIntOr(left, right);
    }

    @Override
    public Expression visitXorExpr(XorExprContext ctx) {
        assert ctx.typeConst().size() == 2;
        final Expression left = visitTypeConst(ctx.typeConst(0));
        final Expression right = visitTypeConst(ctx.typeConst(1));
        return expressions.makeIntXor(left, right);
    }

    // Conversions

    @Override
    public Expression visitTruncExpr(TruncExprContext ctx) {
        return castExpression(ctx.typeConst(), ctx.type(), false);
    }

    @Override
    public Expression visitZExtExpr(ZExtExprContext ctx) {
        return castExpression(ctx.typeConst(), ctx.type(), false);
    }

    @Override
    public Expression visitSExtExpr(SExtExprContext ctx) {
        return castExpression(ctx.typeConst(), ctx.type(), true);
    }

    @Override
    public Expression visitPtrToIntExpr(PtrToIntExprContext ctx) {
        return castExpression(ctx.typeConst(), ctx.type(), false);
    }

    @Override
    public Expression visitIntToPtrExpr(IntToPtrExprContext ctx) {
        return castExpression(ctx.typeConst(), ctx.type(), false);
    }

    @Override
    public Expression visitBitCastExpr(BitCastExprContext ctx) {
        return castExpression(ctx.typeConst(), ctx.type(), true);
    }

    @Override
    public Expression visitAddrSpaceCastExpr(AddrSpaceCastExprContext ctx) {
        return castExpression(ctx.typeConst(), ctx.type(), true);
    }

    @Override
    public Expression visitGetElementPtrExpr(GetElementPtrExprContext ctx) {
        final ParsedType indexingType = parseTypeLayout(ctx.type());
        final Expression base = visitTypeConst(ctx.typeConst());
        final var offsets = new ArrayList<Expression>();
        for (final GepIndexContext index : ctx.gepIndex()) {
            offsets.add(visitTypeConst(index.typeConst()));
        }
        return expressions.makeGetElementPointer(indexingType.type(), base, offsets, indexingType.allocationSize());
    }

    @Override
    public Expression visitSelectExpr(SelectExprContext ctx) {
        assert ctx.typeConst().size() == 3;
        final Expression guard = visitTypeConst(ctx.typeConst(0));
        final Expression trueValue = visitTypeConst(ctx.typeConst(1));
        final Expression falseValue = visitTypeConst(ctx.typeConst(2));
        final Expression cast = expressions.makeBooleanCast(guard);
        return expressions.makeITE(cast, trueValue, falseValue);
    }

    @Override
    public Expression visitUndefConst(UndefConstContext ctx) {
        return expressions.makeGeneralZero(expectedType);
    }

    private Expression checkPointerExpression(ParserRuleContext context) {
        return checkExpression(pointerType, context);
    }

    private Expression checkExpression(Type type, ParserRuleContext context) {
        expectedType = type;
        Expression o = context.accept(this);
        expectedType = null;
        return o;
    }

    private Expression castExpression(TypeConstContext operand, TypeContext target, boolean signed) {
        final Expression operandExpression = visitTypeConst(operand);
        final Type targetType = parseType(target);
        checkSupport(targetType instanceof IntegerType, "Non-integer type %s.", target);
        return expressions.makeIntegerCast(operandExpression, (IntegerType) targetType, signed);
    }

    // ----------------------------------------------------------------------------------------------------------------
    // Types

    @Override
    public Expression visitIntType(IntTypeContext ctx) {
        final IntegerType type = parseIntType(ctx.IntType());
        parsedType = new ParsedType(type, dataLayout.getIntegerAlignment(type.getBitWidth()));
        return null;
    }

    @Override
    public Expression visitFloatType(FloatTypeContext ctx) {
        final FloatType type = parseFloatType(ctx.floatKind());
        parsedType = new ParsedType(type, dataLayout.getFloatAlignment(type.getBitWidth()));
        return null;
    }

    @Override
    public Expression visitPointerType(PointerTypeContext ctx) {
        parsedType = pointerTypeLayout(ctx.opaquePointerType() != null
                ? ctx.opaquePointerType().addrSpace() : ctx.addrSpace());
        return null;
    }

    @Override
    public Expression visitStructType(StructTypeContext ctx) {
        final var fields = new ArrayList<ParsedType>();
        for (final TypeContext typeContext : ctx.type()) {
            fields.add(parseTypeLayout(typeContext));
        }
        // TODO The grammar we currently gives no indicator whether the aggregate should be packed or not.
        final boolean packed = !ctx.getChild(0).getText().equals("{");
        parsedType = dataLayout.structType(fields, packed);
        return null;
    }

    @Override
    public Expression visitArrayType(ArrayTypeContext ctx) {
        final ParsedType element = parseTypeLayout(ctx.type());
        final int size = ctx.IntLit() == null ? -1 : Integer.parseUnsignedInt(ctx.IntLit().getText());
        final int stride = element.allocationSize();
        final Type array = types.getArrayType(element.type(), size, stride > 0 ? stride : null, null);
        parsedType = new ParsedType(array, element.alignment());
        return null;
    }

    @Override
    public Expression visitType(TypeContext ctx) {
        // translate opaque pointer types
        if (ctx.type() != null && ctx.params() == null || ctx.opaquePointerType() != null) {
            parsedType = pointerTypeLayout(ctx.opaquePointerType() != null
                    ? ctx.opaquePointerType().addrSpace() : ctx.addrSpace());
            return null;
        } else if (ctx.getText().equals("void")) {
            parsedType = new ParsedType(types.getVoidType(), new Alignment(1, 1), 1);
            return null;
        } else if (ctx.type() != null && ctx.params() != null) {
            //FIXME: this should parse a function type "retType (params)", but
            // for now we just return "retType"
            final Type returnType = parseType(ctx.type());
            final boolean isVarArgs = ctx.params().ellipsis != null;
            final List<Type> paramTypes = new ArrayList<>();
            for (ParamContext paramContext : ctx.params().param()) {
                paramTypes.add(parseType(paramContext.type()));
            }
            final Type type = types.getFunctionType(returnType, paramTypes, isVarArgs);
            parsedType = new ParsedType(type, new Alignment(1, 1), Math.ceilDiv(dataLayout.pointerSize, 8));
            return null;
        } else {
            return super.visitType(ctx);
        }
    }

    @Override
    public Expression visitNamedType(NamedTypeContext ctx) {
        final String name = localIdent(ctx.LocalIdent());
        // define types on demand, as they might be used before their definition.
        final TypeDefContext definition = typeDefinitionMap.remove(name);
        if (definition != null) {
            final ParsedType type = parseTypeLayout(definition.type());
            final ParsedType oldType = typeMap.putIfAbsent(name, type);
            check(oldType == null, "Type redefinition in %s.", definition);
        }
        parsedType = typeMap.get(name);
        check(parsedType != null, "Undefined named type %s.", ctx);
        return null;
    }

    private IntegerType parseIntType(TerminalNode t) {
        assert t.getText().startsWith("i");
        return getIntegerType(Integer.parseUnsignedInt(t.getText().substring(1)));
    }

    private FloatType parseFloatType(FloatKindContext ctx) {
        return switch (ctx.getText()) {
            case "half" -> types.getIEEEHalfType();
            case "float" -> types.getIEEESingleType();
            case "double" -> types.getIEEEDoubleType();
            default -> throw new ParsingException("Unsupported float type %s", ctx.getText());
        };
    }

    private Type parseType(ParserRuleContext context) {
        return parseTypeLayout(context).type();
    }

    private ParsedType parseTypeLayout(ParserRuleContext context) {
        Expression o = context.accept(this);
        assert o == null : "Unexpected return value, expected type.";
        checkSupport(parsedType != null, "Unsupported type in %s.", context);
        final ParsedType type = parsedType;
        parsedType = null;
        return type;
    }

    private IntegerType getIntegerType(int precision) {
        return types.getIntegerType(precision);
    }

    // ----------------------------------------------------------------------------------------------------------------
    // Metadata

    @Override
    public Expression visitMetadataDef(MetadataDefContext ctx) {
        final String metadataId = ctx.MetadataId().getText();
        final MdNode metadata;
        if (ctx.mdTuple() != null) {
            metadata = (MdNode) visitMdTuple(ctx.mdTuple());
        } else if (ctx.specializedMDNode() != null) {
            metadata = (MdNode) visitSpecializedMDNode(ctx.specializedMDNode());
        } else {
            metadata = MD_NOT_PARSED;
        }
        metadataSymbolTable.put(metadataId, metadata);
        return null;
    }

    @Override
    public Expression visitMetadata(MetadataContext ctx) {
        if (ctx.typeValue() != null) {
            return new MdGenericValue<>(visitTypeValue(ctx.typeValue()));
        } else if (ctx.MetadataId() != null) {
            return new MdReference(parseID(ctx.MetadataId()));
        } else if (ctx.diArgList() != null) {
            // TODO: Handle diArgList (if needed)
            return MD_NOT_PARSED;
        }
        return super.visitMetadata(ctx);
    }

    @Override
    public Expression visitMdNode(MdNodeContext ctx) {
        if (ctx.MetadataId() != null) {
            return new MdReference(parseID(ctx.MetadataId()));
        }
        return super.visitMdNode(ctx);
    }

    @Override
    public Expression visitMdTuple(MdTupleContext ctx) {
        final MdTuple mdTuple = new MdTuple(new ArrayList<>(ctx.mdField().size()));
        for (MdFieldContext field : ctx.mdField()) {
            mdTuple.mdFields().add((MdNode) visitMdField(field));
        }
        return mdTuple;
    }

    @Override
    public Expression visitMdField(MdFieldContext ctx) {
        return ctx.metadata() == null ? MD_NULL : visitMetadata(ctx.metadata());
    }

    @Override
    public Expression visitMdString(MdStringContext ctx) {
        return new MdGenericValue<>(parseQuotedString(ctx.StringLit()));
    }


    @Override
    public Expression visitSpecializedMDNode(SpecializedMDNodeContext ctx) {
        final Expression mdNode = super.visitSpecializedMDNode(ctx);
        return mdNode == null ? MD_NOT_PARSED : mdNode;
    }

    @Override
    public Expression visitDiLocation(DiLocationContext ctx) {
        return parseSpecialMdNode(SpecialMdTupleNode.Type.DILocation, ctx.diLocationField());
    }

    @Override
    public Expression visitDiLexicalBlock(DiLexicalBlockContext ctx) {
        return parseSpecialMdNode(SpecialMdTupleNode.Type.DILexicalBlock, ctx.diLexicalBlockField());
    }

    @Override
    public Expression visitDiSubprogram(DiSubprogramContext ctx) {
        return parseSpecialMdNode(SpecialMdTupleNode.Type.DISubprogram, ctx.diSubprogramField());
    }

    @Override
    public Expression visitDiFile(DiFileContext ctx) {
        return parseSpecialMdNode(SpecialMdTupleNode.Type.DIFile, ctx.diFileField());
    }

    // Generic helper method to parse special metadata nodes with named fields.
    private Expression parseSpecialMdNode(SpecialMdTupleNode.Type type, List<? extends ParserRuleContext> namedFieldContexts) {
        final List<NamedMdNode> namedFields = new ArrayList<>(namedFieldContexts.size());
        for (ParserRuleContext field : namedFieldContexts) {
            final Object parseResult = field.accept(this);
            if (parseResult instanceof NamedMdNode namedField) {
                // We skip unsupported field entries
                namedFields.add(namedField);
            }
        }
        return new SpecialMdTupleNode(type, namedFields);
    }

    // ================ Special node fields ================

    @Override
    public Expression visitNameField(NameFieldContext ctx) {
        return new NamedMdNode("name", new MdGenericValue<>(parseQuotedString(ctx.StringLit())));
    }

    @Override
    public Expression visitLineField(LineFieldContext ctx) {
        return new NamedMdNode("line", new MdGenericValue<>(parseBigInteger(ctx.IntLit())));
    }

    @Override
    public Expression visitColumnField(ColumnFieldContext ctx) {
        return new NamedMdNode("column", new MdGenericValue<>(parseBigInteger(ctx.IntLit())));
    }

    @Override
    public Expression visitScopeField(ScopeFieldContext ctx) {
        return new NamedMdNode("scope", (MdNode)visitMdField(ctx.mdField()));
    }

    @Override
    public Expression visitFileField(FileFieldContext ctx) {
        return new NamedMdNode("file", (MdNode)visitMdField(ctx.mdField()));
    }

    @Override
    public Expression visitDirectoryField(DirectoryFieldContext ctx) {
        return new NamedMdNode("directory", new MdGenericValue<>(parseQuotedString(ctx.StringLit())));
    }

    @Override
    public Expression visitFilenameField(FilenameFieldContext ctx) {
        return new NamedMdNode("filename", new MdGenericValue<>(parseQuotedString(ctx.StringLit())));
    }

    // ----------------------------------------------------------------------------------------------------------------
    // Helpers

    // This method returns the original source code string associated to "ctx" including
    // white spaces (ctx.getText() removes white spaces)
    private String getSourceTextForContext(ParserRuleContext ctx) {
        final Token startToken = (ctx.start instanceof TerminalNode start) ? start.getSymbol() : ctx.start;
        final Token stopToken = (ctx.stop instanceof TerminalNode stop) ? stop.getSymbol() : ctx.stop;

        final CharStream cs = startToken.getTokenSource().getInputStream();
        final int startIndex = startToken.getStartIndex();
        final int stopIndex = stopToken != null ? stopToken.getStopIndex() : -1;

        return cs.getText(new Interval(startIndex, stopIndex));
    }

    private void check(boolean condition, String message, ParserRuleContext context) {
        if (!condition) {
            throw new ParsingException(String.format(message, context.getText()));
        }
    }

    private void checkSupport(boolean condition, String message, ParserRuleContext context) {
        if (!condition) {
            throw new UnsupportedOperationException(String.format(message, context.getText()));
        }
    }

    private Type checkPointerType(TypeValueContext context) {
        final ConcreteTypeContext concreteTypeContext = context.firstClassType().concreteType();
        // NOTE this also accepts the legacy pointer types, but discards their element type information.
        if (concreteTypeContext == null || concreteTypeContext.pointerType() == null) {
            throw new ParsingException(
                    String.format("Expected pointer type, instead of %s.", context.firstClassType().getText()));
        }
        return pointerType;
    }

    private BigInteger parseBigInteger(TerminalNode node) {
        final String nodeString = node.getText();
        final int radix;
        final String valueString;
        // Hexa numbers are used for floating point in llvm.
        // Prefix "u" is used to force interpreting them as hexa ints
        // https://stackoverflow.com/questions/16310509/is-it-possible-to-specify-a-hexadecimal-number-in-llvm-ir-code
        if (nodeString.startsWith("u0x")) {
           radix = 16;
           // Get rid of u0x prefix
           valueString = nodeString.substring(3);
        } else {
           radix = 10;
           valueString = nodeString;
        }
        return new BigInteger(valueString, radix);
    }

    private String parseQuotedString(TerminalNode node) {
        final String value = node.getText();
        return value.substring(1, value.length() - 1); // Remove surrounding quotes
    }

    private String parseID(TerminalNode node) {
        return node.getText();
    }

    private static String parseMemoryOrder(AtomicOrderingContext ctx) {
        return switch (ctx.getText()) {
            case "unordered" -> Tag.C11.NONATOMIC;
            case "monotonic" -> Tag.C11.MO_RELAXED;
            case "acquire" -> Tag.C11.MO_ACQUIRE;
            case "release" -> Tag.C11.MO_RELEASE;
            case "acq_rel" -> Tag.C11.MO_ACQUIRE_RELEASE;
            case "seq_cst" -> Tag.C11.MO_SC;
            default -> throw new ParsingException(String.format("Unknown ordering '%s'", ctx.getText()));
        };
    }

    private static String globalIdent(TerminalNode node) {
        //see https://llvm.org/docs/LangRef.html#identifiers
        // Names can be quoted, to allow escaping and other characters than .
        // This should not bother us after parsing: @fun and @"fun" should be identical.
        final String ident = node.getText();
        assert ident.startsWith("@");
        final String unescapedIdent = unescape(ident.substring(1));
        // LLVM prepends \01 to a global, if subsequent name mangling should be disabled.
        // Clang produces this flag, when a C declaration contains an explicit __asm alias.
        // We ignore this flag.
        final String trimmedIdent = unescapedIdent.startsWith("\1") ? unescapedIdent.substring(1) : unescapedIdent;
        return trimmedIdent.replace(".loop", ".\\loop");
    }

    private static String localIdent(TerminalNode node) {
        final String ident = node.getText();
        assert ident.startsWith("%");
        return unescape(ident.substring(1)).replace(".loop", ".\\loop");
    }

    //TODO visible only to ParserLlvm
    public static String unescape(String original) {
        final boolean quoted = original.startsWith("\"");
        assert quoted == (original.endsWith("\""));
        final String unquoted = quoted ? original.substring(1, original.length() - 1) : original;
        int escape = unquoted.indexOf('\\');
        if (escape == -1) {
            return unquoted;
        }
        final StringBuilder sb = new StringBuilder(unquoted.length());
        int progress = 0;
        do {
            sb.append(unquoted, progress, escape);
            progress = escape + 3;
            sb.append((char) Integer.parseInt(unquoted.substring(escape + 1, progress), 16));
            escape = unquoted.indexOf('\\', progress);
        } while (escape != -1);
        return sb.append(unquoted, progress, unquoted.length()).toString();
    }

    private Register getOrNewRegister(String name, Type type) {
        return function.getOrNewRegister(adjustRegisterName(name), type);
    }

    private static String adjustRegisterName(String original) {
        return "r" + original;
    }

    private record Block(String name, Label label, List<Event> events) {}

    // ----------------------------------------------------------------------------------------------------------------
    // Metadata nodes that reflect LLVM's notion of metadata

    private interface MdNode extends Expression {

        Type TYPE = new Type() {
            @Override public int hashCode() { return -1; }
        };
        ExpressionKind MdKind = new ExpressionKind() {
            @Override
            public String getSymbol() { return "Md"; }
            @Override
            public String getName() { return "Metadata"; }
            @Override
            public String toString() { return getName(); }
        };

        @Override
        default Type getType() { return TYPE; }
        @Override
        default ImmutableSet<Register> getRegs() { throw new UnsupportedOperationException(); }
        @Override
        default <T> T accept(ExpressionVisitor<T> visitor) { throw new UnsupportedOperationException(); }
        @Override
        default ImmutableList<Expression> getOperands() { return ImmutableList.of(); }
        @Override
        default ExpressionKind getKind() { return MdKind; }
    }

    private static final MdNode MD_NULL = new MdNode() {
        @Override
        public String toString() { return "NULL"; }
    };

    private static final MdNode MD_NOT_PARSED = new MdNode() {
        @Override
        public String toString() { return "NOT PARSED"; }
    };

    private record MdReference(String mdName) implements MdNode {
        @Override
        public String toString() { return mdName; }
    }

    private record MdGenericValue<T>(T value) implements MdNode {
        MdGenericValue {
            // This node should only hold values external to the MdNode hierarchy.
            Preconditions.checkArgument(!(value instanceof MdNode));
        }
        @Override
        public String toString() { return value.toString(); }
    }

    private record MdTuple(List<MdNode> mdFields) implements MdNode {
        @Override
        public String toString() { return mdFields.stream().map(Object::toString)
                .collect(Collectors.joining(", ", "!{", "}")); }
    }

    private record NamedMdNode(String name, MdNode node) implements MdNode {
        @Override
        public String toString() { return String.format("%s: %s", name, node); }
    }

    private record SpecialMdTupleNode(Type nodeType, List<NamedMdNode> namedMDFields) implements MdNode {

        public enum Type {
            DILocation,
            DIFile,
            DISubprogram,
            DILexicalBlock
        }

        @Override
        public String toString() {
            return String.format("!%s(%s)", nodeType,
                    namedMDFields.stream().map(Object::toString).collect(Collectors.joining(", ")));
        }

        public <T extends MdNode> Optional<T> getField(String fieldName) {
            for (NamedMdNode field : namedMDFields) {
                if (field.name().equals(fieldName)) {
                    return Optional.of((T)field.node());
                }
            }
            return Optional.empty();
        }
    }

    private ParsedType pointerTypeLayout(AddrSpaceContext ctx) {
        checkPointerAddressSpace(ctx);
        final int space = ctx == null ? 0 : Integer.parseInt(ctx.IntLit().getText());
        return new ParsedType(pointerType, dataLayout.getPointerAlignment(space));
    }

    private void checkPointerAddressSpace(AddrSpaceContext ctx) {
        final int space = ctx == null ? 0 : Integer.parseInt(ctx.IntLit().getText());
        if (dataLayout.pointerSizes.getOrDefault(space, dataLayout.pointerSize) != dataLayout.pointerSize) {
            throw new ParsingException("Different pointer sizes across address spaces are unsupported: address space " + space);
        }
        final int indexSize = dataLayout.pointerIndexSizes.getOrDefault(space,
                dataLayout.pointerIndexSizes.getOrDefault(0, dataLayout.pointerSize));
        if (indexSize != dataLayout.pointerSize) {
            throw new ParsingException("Pointer index widths different from pointer widths are unsupported: address space " + space);
        }
    }

    private long getAllocationAlignment(ParsedType type, AlignContext explicitAlignment) {
        if (explicitAlignment == null) {
            return type.alignment().preferred();
        }
        final BigInteger value = parseBigInteger(explicitAlignment.IntLit());
        if (value.signum() == 0) {
            return type.alignment().preferred();
        }
        check(value.signum() > 0 && value.bitCount() == 1 && value.bitLength() <= 33,
                "Unsupported allocation alignment in %s.", explicitAlignment);
        check(value.bitLength() <= dataLayout.pointerSize,
                "Allocation alignment cannot be represented by the program's pointer type in %s.", explicitAlignment);
        return value.longValueExact();
    }

    // Keep layout alongside the parsed type: pointers and integers can have the same
    // internal representation while LLVM assigns them different ABI alignments.
    private record ParsedType(Type type, Alignment alignment, int allocationSize) {
        private ParsedType(Type type, Alignment alignment) {
            final int size = TypeFactory.getInstance().getMemorySizeInBytes(type);
            this(type, alignment, size < 0 ? size : alignTo(size, alignment.abi()));
        }

        private Type allocationType() {
            final TypeFactory types = TypeFactory.getInstance();
            final int size = allocationSize();
            return size == types.getMemorySizeInBytes(type) ? type : types.getArrayType(type, 1, size);
        }
    }

    private static int alignTo(int size, int alignment) {
        return Math.addExact(size, Math.floorMod(-size, alignment));
    }

    private static final class DataLayout {

        private int pointerSize = 64;
        private final Map<Integer, Integer> pointerSizes = new HashMap<>();
        private final Map<Integer, Integer> pointerIndexSizes = new HashMap<>();
        private boolean bigEndian;
        // Integer widths need ordered lookup: use an exact match, then the next larger width, then the largest.
        private final NavigableMap<Integer, Alignment> integerAlignments = new TreeMap<>(Map.of(
                8, new Alignment(1, 1),
                16, new Alignment(2, 2),
                32, new Alignment(4, 4),
                64, new Alignment(4, 8)));
        // Floating-point widths use exact lookup, falling back to natural alignment; key order is unnecessary.
        private final Map<Integer, Alignment> floatAlignments = new HashMap<>(Map.of(
                16, new Alignment(2, 2),
                32, new Alignment(4, 4),
                64, new Alignment(8, 8),
                128, new Alignment(16, 16)));
        // Pointer address spaces use exact lookup, falling back to address space 0; key order is unnecessary.
        private final Map<Integer, Alignment> pointerAlignments = new HashMap<>(Map.of(
                0, new Alignment(8, 8)));
        private Alignment aggregateAlignment = new Alignment(1, 8);

        private DataLayout(String dataLayout) {
            if (!dataLayout.isEmpty()) {
                for (String entry : dataLayout.split("-")) {
                    visitDataLayoutEntry(entry);
                }
            }
        }

        private void visitDataLayoutEntry(String entry) {
            final String[] arguments = entry.substring(1).split(":");
            switch (entry.charAt(0)) {
                case 'e' -> bigEndian = false;
                case 'E' -> bigEndian = true;
                case 'p' -> visitPointerLayout(arguments);
                case 'i' -> visitIntegerLayout(arguments);
                case 'f' -> visitFloatLayout(arguments);
                case 'a' -> visitAggregateLayout(arguments);
            }
        }

        private ParsedType valueType(Type type) {
            if (type instanceof IntegerType integer) {
                return new ParsedType(type, getIntegerAlignment(integer.getBitWidth()));
            }
            throw new ParsingException("Unsupported LLVM value layout: %s", type);
        }

        private ParsedType structType(List<ParsedType> fields, boolean packed) {
            final List<Integer> offsets = new ArrayList<>();
            int offset = 0;
            int abi = packed ? 1 : aggregateAlignment.abi();
            boolean unknownSize = false;
            for (ParsedType field : fields) {
                final int alignment = packed ? 1 : field.alignment().abi();
                abi = Math.max(abi, alignment);
                offset = alignTo(offset, alignment);
                offsets.add(offset);
                // Only the last field may have unknown size (checked by TypeFactory).
                unknownSize = field.allocationSize() < 0;
                offset = unknownSize ? offset : Math.addExact(offset, field.allocationSize());
            }
            final int allocationSize = unknownSize ? -1 : alignTo(offset, abi);
            final Type type = TypeFactory.getInstance().getAggregateType(
                    fields.stream().map(ParsedType::type).toList(), offsets, allocationSize);
            final var alignment = new Alignment(abi, Math.max(abi, aggregateAlignment.preferred()));
            return new ParsedType(type, alignment, allocationSize);
        }

        private Alignment getPointerAlignment(int addressSpace) {
            return pointerAlignments.getOrDefault(addressSpace, pointerAlignments.get(0));
        }

        private Alignment getIntegerAlignment(int width) {
            final Map.Entry<Integer, Alignment> entry = integerAlignments.ceilingEntry(width);
            return (entry != null ? entry : integerAlignments.lastEntry()).getValue();
        }

        private Alignment getFloatAlignment(int width) {
            final Alignment alignment = floatAlignments.get(width);
            if (alignment != null) {
                return alignment;
            }
            // LLVM falls back to the smallest power of two at least as large as the type's size in bytes
            // when no floating-point alignment is specified (e.g., 79 bits -> 10 bytes -> 16-byte alignment).
            // See DataLayout::getAlignment: https://llvm.org/doxygen/DataLayout_8cpp_source.html
            final int naturalAlignment = Integer.highestOneBit(Math.ceilDiv(width, 8) - 1) << 1;
            return new Alignment(naturalAlignment, naturalAlignment);
        }

        private void visitPointerLayout(String[] arguments) {
            final int addressSpace = parseAddressSpace(arguments[0]);
            final int size = Integer.parseInt(arguments[1]);
            final int indexSize = arguments.length <= 4 ? size : Integer.parseInt(arguments[4]);
            check(size > 0, "Pointer size must be positive");
            check(addressSpace < (1 << 24), "Pointer address space exceeds LLVM's limit");
            check(indexSize > 0 && indexSize <= size, "Pointer index size must be positive and at most the pointer size");
            check(arguments.length <= 5, "Extra arguments");
            pointerAlignments.put(addressSpace, parseAlignment(arguments, 2, false));
            pointerSizes.put(addressSpace, size);
            pointerIndexSizes.put(addressSpace, indexSize);
            if (addressSpace == 0) {
                pointerSize = size;
            }
        }

        private void visitIntegerLayout(String[] arguments) {
            final int width = Integer.parseInt(arguments[0]);
            final Alignment alignment = parseAlignment(arguments, 1, false);
            check(width > 0, "Integer width must be positive");
            check(width != 8 || alignment.abi() == 1, "i8 must be byte-aligned");
            check(arguments.length <= 3, "Extra arguments");
            integerAlignments.put(width, alignment);
        }

        private void visitFloatLayout(String[] arguments) {
            final int width = Integer.parseInt(arguments[0]);
            check(width > 0, "Floating-point width must be positive");
            check(arguments.length <= 3, "Extra arguments");
            floatAlignments.put(width, parseAlignment(arguments, 1, false));
        }

        private void visitAggregateLayout(String[] arguments) {
            check(arguments.length <= 3, "Extra arguments");
            aggregateAlignment = parseAlignment(arguments, 1, true);
        }

        private static int parseAddressSpace(String text) {
            // TODO text has the form [<flags>][<as>][(<name>)]
            return text.isEmpty() ? 0 : Integer.parseInt(text);
        }

        private Alignment parseAlignment(String[] arguments, int index, boolean aggregate) {
            final int abi = Integer.parseInt(arguments[index]);
            final int preferred = arguments.length == index + 1 ? abi : Integer.parseInt(arguments[index + 1]);
            check(validAlignment(abi, aggregate) && validAlignment(preferred, aggregate),
                    "Alignment must be a power of two in bits, at least one byte");
            check(preferred >= abi, "Preferred alignment is smaller than ABI alignment");
            return new Alignment(Math.max(1, abi / 8), Math.max(1, preferred / 8));
        }

        private boolean validAlignment(int bits, boolean aggregate) {
            return aggregate && bits == 0 || bits >= 8 && bits < (1 << 16) && (bits & (bits - 1)) == 0;
        }

        private void check(boolean condition, String message) {
            if (!condition) {
                throw new ParsingException(message);
            }
        }
    }

    // Both alignment values are in bytes.
    private record Alignment(int abi, int preferred) { }

}
