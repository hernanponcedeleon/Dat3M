package com.dat3m.dartagnan.frontend.llvm.asm;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.parsers.AsmPPCLexer;
import com.dat3m.dartagnan.parsers.AsmPPCParser;
import com.dat3m.dartagnan.program.Function;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;
import org.antlr.v4.runtime.CharStream;

import java.util.List;

import static com.dat3m.dartagnan.frontend.utils.AntlrUtil.newParser;

public class ParserAsmPPC implements ParserAsm {

    private final VisitorAsmPPC visitor;

    public ParserAsmPPC(Function llvmFunction, Register returnRegister, List<Expression> llvmArguments) {
        this.visitor = new VisitorAsmPPC(llvmFunction, returnRegister, llvmArguments);
    }

    @Override
    @SuppressWarnings("unchecked")
    public List<Event> parse(CharStream charStream) {
        return (List<Event>) newParser(charStream, AsmPPCLexer::new, AsmPPCParser::new).asm().accept(visitor);
    }
}
