package com.dat3m.dartagnan.frontend.llvm.asm;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.parsers.AsmArmLexer;
import com.dat3m.dartagnan.parsers.AsmArmParser;
import com.dat3m.dartagnan.program.Function;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;
import org.antlr.v4.runtime.CharStream;

import java.util.List;

import static com.dat3m.dartagnan.frontend.utils.AntlrUtil.newParser;

public class ParserAsmArm implements ParserAsm {

    private final VisitorAsmArm visitor;

    public ParserAsmArm(Function llvmFunction, Register returnRegister, List<Expression> llvmArguments) {
        this.visitor = new VisitorAsmArm(llvmFunction, returnRegister, llvmArguments);
    }

    @Override
    @SuppressWarnings("unchecked")
    public List<Event> parse(CharStream charStream) {
        return (List<Event>) newParser(charStream, AsmArmLexer::new, AsmArmParser::new).asm().accept(visitor);
    }
}
