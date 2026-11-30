package com.dat3m.dartagnan.program.event.arch.tso;

import com.dat3m.dartagnan.program.event.EventVisitor;

// Visitor for TSO (x86) instructions.
// Events whose method is not overridden are visited by EventVisitor.visitLanguageEvent.
public interface TSOEventVisitor<T> extends EventVisitor<T> {

    default T visitTSOXchg(TSOXchg e) { return visitLanguageEvent(e); }
}
