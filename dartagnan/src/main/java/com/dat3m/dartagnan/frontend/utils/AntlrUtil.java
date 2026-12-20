package com.dat3m.dartagnan.frontend.utils;

import com.dat3m.dartagnan.exception.AbortErrorListener;
import org.antlr.v4.runtime.*;

import java.util.function.Function;

/**
 * Shared setup of ANTLR lexer/parser pairs: any syntax error aborts parsing with a
 * {@link com.dat3m.dartagnan.exception.ParsingException}.
 */
public final class AntlrUtil {

    private AntlrUtil() {}

    public static <P extends Parser> P newParser(CharStream input,
                                                 Function<CharStream, ? extends Lexer> lexerFactory,
                                                 Function<TokenStream, P> parserFactory) {
        final Lexer lexer = lexerFactory.apply(input);
        lexer.removeErrorListeners();
        lexer.addErrorListener(new AbortErrorListener());

        final P parser = parserFactory.apply(new CommonTokenStream(lexer));
        parser.removeErrorListeners();
        parser.addErrorListener(new AbortErrorListener());
        return parser;
    }
}
