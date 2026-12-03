package com.dat3m.dartagnan.program.event.lang.clitmus;

import com.dat3m.dartagnan.program.event.EventVisitor;

// Visitor for Litmus C.
public interface CEventVisitor<T> extends EventVisitor<T> {

    default T visitCCmpXchg(CCmpXchg e) { return visitLanguageEvent(e); }
    default T visitCFetchOp(CFetchOp e) { return visitLanguageEvent(e); }
    default T visitCLoad(CLoad e) { return visitLanguageEvent(e); }
    default T visitCStore(CStore e) { return visitLanguageEvent(e); }
    default T visitCThreadFence(CThreadFence e) { return visitLanguageEvent(e); }
    default T visitCXchg(CXchg e) { return visitLanguageEvent(e); }
    default T visitCStoreOp(CStoreOp e) { return visitLanguageEvent(e); }
}
