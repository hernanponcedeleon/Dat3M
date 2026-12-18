package com.dat3m.dartagnan.program.processing.compilation;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.Type;
import com.dat3m.dartagnan.expression.type.BooleanType;
import com.dat3m.dartagnan.expression.type.IntegerType;
import com.dat3m.dartagnan.frontend.c.C;
import com.dat3m.dartagnan.frontend.c.event.*;
import com.dat3m.dartagnan.frontend.c.linux.Linux;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.frontend.arch.common.*;
import com.dat3m.dartagnan.program.event.core.*;
import com.dat3m.dartagnan.frontend.c.linux.event.*;
import com.dat3m.dartagnan.frontend.llvm.event.*;

import java.util.List;

import static com.dat3m.dartagnan.program.event.EventFactory.*;
import static com.dat3m.dartagnan.frontend.arch.riscv.RISCV.AMO;
import static com.dat3m.dartagnan.frontend.arch.riscv.RISCV.LRSC;
import static com.dat3m.dartagnan.frontend.arch.riscv.RISCV.MO_ACQ;
import static com.dat3m.dartagnan.frontend.arch.riscv.RISCV.MO_ACQ_REL;
import static com.dat3m.dartagnan.frontend.arch.riscv.RISCV.MO_REL;
import static com.google.common.base.Verify.verify;

//FIXME: Some compilations generate simple load/store operations with memory orderings, however,
// it seems that RISCV does not support mo's on arbitrary memory operations (only on LL/SC and AMOs).
class VisitorRISCV extends Compiler.Visitor implements ArchEventVisitor<List<Event>>, LLVMCompilationVisitor, CEventVisitor<List<Event>>, LinuxEventVisitor<List<Event>> {
    // Some language memory models (e.g. RC11) are non-dependency tracking and might need a
    // strong version of no-OOTA, thus we need to strength the compilation. None of the usual paper
    // "Repairing Sequential Consistency in C/C++11"
    // "Outlawing Ghosts: Avoiding Out-of-Thin-Air Results"
    // talk about compilation to RISCV, but since it is closer to ARMv8 than Power
    // we use the same scheme as AMRv8
    private final boolean useRC11Scheme;

    protected VisitorRISCV(boolean useRC11Scheme) {
        this.useRC11Scheme = useRC11Scheme;
    }

    @Override
    public List<Event> visitStoreExclusive(StoreExclusive e) {
        Store store = newCoreStoreConditional(e.getAddress(), e.getMemValue(), false, e.getMo());

        return eventSequence(
                store,
                newExecutionStatusWithDependencyTracking(e.getResultRegister(), store)
        );
    }

    @Override
    public List<Event> visitXchg(Xchg e) {

        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        Register dummy = funcToBeCompiled.newRegister(resultRegister.getType());

        String loadMo = e.hasTag(MO_ACQ) || e.hasTag(MO_ACQ_REL) ? MO_ACQ : "";
        String storeMo = e.hasTag(MO_REL) || e.hasTag(MO_ACQ_REL) ? MO_REL : "";

        Load load = newRMWLoadWithMo(dummy, address, loadMo);
        load.addTags(AMO);
        Store store = newRMWStoreWithMo(load, address, e.getValue(), storeMo);
        store.addTags(AMO);

        return eventSequence(
                load,
                store,
                newLocal(resultRegister, dummy)
        );
    }

    @Override
    public List<Event> visitRMWFetchOp(RMWFetchOp e) {

        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        Register dummy = funcToBeCompiled.newRegister(resultRegister.getType());
        Expression value = expressions.makeBinary(dummy, e.getOperator(), e.getOperand());

        String loadMo = e.hasTag(MO_ACQ) || e.hasTag(MO_ACQ_REL) ? MO_ACQ : "";
        String storeMo = e.hasTag(MO_REL) || e.hasTag(MO_ACQ_REL) ? MO_REL : "";

        Load load = newRMWLoadWithMo(dummy, address, loadMo);
        load.addTags(AMO);
        Store store = newRMWStoreWithMo(load, address, value, storeMo);
        store.addTags(AMO);

        return eventSequence(
                load,
                store,
                newLocal(resultRegister, dummy)
        );
    }

    // =============================================================================================
    // =========================================== LLVM ============================================
    // =============================================================================================

    @Override
    public List<Event> visitLlvmLoad(LlvmLoad e) {
        String mo = e.getMo();
        Event optionalBarrierBefore = C.MO_SC.equals(mo) ? newRWRWFence() : null;
        Event optionalBarrierAfter = C.MO_SC.equals(mo) || C.MO_ACQUIRE.equals(mo) ? newRRWFence() : null;

        return eventSequence(
                optionalBarrierBefore,
                newLoad(e.getResultRegister(), e.getAddress()),
                optionalBarrierAfter
        );
    }

    @Override
    public List<Event> visitLlvmStore(LlvmStore e) {
        String mo = e.getMo();
        Event optionalBarrierBefore = C.MO_SC.equals(mo) || C.MO_RELEASE.equals(mo) || useRC11Scheme
                ? newRWWFence()
                : null;

        return eventSequence(
                optionalBarrierBefore,
                newStore(e.getAddress(), e.getMemValue())
        );
    }

    @Override
    public List<Event> visitLlvmXchg(LlvmXchg e) {
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Load load = newCoreLoadReserved(resultRegister, address, extractLoadMoFromCMo(mo));
        Store store = newCoreStoreConditional(address, e.getValue(), true, extractStoreMoFromCMo(mo));

        return eventSequence(
                load,
                newFakeCtrlDep(resultRegister),
                store
        );
    }

    @Override
    public List<Event> visitLlvmRMW(LlvmRMW e) {
        Register resultRegister = e.getResultRegister();
        Type type = resultRegister.getType();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Register dummyReg = funcToBeCompiled.newRegister(type);
        Local localOp = newLocal(dummyReg, expressions.makeIntBinary(resultRegister, e.getOperator(), e.getOperand()));

        Load load = newCoreLoadReserved(resultRegister, address, extractLoadMoFromCMo(mo));
        Store store = newCoreStoreConditional(address, dummyReg, true, extractStoreMoFromCMo(mo));

        return eventSequence(
                load,
                newFakeCtrlDep(resultRegister),
                localOp,
                store
        );
    }

    @Override
    public List<Event> newLlvmCmpXchg(Register oldValue, Register success, Expression address, Expression expected,
            Expression newValue, String mo, boolean strong) {
        verify(success.getType() instanceof BooleanType, "Non-boolean success register.");

        Local casCmpResult = newLocal(success, expressions.makeEQ(oldValue, expected));
        Label casEnd = newLabel("CAS_end");
        CondJump branchOnCasCmpResult = newJumpUnless(success, casEnd);

        Load load = newCoreLoadReserved(oldValue, address, extractLoadMoFromCMo(mo));
        Store store = newCoreStoreConditional(address, newValue, strong, extractStoreMoFromCMo(mo));

        return eventSequence(
                load,
                casCmpResult,
                branchOnCasCmpResult,
                store,
                strong ? null : newExecutionStatus(success, store),
                strong ? null : newLocal(success, expressions.makeNot(success)),
                casEnd
        );
    }

    @Override
    public List<Event> visitLlvmFence(LlvmFence e) {
        Event fence = switch (e.getMo()) {
            case C.MO_ACQUIRE         -> newRRWFence();
            case C.MO_RELEASE         -> newRWWFence();
            case C.MO_ACQUIRE_RELEASE -> newTsoFence();
            case C.MO_SC              -> newRWRWFence();
            default -> null;
        };

        return eventSequence(
                fence
        );
    }

    // =============================================================================================
    // ============================================ C11 ============================================
    // =============================================================================================

    @Override
    public List<Event> visitCCmpXchg(CCmpXchg e) {
        Register resultRegister = e.getResultRegister();
        Type type = resultRegister.getType();
        Expression address = e.getAddress();
        Expression value = e.getStoreValue();
        String mo = e.getMo();
        Expression expectedAddr = e.getAddressOfExpected();
        Register booleanResultRegister = type instanceof BooleanType ? resultRegister :
                funcToBeCompiled.newRegister(types.getBooleanType());
        Register regExpected = funcToBeCompiled.newRegister(type);
        Register regValue = funcToBeCompiled.newRegister(type);

        Load loadExpected = newLoad(regExpected, expectedAddr);
        Store storeExpected = newStore(expectedAddr, regValue);
        Label casFail = newLabel("CAS_fail");
        Label casEnd = newLabel("CAS_end");
        Local casCmpResult = newLocal(booleanResultRegister, expressions.makeEQ(regValue, regExpected));
        CondJump branchOnCasCmpResult = newJumpUnless(booleanResultRegister, casFail);
        CondJump gotoCasEnd = newGoto(casEnd);
        Load loadValue = newCoreLoadReserved(regValue, address, extractLoadMoFromCMo(mo));
        Store storeValue = newCoreStoreConditional(address, value, e.isStrong(), extractStoreMoFromCMo(mo));
        Register statusReg = funcToBeCompiled.newRegister("status(" + e.getLocalId() + ")", types.getBooleanType());
        // We normally make the following two events optional.
        // Here we make them mandatory to guarantee correct dependencies.
        ExecutionStatus execStatus = newExecutionStatusWithDependencyTracking(statusReg, storeValue);
        Local updateCasCmpResult = newLocal(booleanResultRegister, expressions.makeNot(statusReg));
        Local castResult = type instanceof BooleanType ? null :
                newLocal(resultRegister, expressions.makeCast(booleanResultRegister, type));
        return eventSequence(
                loadExpected,
                loadValue,
                casCmpResult,
                branchOnCasCmpResult,
                storeValue,
                execStatus,
                updateCasCmpResult,
                gotoCasEnd,
                casFail,
                storeExpected,
                casEnd,
                castResult
        );
    }

    @Override
    public List<Event> visitCFetchOp(CFetchOp e) {
        Register resultRegister = e.getResultRegister();
        Type type = resultRegister.getType();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Register dummyReg = funcToBeCompiled.newRegister(type);
        Local localOp = newLocal(dummyReg, expressions.makeIntBinary(resultRegister, e.getOperator(), e.getOperand()));

        Load load = newCoreLoadReserved(resultRegister, address, extractLoadMoFromCMo(mo));
        Store store = newCoreStoreConditional(address, dummyReg, true, extractStoreMoFromCMo(mo));

        return eventSequence(
                load,
                newFakeCtrlDep(resultRegister),
                localOp,
                store
        );
    }

    @Override
    public List<Event> visitCLoad(CLoad e) {
        String mo = e.getMo();
        Event optionalBarrierBefore = C.MO_SC.equals(mo) ? newRWRWFence() : null;
        Event optionalBarrierAfter = C.MO_SC.equals(mo) || C.MO_ACQUIRE.equals(mo) ? newRRWFence() : null;

        return eventSequence(
                optionalBarrierBefore,
                newLoad(e.getResultRegister(), e.getAddress()),
                optionalBarrierAfter
        );
    }

    @Override
    public List<Event> visitCStore(CStore e) {
        String mo = e.getMo();
        Event optionalBarrierBefore = C.MO_SC.equals(mo) || C.MO_RELEASE.equals(mo) || useRC11Scheme ? newRWWFence() : null;

        return eventSequence(
                optionalBarrierBefore,
                newStore(e.getAddress(), e.getMemValue())
        );
    }

    @Override
    public List<Event> visitCFence(CFence e) {
        Event fence = switch (e.getMo()) {
            case C.MO_ACQUIRE         -> newRRWFence();
            case C.MO_RELEASE         -> newRWWFence();
            case C.MO_ACQUIRE_RELEASE -> newTsoFence();
            case C.MO_SC              -> newRWRWFence();
            default -> null;
        };

        return eventSequence(
                fence
        );
    }

    @Override
    public List<Event> visitCXchg(CXchg e) {
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Load load = newCoreLoadReserved(resultRegister, address, extractLoadMoFromCMo(mo));
        Store store = newCoreStoreConditional(address, e.getValue(), true, extractStoreMoFromCMo(mo));

        return eventSequence(
                load,
                newFakeCtrlDep(resultRegister),
                store
        );
    }

    // =============================================================================================
    // =========================================== LKMM ============================================
    // =============================================================================================
    // TODO: Many of the Linux-RMW compilations generate mo-less LL/SC instructions, though they do generated barriers.
    //  This contrasts with the compilation of C11 atomics which generate LL/SC with fitting mo.
    //  Is this mismatch intended?

    @Override
    public List<Event> visitLinuxLoad(LinuxLoad e) {
        String mo = e.getMo();
        Event optionalMemoryBarrier = mo.equals(Linux.MO_ACQUIRE) ? newRRWFence() : null;

        return eventSequence(
                newLoad(e.getResultRegister(), e.getAddress()),
                optionalMemoryBarrier
        );

    }

    @Override
    public List<Event> visitLinuxStore(LinuxStore e) {
        String mo = e.getMo();

        Event optionalMemoryBarrierBefore = mo.equals(Linux.MO_RELEASE) ? newRWWFence() : null;
        Event optionalMemoryBarrierAfter = mo.equals(Linux.MO_MB) ? newRWRWFence() : null;

        return eventSequence(
                optionalMemoryBarrierBefore,
                newStore(e.getAddress(), e.getMemValue()),
                optionalMemoryBarrierAfter
        );

    }

    @Override
    public List<Event> visitLinuxFence(LinuxFence e) {
        Event optionalMemoryBarrier = switch (e.getMo()) {
            // smp_mb()
            // https://elixir.bootlin.com/linux/v5.18/source/include/asm-generic/barrier.h
            // https://elixir.bootlin.com/linux/v5.18/source/arch/riscv/include/asm/barrier.h
            case Linux.MO_MB,
                 Linux.BEFORE_ATOMIC,
                 Linux.AFTER_ATOMIC -> newRWRWFence();
            // smp_rmb()
            case Linux.MO_RMB -> newRRFence();
            // smp_wmb()
            case Linux.MO_WMB -> newWWFence();
            // ##define smp_mb__after_spinlock()	RISCV_FENCE(iorw,iorw)
            // 		https://elixir.bootlin.com/linux/v6.1/source/arch/riscv/include/asm/barrier.h#L72
            // RISCV_FENCE(iorw,iorw) imposes ordering both on devices and memory
            // 		https://github.com/westerndigitalcorporation/RISC-V-Linux/blob/master/linux/arch/riscv/include/asm/barrier.h
            // Since the memory model says nothing about devices, we use RISCV_FENCE(rw,rw) which I think
            // gives the ordering we want wrt. memory
            case Linux.AFTER_SPINLOCK -> newRWRWFence();
            // #define smp_mb__after_unlock_lock()	smp_mb()  /* Full ordering for lock. */
            // 		https://elixir.bootlin.com/linux/v6.1/source/include/linux/rcupdate.h#L1008
            // It seem to be only used for RCU related stuff in the kernel so it makes sense
            // it is defined in that header file
            case Linux.AFTER_UNLOCK_LOCK -> newRWRWFence();
            // https://elixir.bootlin.com/linux/v6.1/source/include/linux/compiler.h#L86
            case Linux.BARRIER -> null;
            default ->
                    throw new UnsupportedOperationException("Compilation of fence " + e.getMo() + " is not supported");
        };

        return eventSequence(
                optionalMemoryBarrier
        );
    }

    @Override
    public List<Event> visitLinuxCmpXchg(LinuxCmpXchg e) {
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Register dummy = funcToBeCompiled.newRegister(e.getResultRegister().getType());
        Register statusReg = funcToBeCompiled.newRegister(types.getBooleanType());
        Label casEnd = newLabel("CAS_end");
        CondJump branchOnCasCmpResult = newJump(expressions.makeNEQ(dummy, e.getExpectedValue()), casEnd);

        Load load = newCoreLoadReserved(dummy, address, ""); // TODO: No mo on the load?
        String moStore = mo.equals(Linux.MO_MB) ? MO_REL : "";
        Store store = newCoreStoreConditional(address, e.getStoreValue(), true, moStore);
        ExecutionStatus status = newExecutionStatusWithDependencyTracking(statusReg, store);
        Label label = newLabel("FakeDep");
        Event fakeCtrlDep = newJump(statusReg, label); // TODO: Do we really need a fakedep from the store?

        return eventSequence(
                optionalMemoryBarrierBefore(mo),
                load,
                branchOnCasCmpResult,
                store,
                status,
                fakeCtrlDep,
                label,
                optionalMemoryBarrierAfter(mo),
                casEnd,
                newLocal(resultRegister, dummy)
        );
    }

    // Following
    // https://five-embeddev.com/riscv-isa-manual/latest/memory.html#sec:memory:porting
    // The linux kernel uses AMO instructions which we don't yet support
    @Override
    public List<Event> visitLinuxXchg(LinuxXchg e) {
        Register resultRegister = e.getResultRegister();
        Type type = resultRegister.getType();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Register dummy = funcToBeCompiled.newRegister(type);
        Register statusReg = funcToBeCompiled.newRegister(types.getBooleanType());
        String moLoad = mo.equals(Linux.MO_MB) || mo.equals(Linux.MO_ACQUIRE) ? MO_ACQ : "";
        Load load = newCoreLoadReserved(dummy, address, moLoad);
        String moStore = mo.equals(Linux.MO_MB) || mo.equals(Linux.MO_RELEASE) ? MO_ACQ_REL : "";
        Store store = newCoreStoreConditional(address, e.getValue(), true, moStore);
        ExecutionStatus status = newExecutionStatusWithDependencyTracking(statusReg, store);
        Label label = newLabel("FakeDep");
        Event fakeCtrlDep = newJump(statusReg, label); // TODO: Do we really need a fakedep from the store?

        return eventSequence(
                load,
                store,
                status,
                newLocal(resultRegister, dummy),
                fakeCtrlDep,
                label,
                optionalMemoryBarrierAfter(mo)
        );
    }

    // Following
    // https://five-embeddev.com/riscv-isa-manual/latest/memory.html#sec:memory:porting
    // The linux kernel uses AMO instructions which we don't yet support
    @Override
    public List<Event> visitLinuxOpNoReturn(LinuxOpNoReturn e) {
        Expression address = e.getAddress();
        String mo = e.getMo();
        IntegerType type = (IntegerType)e.getAccessType();

        Register dummy = funcToBeCompiled.newRegister(type);
        Register statusReg = funcToBeCompiled.newRegister(types.getBooleanType());
        Expression storeValue = expressions.makeIntBinary(dummy, e.getOperator(), e.getOperand());
        String moLoad = mo.equals(Linux.MO_MB) || mo.equals(Linux.MO_ACQUIRE) ? MO_ACQ : "";
        Load load = newCoreLoadReserved(dummy, address, moLoad);
        String moStore = mo.equals(Linux.MO_MB) || mo.equals(Linux.MO_RELEASE) ? MO_ACQ_REL : "";
        Store store = newCoreStoreConditional(address, storeValue, true, moStore);
        ExecutionStatus status = newExecutionStatusWithDependencyTracking(statusReg, store);
        Label label = newLabel("FakeDep");
        Event fakeCtrlDep = newJump(statusReg, label); // TODO: Do we really need a fakedep from the store?

        return eventSequence(
                load,
                store,
                status,
                fakeCtrlDep,
                label
        );
    }

    // The linux kernel uses AMO instructions which we don't yet support
    // The scheme is not described in
    // https://five-embeddev.com/riscv-isa-manual/latest/memory.html#sec:memory:porting
    // Since in VisitorArm8 this one is similar to visitRMWCmpXchg
    // we also make it scheme similar to the one of visitRMWCmpXchg in this class
    @Override
    public List<Event> visitLinuxFetchOp(LinuxFetchOp e) {
        Register resultRegister = e.getResultRegister();
        Type type = resultRegister.getType();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Register dummy = funcToBeCompiled.newRegister(type);
        Register statusReg = funcToBeCompiled.newRegister(types.getBooleanType());
        Expression value = expressions.makeIntBinary(dummy, e.getOperator(), e.getOperand());

        Load load = newCoreLoadReserved(dummy, address, ""); // TODO: No mo on the load?
        String moStore = mo.equals(Linux.MO_MB) ? MO_REL : "";
        Store store = newCoreStoreConditional(address, value, true, moStore);
        ExecutionStatus status = newExecutionStatusWithDependencyTracking(statusReg, store);
        Label label = newLabel("FakeDep");
        Event fakeCtrlDep = newJump(statusReg, label); // TODO: Do we really need a fakedep from the store?

        return eventSequence(
                optionalMemoryBarrierBefore(mo),
                load,
                store,
                status,
                newLocal(resultRegister, dummy),
                fakeCtrlDep,
                label,
                optionalMemoryBarrierAfter(mo)
        );
    }

    // The linux kernel uses AMO instructions which we don't yet support
    // The scheme is not described in
    // https://five-embeddev.com/riscv-isa-manual/latest/memory.html#sec:memory:porting
    // Since in VisitorArm8 this one is similar to visitRMWCmpXchg
    // we also make it scheme similar to the one of visitRMWCmpXchg in this class
    @Override
    public List<Event> visitLinuxOpReturn(LinuxOpReturn e) {
        Register resultRegister = e.getResultRegister();
        Type type = resultRegister.getType();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Register dummy = funcToBeCompiled.newRegister(type);
        Register statusReg = funcToBeCompiled.newRegister(types.getBooleanType());

        Load load = newCoreLoadReserved(dummy, address, ""); // TODO: No mo on the load?
        String moStore = mo.equals(Linux.MO_MB) ? MO_REL : "";
        Store store = newCoreStoreConditional(address, dummy, true, moStore);
        ExecutionStatus status = newExecutionStatusWithDependencyTracking(statusReg, store);
        Label label = newLabel("FakeDep");
        Event fakeCtrlDep = newJump(statusReg, label); // TODO: Do we really need a fakedep from the store?

        return eventSequence(
                optionalMemoryBarrierBefore(mo),
                load,
                newLocal(dummy, expressions.makeIntBinary(dummy, e.getOperator(), e.getOperand())),
                store,
                status,
                newLocal(resultRegister, dummy),
                fakeCtrlDep,
                label,
                optionalMemoryBarrierAfter(mo)
        );
    }

    // This is a simplified version that should be correct according to the instruction's semantics.
    // The implementation from the kernel is overly complicated, but since it relies on several macros
    // (atomic_add_unless -> atomic_fetch_add_unless -> atomic_try_cmpxchg -> atomic_cmpxchg)
    // and not on inlined assembly, we don't really need to test that the compilation is correct
    // (the other methods implementing the macros are been tested already).
    @Override
    public List<Event> visitLinuxAddUnless(LinuxAddUnless e) {
        Register resultRegister = e.getResultRegister();
        Type type = resultRegister.getType();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Register regValue = funcToBeCompiled.newRegister(type);
        Expression value = expressions.makeAdd(regValue, e.getOperand());

        Load load = newCoreLoadReserved(regValue, address, ""); // TODO: No mo on the load?
        String moStore = mo.equals(Linux.MO_MB) ? MO_REL : "";
        Store store = newCoreStoreConditional(address, value, true, moStore);

        // TODO: Why does this use a different fake dep (from the load) than the other RMW events (from the store)?
        List<Event> fakeCtrlDep = newFakeCtrlDep(regValue);

        Register dummy = funcToBeCompiled.newRegister(types.getBooleanType());
        Expression unless = e.getCmp();
        Label cauEnd = newLabel("CAddU_end");
        CondJump branchOnCauCmpResult = newJumpUnless(dummy, cauEnd);

        return eventSequence(
                load,
                newLocal(dummy, expressions.makeNEQ(regValue, unless)),
                branchOnCauCmpResult,
                store,
                fakeCtrlDep,
                optionalMemoryBarrierAfter(mo),
                cauEnd,
                newLocal(resultRegister, expressions.makeCast(dummy, resultRegister.getType()))
        );
    }

    // The implementation is arch_${atomic}_op_return(i, v) == 0;
    //     https://elixir.bootlin.com/linux/v5.18/source/scripts/atomic/fallbacks/sub_and_test
    //     https://elixir.bootlin.com/linux/v5.18/source/scripts/atomic/fallbacks/inc_and_test
    //     https://elixir.bootlin.com/linux/v5.18/source/scripts/atomic/fallbacks/dec_and_test
    @Override
    public List<Event> visitLinuxOpAndTest(LinuxOpAndTest e) {
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        String mo = e.getMo();
        Register dummy = funcToBeCompiled.newRegister(e.getAccessType());
        Expression testResult = expressions.makeNot(expressions.makeBooleanCast(dummy));

        // TODO: No mo on the load?
        String storeMo = mo.equals(Linux.MO_MB) ? MO_REL : "";

        Load load = newCoreLoadReserved(dummy, address, "");
        Local localOp = newLocal(dummy, expressions.makeIntBinary(dummy, e.getOperator(), e.getOperand()));
        Store store = newCoreStoreConditional(address, dummy, true, storeMo);
        Local testOp = newLocal(resultRegister, expressions.makeCast(testResult, resultRegister.getType()));

        return eventSequence(
                load,
                localOp,
                store,
                newFakeCtrlDep(dummy),
                optionalMemoryBarrierAfter(mo),
                testOp
        );
    }

    @Override
    public List<Event> visitLinuxLock(LinuxLock e) {
        IntegerType type = (IntegerType)e.getAccessType();
        Expression one = expressions.makeOne(type);
        Expression zero = expressions.makeZero(type);
        Register dummy = funcToBeCompiled.newRegister(type);
        // From this "unofficial" source (there is no RISCV specific implementation in the kernel)
        // https://github.com/westerndigitalcorporation/RISC-V-Linux/blob/master/linux/arch/riscv/include/asm/spinlock.h
        // We replace AMO instructions with LL/SC
        return eventSequence(
                newCoreLoadReserved(dummy, e.getLock(), ""),
                newAssume(expressions.makeEQ(dummy, zero)),
                newCoreStoreConditional(e.getLock(), one, true, ""),
                newRRWFence()
        );
    }

    @Override
    public List<Event> visitLinuxUnlock(LinuxUnlock e) {
        return eventSequence(
                newRWWFence(),
                newStore(e.getAddress(), expressions.makeZero((IntegerType)e.getAccessType()))
        );
    }

    private Event optionalMemoryBarrierBefore(String mo) {
        return switch (mo) {
            case Linux.MO_RELEASE -> newRWWFence();
            default -> null;
        };
    }

    private Event optionalMemoryBarrierAfter(String mo) {
        return switch (mo) {
            case Linux.MO_MB -> newRWRWFence();
            case Linux.MO_ACQUIRE -> newRRWFence();
            default -> null;
        };
    }

    private Load newCoreLoadReserved(Register value, Expression address, String mo) {
        Load load = newRMWLoadExclusiveWithMo(value, address, mo);
        load.addTags(LRSC);
        return load;
    }

    private Store newCoreStoreConditional(Expression address, Expression value, boolean strong, String mo) {
        Store store = newRMWStoreExclusiveWithMo(address, value, strong, true, mo);
        store.addTags(LRSC);
        return store;
    }

    private Event newRRFence() {
        return newFence("Fence.r.r");
    }

    private Event newRRWFence() {
        return newFence("Fence.r.rw");
    }

    private Event newRWWFence() {
        return newFence("Fence.rw.w");
    }

    private Event newRWRWFence() {
        return newFence("Fence.rw.rw");
    }

    private Event newWWFence() {
        return newFence("Fence.w.w");
    }

    private Event newTsoFence() {
        return newFence("Fence.tso");
    }

    // =========================================== Memory-order mappings ===========================================

    private static String extractStoreMoFromCMo(String cMo) {
        return switch (cMo) {
            case C.MO_RELEASE           -> MO_REL;
            case C.MO_ACQUIRE_RELEASE   -> MO_REL;
            case C.MO_SC                -> MO_REL;
            default -> "";
        };
    }

    private static String extractLoadMoFromCMo(String cMo) {
        return switch (cMo) {
            case C.MO_ACQUIRE           -> MO_ACQ;
            case C.MO_ACQUIRE_RELEASE   -> MO_ACQ;
            case C.MO_SC                -> MO_ACQ;
            default -> "";
        };
    }
}
