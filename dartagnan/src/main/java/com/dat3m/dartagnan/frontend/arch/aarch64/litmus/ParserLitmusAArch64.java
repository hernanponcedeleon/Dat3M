package com.dat3m.dartagnan.frontend.arch.aarch64.litmus;

import com.dat3m.dartagnan.exception.AbortErrorListener;
import com.dat3m.dartagnan.parsers.LitmusAArch64Lexer;
import com.dat3m.dartagnan.parsers.LitmusAArch64Parser;
import com.dat3m.dartagnan.frontend.ParserInterface;
import com.dat3m.dartagnan.program.Program;
import org.antlr.v4.runtime.*;

public class ParserLitmusAArch64 implements ParserInterface<Program> {

    @Override
    public Program parse(CharStream charStream) {
        LitmusAArch64Lexer lexer = new LitmusAArch64Lexer(charStream);
        lexer.addErrorListener(new AbortErrorListener());
        lexer.addErrorListener(new DiagnosticErrorListener(true));
        CommonTokenStream tokenStream = new CommonTokenStream(lexer);

        LitmusAArch64Parser parser = new LitmusAArch64Parser(tokenStream);
        parser.addErrorListener(new AbortErrorListener());
        parser.addErrorListener(new DiagnosticErrorListener(true));
        ParserRuleContext parserEntryPoint = parser.main();
        VisitorLitmusAArch64 visitor = new VisitorLitmusAArch64();

        return (Program) parserEntryPoint.accept(visitor);
    }
}
