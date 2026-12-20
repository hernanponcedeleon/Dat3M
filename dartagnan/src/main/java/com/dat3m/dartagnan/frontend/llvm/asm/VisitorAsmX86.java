package com.dat3m.dartagnan.frontend.llvm.asm;

import com.dat3m.dartagnan.frontend.arch.x86.TSO;
import com.dat3m.dartagnan.parsers.AsmX86BaseVisitor;
import com.dat3m.dartagnan.parsers.AsmX86Lexer;
import com.dat3m.dartagnan.parsers.AsmX86Parser;
import com.dat3m.dartagnan.parsers.AsmX86Parser.*;
import com.dat3m.dartagnan.program.event.Event;
import org.antlr.v4.runtime.CharStream;

import java.util.ArrayList;
import java.util.List;

import static com.dat3m.dartagnan.frontend.utils.AntlrUtil.newParser;

class VisitorAsmX86 extends AsmX86BaseVisitor<Object> {

    private final List<Event> asmInstructions = new ArrayList<>();

    @SuppressWarnings("unchecked")
    static List<Event> parse(CharStream asmCode) {
        return (List<Event>) newParser(asmCode, AsmX86Lexer::new, AsmX86Parser::new).asm()
                .accept(new VisitorAsmX86());
    }

    private VisitorAsmX86() {}

    @Override
    public List<Event> visitAsm(AsmContext ctx) {
        visitChildren(ctx);
        return new ArrayList<>(asmInstructions);
    }

    @Override
    public Object visitX86Fence(X86FenceContext ctx) {
        asmInstructions.add(TSO.newMemoryFence(ctx.X86Fence().getText()));
        return null;
    }
}
