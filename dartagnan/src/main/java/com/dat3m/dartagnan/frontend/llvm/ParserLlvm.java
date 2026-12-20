package com.dat3m.dartagnan.frontend.llvm;

import com.dat3m.dartagnan.frontend.ParserInterface;
import com.dat3m.dartagnan.parsers.LLVMIRLexer;
import com.dat3m.dartagnan.parsers.LLVMIRParser;
import com.dat3m.dartagnan.parsers.LLVMIRParser.CompilationUnitContext;
import com.dat3m.dartagnan.program.Program;
import org.antlr.v4.runtime.CharStream;

import static com.dat3m.dartagnan.frontend.utils.AntlrUtil.newParser;

public class ParserLlvm implements ParserInterface<Program> {

    @Override
    public Program parse(CharStream charStream) {
        final CompilationUnitContext compilationUnit =
                newParser(charStream, LLVMIRLexer::new, LLVMIRParser::new).compilationUnit();
        final VisitorLlvm visitor = new VisitorLlvm(compilationUnit);
        visitor.visitCompilationUnit(compilationUnit);
        // LLVM programs can be compiled to different targets,
        // thus we don't set the architectures.
        return visitor.buildProgram();
    }
}
