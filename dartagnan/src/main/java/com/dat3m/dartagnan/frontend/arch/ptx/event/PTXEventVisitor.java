package com.dat3m.dartagnan.frontend.arch.ptx.event;

import com.dat3m.dartagnan.program.event.EventVisitor;

public interface PTXEventVisitor<T> extends EventVisitor<T> {

    default T visitPtxRedOp(PTXRedOp e) { return visitLanguageEvent(e); }
    default T visitPtxAtomOp(PTXAtomOp e) { return visitLanguageEvent(e); }
    default T visitPtxAtomCAS(PTXAtomCAS e) { return visitLanguageEvent(e); }
    default T visitPtxAtomExch(PTXAtomExch e) { return visitLanguageEvent(e); }
}
