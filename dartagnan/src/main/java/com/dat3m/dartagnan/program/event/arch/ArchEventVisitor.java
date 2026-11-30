package com.dat3m.dartagnan.program.event.arch;

import com.dat3m.dartagnan.program.event.EventVisitor;

// Visitor for architecture-level instructions shared by several targets (from litmus tests or inline assembly).
// Events whose method is not overridden are visited by EventVisitor.visitLanguageEvent.
public interface ArchEventVisitor<T> extends EventVisitor<T> {

    default T visitStoreExclusive(StoreExclusive e) { return visitLanguageEvent(e); }
    default T visitXchg(Xchg e) { return visitLanguageEvent(e); }
    default T visitCas(CAS e) { return visitLanguageEvent(e); }
    default T visitRMWOp(RMWOp e) { return visitLanguageEvent(e); }
    default T visitRMWFetchOp(RMWFetchOp e) { return visitLanguageEvent(e); }
}
