package com.dat3m.dartagnan.frontend.arch.x86.event;

import com.dat3m.dartagnan.program.event.EventVisitor;

public interface TSOEventVisitor<T> extends EventVisitor<T> {

    default T visitTSOXchg(TSOXchg e) { return visitLanguageEvent(e); }
}
