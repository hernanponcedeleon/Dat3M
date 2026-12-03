package com.dat3m.dartagnan.program.event.lang.llvm;

import com.dat3m.dartagnan.program.event.EventVisitor;

public interface LLVMEventVisitor<T> extends EventVisitor<T> {

    default T visitLlvmCmpXchg(LlvmCmpXchg e) { return visitLanguageEvent(e); }
    default T visitLlvmRMW(LlvmRMW e) { return visitLanguageEvent(e); }
    default T visitLlvmLoad(LlvmLoad e) { return visitLanguageEvent(e); }
    default T visitLlvmStore(LlvmStore e) { return visitLanguageEvent(e); }
    default T visitLlvmXchg(LlvmXchg e) { return visitLanguageEvent(e); }
    default T visitLlvmFence(LlvmFence e) { return visitLanguageEvent(e); }
}
