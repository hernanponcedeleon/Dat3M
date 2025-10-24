package com.dat3m.dartagnan.program.event;

import com.dat3m.dartagnan.program.event.core.*;
import com.dat3m.dartagnan.program.event.core.tangles.*;
import com.dat3m.dartagnan.program.event.core.annotations.CodeAnnotation;
import com.dat3m.dartagnan.program.event.core.threading.ThreadArgument;
import com.dat3m.dartagnan.program.event.lang.dat3m.NonDetChoice;
import com.dat3m.dartagnan.program.event.lang.svcomp.BeginAtomic;
import com.dat3m.dartagnan.program.event.lang.svcomp.EndAtomic;

public interface EventVisitor<T> {

    // ============================== General events ==============================
    T visitEvent(Event e);
    default T visitMemEvent(MemoryEvent e) { return visitEvent(e); }
    default T visitBlockingEvent(BlockingEvent e) { return visitEvent(e); }

    // ============================== Core-level events ==============================
    default T visitAssume(Assume e) { return visitEvent(e); }
    default T visitAssert(Assert e) { return visitEvent(e); }
    default T visitCondJump(CondJump e) { return visitEvent(e); }
    default T visitControlBarrier(ControlBarrier e) { return visitBlockingEvent(e); }
    default T visitExecutionStatus(ExecutionStatus e) { return visitEvent(e); }
    default T visitIfAsJump(IfAsJump e) { return visitCondJump(e); }
    default T visitLabel(Label e) { return visitEvent(e); }
    default T visitLocal(Local e) { return visitEvent(e); }
    default T visitSkip(Skip e) { return visitEvent(e); }

    default T visitGenericVisibleEvent(GenericVisibleEvent e) { return visitEvent(e); }
    default T visitMemCoreEvent(MemoryCoreEvent e) { return visitMemEvent(e); }
    default T visitLoad(Load e) { return visitMemCoreEvent(e); }
    default T visitStore(Store e) { return visitMemCoreEvent(e); }
    default T visitInit(Init e) { return visitStore(e); }
    default T visitAlloc(Alloc e) { return visitEvent(e); }
    // RMW core events
    default T visitRMWStore(RMWStore e) { return visitStore(e); }
    default T visitRMWStoreExclusive(RMWStoreExclusive e) { return visitStore(e); }
    // Threading
    default T visitThreadArgument(ThreadArgument e) { return visitEvent(e); }
    // NonUniform events
    default T visitNonUniformOpBase(NonUniformOpBase e) { return visitGenericVisibleEvent(e); }
    default T visitNonUniformOpBool(NonUniformOpBool e) { return visitNonUniformOpBase(e); }
    default T visitNonUniformOpArithmetic(NonUniformOpArithmetic e) { return visitNonUniformOpBase(e); }
    default T visitNonUniformOpBroadcast(NonUniformOpBroadcast e) { return visitNonUniformOpBase(e); }
    default T visitNonUniformOpShuffle(NonUniformOpShuffle e) { return visitNonUniformOpBase(e); }
    default T visitNonUniformOpBallot(NonUniformOpBallot e) { return visitNonUniformOpBase(e); }
    // Annotations
    default T visitCodeAnnotation(CodeAnnotation e) { return visitEvent(e); }

    // ============================== Language-level events ==============================
    // Events of a language dialect (LLVM, C11 atomics, LKMM, SPIR-V, architecture instructions, ...) are visited by
    // that dialect's visitor interface (e.g. LLVMEventVisitor), located in the dialect's event package.
    // If the visitor does not implement it, the event is visited here.
    default T visitLanguageEvent(Event e) {
        return e instanceof MemoryEvent memEvent ? visitMemEvent(memEvent) : visitEvent(e);
    }

    // ------------------ Intermediate events ------------------
    default T visitBeginAtomic(BeginAtomic e) { return visitEvent(e); }
    default T visitEndAtomic(EndAtomic e) { return visitEvent(e); }
    default T visitNonDetChoice(NonDetChoice e) { return visitEvent(e); }

}