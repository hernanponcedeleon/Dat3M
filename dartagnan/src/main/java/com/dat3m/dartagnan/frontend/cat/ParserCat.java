package com.dat3m.dartagnan.frontend.cat;

import com.dat3m.dartagnan.GlobalSettings;
import com.dat3m.dartagnan.parsers.CatLexer;
import com.dat3m.dartagnan.parsers.CatParser;
import com.dat3m.dartagnan.wmm.Wmm;
import org.antlr.v4.runtime.CharStream;
import org.antlr.v4.runtime.CharStreams;

import java.io.IOException;
import java.nio.file.Path;

import static com.dat3m.dartagnan.frontend.utils.AntlrUtil.newParser;

public class ParserCat {

    private final Path includePath;

    public ParserCat() {
        includePath = GlobalSettings.getCatDirectory();
    }

    public ParserCat(Path includePath) {
        this.includePath = includePath;
    }

    public Wmm parse(Path path) throws IOException {
        return parse(CharStreams.fromPath(path), path.toString());
    }

    public Wmm parse(String raw) {
        return parse(CharStreams.fromString(raw), "<input>");
    }

    private Wmm parse(CharStream charStream, String currentFileName) {
        final CatParser parser = newParser(charStream, CatLexer::new, CatParser::new);
        return (Wmm) parser.mcm().accept(new VisitorCat(includePath, currentFileName));
    }
}
