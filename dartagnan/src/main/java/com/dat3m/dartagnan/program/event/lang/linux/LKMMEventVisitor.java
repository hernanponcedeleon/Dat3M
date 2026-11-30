package com.dat3m.dartagnan.program.event.lang.linux;

import com.dat3m.dartagnan.program.event.EventVisitor;

// Visitor for Linux kernel (LKMM) events.
// Events whose method is not overridden are visited by EventVisitor.visitLanguageEvent.
public interface LKMMEventVisitor<T> extends EventVisitor<T> {

    default T visitLKMMAddUnless(LKMMAddUnless e) { return visitLanguageEvent(e); }
    default T visitLKMMCmpXchg(LKMMCmpXchg e) { return visitLanguageEvent(e); }
    default T visitLKMMFetchOp(LKMMFetchOp e) { return visitLanguageEvent(e); }
    default T visitLKMMOpNoReturn(LKMMOpNoReturn e) { return visitLanguageEvent(e); }
    default T visitLKMMOpAndTest(LKMMOpAndTest e) { return visitLanguageEvent(e); }
    default T visitLKMMOpReturn(LKMMOpReturn e) { return visitLanguageEvent(e); }
    default T visitLKMMXchg(LKMMXchg e) { return visitLanguageEvent(e); }
    default T visitLKMMFence(LKMMFence e) { return visitLanguageEvent(e); }
    default T visitLKMMLoad(LKMMLoad e) { return visitLanguageEvent(e); }
    default T visitLKMMStore(LKMMStore e) { return visitLanguageEvent(e); }
    default T visitLKMMLock(LKMMLock e) { return visitLanguageEvent(e); }
    default T visitLKMMUnlock(LKMMUnlock e) { return visitLanguageEvent(e); }
}
