package com.dat3m.dartagnan.program.event.lang.catomic;

import com.dat3m.dartagnan.program.event.EventVisitor;

// Visitor for C11 atomics (litmus-C).
// Events whose method is not overridden are visited by EventVisitor.visitLanguageEvent.
public interface AtomicEventVisitor<T> extends EventVisitor<T> {

    default T visitAtomicCmpXchg(AtomicCmpXchg e) { return visitLanguageEvent(e); }
    default T visitAtomicFetchOp(AtomicFetchOp e) { return visitLanguageEvent(e); }
    default T visitAtomicLoad(AtomicLoad e) { return visitLanguageEvent(e); }
    default T visitAtomicStore(AtomicStore e) { return visitLanguageEvent(e); }
    default T visitAtomicThreadFence(AtomicThreadFence e) { return visitLanguageEvent(e); }
    default T visitAtomicXchg(AtomicXchg e) { return visitLanguageEvent(e); }
    default T visitAtomicOp(AtomicOp e) { return visitLanguageEvent(e); }
}
