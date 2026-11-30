package com.dat3m.dartagnan.program.event.arch.ptx;

import com.dat3m.dartagnan.program.event.EventVisitor;

// Visitor for PTX instructions.
// Events whose method is not overridden are visited by EventVisitor.visitLanguageEvent.
public interface PTXEventVisitor<T> extends EventVisitor<T> {

    default T visitPtxRedOp(PTXRedOp e) { return visitLanguageEvent(e); }
    default T visitPtxAtomOp(PTXAtomOp e) { return visitLanguageEvent(e); }
    default T visitPtxAtomCAS(PTXAtomCAS e) { return visitLanguageEvent(e); }
    default T visitPtxAtomExch(PTXAtomExch e) { return visitLanguageEvent(e); }
}
