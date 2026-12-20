package com.dat3m.dartagnan.frontend.spirv;

import com.dat3m.dartagnan.frontend.ParserInterface;
import com.dat3m.dartagnan.parsers.SpirvLexer;
import com.dat3m.dartagnan.parsers.SpirvParser;
import com.dat3m.dartagnan.program.Program;
import org.antlr.v4.runtime.CharStream;

import static com.dat3m.dartagnan.frontend.utils.AntlrUtil.newParser;

public class ParserSpirv implements ParserInterface<Program> {

    @Override
    public Program parse(CharStream charStream) {
        return newParser(charStream, SpirvLexer::new, SpirvParser::new).spv().accept(new VisitorSpirv());
    }
}
