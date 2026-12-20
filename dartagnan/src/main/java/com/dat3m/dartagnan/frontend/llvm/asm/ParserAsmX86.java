package com.dat3m.dartagnan.frontend.llvm.asm;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.parsers.AsmX86Lexer;
import com.dat3m.dartagnan.parsers.AsmX86Parser;
import com.dat3m.dartagnan.program.Function;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;
import org.antlr.v4.runtime.CharStream;

import java.util.List;

import static com.dat3m.dartagnan.frontend.utils.AntlrUtil.newParser;

public class ParserAsmX86 implements ParserAsm {

    private final VisitorAsmX86 visitor;

    public ParserAsmX86(Function llvmFunction, Register returnRegister, List<Expression> llvmArguments) {
        this.visitor = new VisitorAsmX86(llvmFunction, returnRegister, llvmArguments);
    }

    @Override
    @SuppressWarnings("unchecked")
    public List<Event> parse(CharStream charStream) {
        return (List<Event>) newParser(charStream, AsmX86Lexer::new, AsmX86Parser::new).asm().accept(visitor);
    }
}
