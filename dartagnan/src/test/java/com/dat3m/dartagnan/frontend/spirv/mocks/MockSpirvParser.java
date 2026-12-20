package com.dat3m.dartagnan.frontend.spirv.mocks;

import com.dat3m.dartagnan.parsers.SpirvLexer;
import com.dat3m.dartagnan.parsers.SpirvParser;
import org.antlr.v4.runtime.CharStreams;

import static com.dat3m.dartagnan.frontend.utils.AntlrUtil.newParser;

public final class MockSpirvParser {

    private MockSpirvParser() {}

    public static SpirvParser create(String input) {
        return newParser(CharStreams.fromString(input), SpirvLexer::new, SpirvParser::new);
    }
}
