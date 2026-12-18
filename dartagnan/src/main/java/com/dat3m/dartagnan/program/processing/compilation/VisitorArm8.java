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
import com.google.common.base.Preconditions;

import java.util.List;

import static com.dat3m.dartagnan.program.event.EventFactory.*;
import static com.dat3m.dartagnan.frontend.arch.aarch64.ARM8.MO_ACQ;
import static com.dat3m.dartagnan.frontend.arch.aarch64.ARM8.MO_REL;
import static com.dat3m.dartagnan.frontend.arch.aarch64.ARM8.NO_RET;
import static com.google.common.base.Verify.verify;

class VisitorArm8 extends Compiler.Visitor implements ArchEventVisitor<List<Event>>, LLVMCompilationVisitor, CEventVisitor<List<Event>>, LinuxEventVisitor<List<Event>> {

    // If the source WMM does not allow OOTA behaviors (e.g. RC11)
    // we need to strength the compilation following the paper
    // "Outlawing Ghosts: Avoiding Out-of-Thin-Air Results"
    private final boolean useRC11Scheme;

    protected VisitorArm8(boolean useRC11Scheme) {
        this.useRC11Scheme = useRC11Scheme;
    }

    @Override
    public List<Event> visitStoreExclusive(StoreExclusive e) {
        Store store = newCoreStoreExclusive(e.getAddress(), e.getMemValue(), false, e.getMo());

        return eventSequence(
                store,
                newExecutionStatus(e.getResultRegister(), store)
        );
    }

    @Override
    public List<Event> visitXchg(Xchg xchg) {
        final Register resultRegister = xchg.getResultRegister();
        final Expression address = xchg.getAddress();
        final String loadMo = xchg.hasTag(MO_ACQ) ? MO_ACQ : "";
        final String storeMo = xchg.hasTag(MO_REL) ? MO_REL : "";

        final Register dummy = funcToBeCompiled.newRegister(resultRegister.getType());

        return eventSequence(
                propagateNoRet(xchg, newCoreLoadExclusive(dummy, address, loadMo)),
                newCoreStoreExclusive(address, xchg.getValue(), true, storeMo),
                newLocal(resultRegister, dummy)
        );
    }

    @Override
    public List<Event> visitCas(CAS cas) {
        final Register resultRegister = cas.getResultRegister();
        final Expression address = cas.getAddress();

        final String loadMo = cas.hasTag(MO_ACQ) ? MO_ACQ : "";
        final String storeMo = cas.hasTag(MO_REL) ? MO_REL : "";

        final Register dummy = funcToBeCompiled.newRegister(resultRegister.getType());
        final Load load = propagateNoRet(cas, newRMWLoadWithMo(dummy, address, loadMo));
        final Store store = newRMWStoreWithMo(load, address, cas.getStoreValue(), storeMo);
        final Expression cmp = expressions.makeEQ(dummy, cas.getExpectedValue());
        final Label casEnd = newLabel("CAS_end");

        return eventSequence(
                load,
                newJumpUnless(cmp, casEnd),
                store,
                casEnd,
                newLocal(resultRegister, dummy)
        );
    }

    @Override
    public List<Event> visitRMWOp(RMWOp rmwOp) {
        Preconditions.checkArgument(!rmwOp.hasTag(MO_ACQ), "Unexpected MO_ACQ tag for RMWOp");

        final Expression address = rmwOp.getAddress();
        final String storeMo = rmwOp.hasTag(MO_REL) ? MO_REL : "";

        final Register dummy = funcToBeCompiled.newRegister(rmwOp.getAccessType());
        final Load load = newRMWLoad(dummy, address);
        load.addTags(NO_RET);
        final Expression value = expressions.makeBinary(dummy, rmwOp.getOperator(), rmwOp.getOperand());

        return eventSequence(
                load,
                newRMWStoreWithMo(load, address, value, storeMo)
        );
    }

    @Override
    public List<Event> visitRMWFetchOp(RMWFetchOp rmwOp) {
        final Register resultRegister = rmwOp.getResultRegister();
        final Expression address = rmwOp.getAddress();
        final String loadMo = rmwOp.hasTag(MO_ACQ) ? MO_ACQ : "";
        final String storeMo = rmwOp.hasTag(MO_REL) ? MO_REL : "";

        final Register dummy = funcToBeCompiled.newRegister(resultRegister.getType());
        final Load load = propagateNoRet(rmwOp, newRMWLoadWithMo(dummy, address, loadMo));
        final Expression value = expressions.makeBinary(dummy, rmwOp.getOperator(), rmwOp.getOperand());

        return eventSequence(
                propagateNoRet(rmwOp, load),
                newRMWStoreWithMo(load, address, value, storeMo),
                newLocal(resultRegister, dummy)
        );
    }

    private <T extends Load> T propagateNoRet(Event orig, T newEv) {
        if (orig.hasTag(NO_RET)) {
            newEv.addTags(NO_RET);
        }
        return newEv;
    }

    // =============================================================================================
    // =========================================== LLVM ============================================
    // =============================================================================================

    @Override
    public List<Event> visitLlvmLoad(LlvmLoad e) {
        Load load = newLoadWithMo(e.getResultRegister(), e.getAddress(), extractLoadMoFromCMo(e.getMo()));

        return eventSequence(
                load
        );
    }

    @Override
    public List<Event> visitLlvmStore(LlvmStore e) {
        // The RC11 scheme compiles all atomic stores as release stores (non-atomic ones stay plain).
        final boolean isAtomic = !e.getMo().equals(C.NONATOMIC);
        final String mo = useRC11Scheme && isAtomic ? MO_REL : extractStoreMoFromCMo(e.getMo());
        Store store = newStoreWithMo(e.getAddress(), e.getMemValue(), mo);

        return eventSequence(
                store
        );
    }

    @Override
    public List<Event> visitLlvmXchg(LlvmXchg e) {
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Load load = newCoreLoadExclusive(resultRegister, address, extractLoadMoFromCMo(mo));
        Store store = newCoreStoreExclusive(address, e.getValue(), true, extractStoreMoFromCMo(mo));

        return eventSequence(
                load,
                newFakeCtrlDep(resultRegister),
                store
        );
    }

    @Override
    public List<Event> visitLlvmRMW(LlvmRMW e) {
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Register dummyReg = funcToBeCompiled.newRegister(resultRegister.getType());
        Local localOp = newLocal(dummyReg, expressions.makeIntBinary(resultRegister, e.getOperator(), e.getOperand()));

        Load load = newCoreLoadExclusive(resultRegister, address, extractLoadMoFromCMo(mo));
        Store store = newCoreStoreExclusive(address, dummyReg, true, extractStoreMoFromCMo(mo));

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

        final Local casCmpResult = newLocal(success, expressions.makeEQ(oldValue, expected));
        final Label casEnd = newLabel("CAS_end");
        final CondJump branchOnCasCmpResult = newJumpUnless(success, casEnd);

        final Load load = newCoreLoadExclusive(oldValue, address, extractLoadMoFromCMo(mo));
        final Store store = newCoreStoreExclusive(address, newValue, strong, extractStoreMoFromCMo(mo));

        return eventSequence(
                load,
                casCmpResult,
                branchOnCasCmpResult,
                store,
                strong ? null : newAssignExecutionStatus(success, store),
                casEnd
        );
    }

    @Override
    public List<Event> visitLlvmFence(LlvmFence e) {
        Event fence = switch (e.getMo()) {
            case C.MO_RELEASE, C.MO_ACQUIRE_RELEASE, C.MO_SC -> newDmbIsh();
            case C.MO_ACQUIRE -> newDsbIshLd();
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
        Expression address = e.getAddress();
        Expression value = e.getStoreValue();
        String mo = e.getMo();
        Expression expectedAddr = e.getAddressOfExpected();
        Type type = resultRegister.getType();
        Register booleanResultRegister = type instanceof BooleanType ? resultRegister :
                funcToBeCompiled.newRegister(types.getBooleanType());
        Local castResult = type instanceof BooleanType ? null :
                newLocal(resultRegister, expressions.makeCast(booleanResultRegister, type));
        Register regExpected = funcToBeCompiled.newRegister(type);
        Register regValue = funcToBeCompiled.newRegister(type);
        Load loadExpected = newLoad(regExpected, expectedAddr);
        Store storeExpected = newStore(expectedAddr, regValue);
        Label casFail = newLabel("CAS_fail");
        Label casEnd = newLabel("CAS_end");
        Local casCmpResult = newLocal(booleanResultRegister, expressions.makeEQ(regValue, regExpected));
        CondJump branchOnCasCmpResult = newJumpUnless(booleanResultRegister, casFail);
        CondJump gotoCasEnd = newGoto(casEnd);
        Load loadValue = newCoreLoadExclusive(regValue, address, extractLoadMoFromCMo(mo));
        Store storeValue = newCoreStoreExclusive(address, value, e.isStrong(), extractStoreMoFromCMo(mo));
        return eventSequence(
                loadExpected,
                loadValue,
                casCmpResult,
                branchOnCasCmpResult,
                storeValue,
                e.isStrong() ? null : newAssignExecutionStatus(booleanResultRegister, storeValue),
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
        Expression address = e.getAddress();
        String mo = e.getMo();

        Register dummyReg = funcToBeCompiled.newRegister(resultRegister.getType());

        Load load = newCoreLoadExclusive(resultRegister, address, extractLoadMoFromCMo(mo));
        Local localOp = newLocal(dummyReg, expressions.makeIntBinary(resultRegister, e.getOperator(), e.getOperand()));
        Store store = newCoreStoreExclusive(address, dummyReg, true, extractStoreMoFromCMo(mo));

        return eventSequence(
                load,
                newFakeCtrlDep(resultRegister),
                localOp,
                store
        );
    }

    @Override
    public List<Event> visitCLoad(CLoad e) {
        return eventSequence(
                newLoadWithMo(e.getResultRegister(), e.getAddress(), extractLoadMoFromCMo(e.getMo()))
        );
    }

    // No-return RMWs compile to ST<op>[L], whose read is tagged NoRet like for visitRMWOp.
    // Their orders (relaxed, release, seq_cst) only affect the store part.
    @Override
    public List<Event> visitCStoreOp(CStoreOp e) {
        final String mo = e.getMo();
        final Expression address = e.getAddress();
        final Register dummy = funcToBeCompiled.newRegister(e.getAccessType());
        final Load load = newRMWLoad(dummy, address);
        load.addTags(NO_RET);
        final Expression value = expressions.makeIntBinary(dummy, e.getOperator(), e.getOperand());

        return eventSequence(
                load,
                newRMWStoreWithMo(load, address, value, extractStoreMoFromCMo(mo))
        );
    }

    @Override
    public List<Event> visitCStore(CStore e) {
        return eventSequence(
                newStoreWithMo(e.getAddress(), e.getMemValue(), useRC11Scheme ? MO_REL : extractStoreMoFromCMo(e.getMo()))
        );
    }

    @Override
    public List<Event> visitCFence(CFence e) {
        Event fence = switch (e.getMo()) {
            case C.MO_RELEASE, C.MO_ACQUIRE_RELEASE, C.MO_SC -> newDmbIsh();
            case C.MO_ACQUIRE -> newDsbIshLd();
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

        Load load = newCoreLoadExclusive(resultRegister, address, extractLoadMoFromCMo(mo));
        Store store = newCoreStoreExclusive(address, e.getValue(), true, extractStoreMoFromCMo(mo));

        return eventSequence(
                load,
                newFakeCtrlDep(resultRegister),
                store
        );
    }

    // =============================================================================================
    // =========================================== LKMM ============================================
    // =============================================================================================

    // Following
    //		https://elixir.bootlin.com/linux/v5.18/source/arch/arm64/include/asm/barrier.h#L151
    @Override
    public List<Event> visitLinuxLoad(LinuxLoad e) {
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Load load = newLoadWithMo(resultRegister, address, extractLoadMoFromLKMo(mo));

        return eventSequence(
                load
        );
    }

    // Following
    //		https://elixir.bootlin.com/linux/v5.18/source/arch/arm64/include/asm/barrier.h#L116
    @Override
    public List<Event> visitLinuxStore(LinuxStore e) {
        Expression value = e.getMemValue();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Store store = newStoreWithMo(address, value, mo.equals(Linux.MO_RELEASE) ? MO_REL : "");
        Event optionalMemoryBarrier = mo.equals(Linux.MO_MB) ? newDsbIsh() : null;

        return eventSequence(
                store,
                optionalMemoryBarrier
        );
    }

    // Following
    //		https://elixir.bootlin.com/linux/v5.18/source/arch/powerpc/include/asm/barrier.h
    @Override
    public List<Event> visitLinuxFence(LinuxFence e) {
        Event optionalMemoryBarrier = switch (e.getMo()) {
            // mb()
            case Linux.MO_MB -> newDsbIsh();
            // rmb()
            case Linux.MO_RMB -> newDsbIshLd();
            // wmb()
            case Linux.MO_WMB -> newDsbIshSt();
            // __smp_mb()
            // 		https://elixir.bootlin.com/linux/v5.18/source/include/asm-generic/barrier.h
            case Linux.BEFORE_ATOMIC,
                 Linux.AFTER_ATOMIC -> newDmbIsh();
            // #define smp_mb__after_spinlock()	smp_mb()
            //              https://elixir.bootlin.com/linux/v6.1/source/arch/arm64/include/asm/spinlock.h#L12
            case Linux.AFTER_SPINLOCK -> newDsbIsh();
            // #define smp_mb__after_unlock_lock()	smp_mb()  /* Full ordering for lock. */
            //              https://elixir.bootlin.com/linux/v6.1/source/include/linux/rcupdate.h#L1008
            // It seem to be only used for RCU related stuff in the kernel so it makes sense
            // it is defined in that header file
            case Linux.AFTER_UNLOCK_LOCK -> newDsbIsh();
            // https://elixir.bootlin.com/linux/v6.1/source/include/linux/compiler.h#L86
            case Linux.BARRIER -> null;
            default -> throw new UnsupportedOperationException("Compilation of fence " + e.getMo() + " is not supported");
        };

        return eventSequence(
                optionalMemoryBarrier
        );
    }

    // =============================================================================================
    // 										GENERAL COMMENTS
    // =============================================================================================
    // We currently only support LL/SC (exclusive load/store) compilation.
    // However the kernel also supports using hardware atomic operations
    // 		https://elixir.bootlin.com/linux/v5.18/source/arch/arm64/include/asm/lse.h
    // =============================================================================================

    // Following
    // 		https://elixir.bootlin.com/linux/v5.18/source/arch/arm64/include/asm/atomic_ll_sc.h#L259
    @Override
    public List<Event> visitLinuxCmpXchg(LinuxCmpXchg e) {
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Register dummy = funcToBeCompiled.newRegister(e.getResultRegister().getType());
        Label casEnd = newLabel("CAS_end");
        // The real scheme uses XOR instead of comparison, but both are semantically
        // equivalent and XOR harms performance substantially.
        CondJump branchOnCasCmpResult = newJump(expressions.makeNEQ(dummy, e.getExpectedValue()), casEnd);

        Load load = newCoreLoadExclusive(dummy, address, extractLoadMoFromLKMo(mo));
        Store store = newCoreStoreExclusive(address, e.getStoreValue(), true, extractStoreMoFromLKMo(mo));
        Event optionalMemoryBarrierAfter = mo.equals(Linux.MO_MB) ? newDmbIsh() : null;

        return eventSequence(
                load,
                branchOnCasCmpResult,
                store,
                newFakeCtrlDep(dummy),
                optionalMemoryBarrierAfter,
                casEnd,
                newLocal(resultRegister, dummy)
        );
    }

    // Following
    // 		https://elixir.bootlin.com/linux/v5.18/source/arch/arm64/include/asm/cmpxchg.h#L21
    @Override
    public List<Event> visitLinuxXchg(LinuxXchg e) {
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Register dummy = funcToBeCompiled.newRegister(resultRegister.getType());
        Load load = newCoreLoadExclusive(dummy, address, extractLoadMoFromLKMo(mo));
        Store store = newCoreStoreExclusive(address, e.getValue(), true, extractStoreMoFromLKMo(mo));
        Event optionalMemoryBarrierAfter = mo.equals(Linux.MO_MB) ? newDmbIsh() : null;

        return eventSequence(
                load,
                store,
                newLocal(resultRegister, dummy),
                newFakeCtrlDep(dummy),
                optionalMemoryBarrierAfter
        );
    }

    // Following
    // 		https://elixir.bootlin.com/linux/v5.18/source/arch/arm64/include/asm/atomic_ll_sc.h#L38
    @Override
    public List<Event> visitLinuxOpNoReturn(LinuxOpNoReturn e) {
        Expression address = e.getAddress();

        Register dummy = funcToBeCompiled.newRegister(e.getAccessType());
        Expression storeValue = expressions.makeIntBinary(dummy, e.getOperator(), e.getOperand());
        Load load = newCoreLoadExclusive(dummy, address, "");
        Store store = newCoreStoreExclusive(address, storeValue, true, "");

        return eventSequence(
                load,
                store,
                newFakeCtrlDep(dummy)
        );
    }

    // Following
    // 		https://elixir.bootlin.com/linux/v5.18/source/arch/arm64/include/asm/atomic_ll_sc.h#L56
    @Override
    public List<Event> visitLinuxOpReturn(LinuxOpReturn e) {
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Register dummy = funcToBeCompiled.newRegister(resultRegister.getType());
        Load load = newCoreLoadExclusive(dummy, address, extractLoadMoFromLKMo(mo));
        Store store = newCoreStoreExclusive(address, dummy, true, extractStoreMoFromLKMo(mo));
        Event optionalMemoryBarrierAfter = mo.equals(Linux.MO_MB) ? newDmbIsh() : null;

        return eventSequence(
                load,
                newLocal(dummy, expressions.makeIntBinary(dummy, e.getOperator(), e.getOperand())),
                store,
                newLocal(resultRegister, dummy),
                newFakeCtrlDep(dummy),
                optionalMemoryBarrierAfter
        );
    }

    // Following
    // 		https://elixir.bootlin.com/linux/v5.18/source/arch/arm64/include/asm/atomic_ll_sc.h#L78
    @Override
    public List<Event> visitLinuxFetchOp(LinuxFetchOp e) {
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Register dummy = funcToBeCompiled.newRegister(resultRegister.getType());
        Expression value = expressions.makeIntBinary(dummy, e.getOperator(), e.getOperand());
        Load load = newCoreLoadExclusive(dummy, address, extractLoadMoFromLKMo(mo));
        Store store = newCoreStoreExclusive(address, value, true, extractStoreMoFromLKMo(mo));
        Event optionalMemoryBarrierAfter = mo.equals(Linux.MO_MB) ? newDmbIsh() : null;

        return eventSequence(
                load,
                store,
                newLocal(resultRegister, dummy),
                newFakeCtrlDep(dummy),
                optionalMemoryBarrierAfter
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
        Expression address = e.getAddress();
        String mo = e.getMo();
        Type type = resultRegister.getType();

        Register regValue = funcToBeCompiled.newRegister(type);
        Expression value = expressions.makeAdd(regValue, e.getOperand());
        Load load = newCoreLoadExclusive(regValue, address, extractLoadMoFromLKMo(mo));
        Store store = newCoreStoreExclusive(address, value, true, extractStoreMoFromLKMo(mo));

        Register dummy = funcToBeCompiled.newRegister(type);
        Expression unless = e.getCmp();
        Label cauEnd = newLabel("CAddU_end");
        CondJump branchOnCauCmpResult = newJumpUnless(expressions.makeBooleanCast(dummy), cauEnd);
        Event optionalMemoryBarrierAfter = mo.equals(Linux.MO_MB) ? newDmbIsh() : null;

        return eventSequence(
                load,
                newLocal(dummy, expressions.makeCast(expressions.makeNEQ(regValue, unless), dummy.getType())),
                branchOnCauCmpResult,
                store,
                newFakeCtrlDep(regValue),
                optionalMemoryBarrierAfter,
                cauEnd,
                newLocal(resultRegister, dummy)
        );
    }

    // The implementation is arch_${atomic}_op_return(i, v) == 0;
    // 		https://elixir.bootlin.com/linux/v5.18/source/scripts/atomic/fallbacks/sub_and_test
    // 		https://elixir.bootlin.com/linux/v5.18/source/scripts/atomic/fallbacks/inc_and_test
    // 		https://elixir.bootlin.com/linux/v5.18/source/scripts/atomic/fallbacks/dec_and_test
    @Override
    public List<Event> visitLinuxOpAndTest(LinuxOpAndTest e) {
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        String mo = e.getMo();
        Register dummy = funcToBeCompiled.newRegister(e.getAccessType());
        Expression testResult = expressions.makeNot(expressions.makeBooleanCast(dummy));

        Load load = newCoreLoadExclusive(dummy, address, extractLoadMoFromLKMo(mo));
        Local localOp = newLocal(dummy, expressions.makeIntBinary(dummy, e.getOperator(), e.getOperand()));
        Store store = newCoreStoreExclusive(address, dummy, true, extractStoreMoFromLKMo(mo));
        Local testOp = newLocal(resultRegister, expressions.makeCast(testResult, resultRegister.getType()));
        Event optionalMemoryBarrierAfter = mo.equals(Linux.MO_MB) ? newDmbIsh() : null;

        return eventSequence(
                load,
                localOp,
                store,
                newFakeCtrlDep(dummy),
                optionalMemoryBarrierAfter,
                testOp
        );
    }

    @Override
    public List<Event> visitLinuxLock(LinuxLock e) {
        IntegerType type = (IntegerType) e.getAccessType();
        Expression zero = expressions.makeZero(type);
        Expression one = expressions.makeOne(type);
        Register dummy = funcToBeCompiled.newRegister(type);
        // Spinlock events are guaranteed to succeed, i.e. we can use assumes
        // With this we miss a ctrl dependency, but this does not matter
        // because the load is an acquire one.
        return eventSequence(
                newCoreLoadExclusive(dummy, e.getLock(), MO_ACQ),
                newAssume(expressions.makeEQ(dummy, zero)),
                newCoreStoreExclusive(e.getLock(), one, true, "")
        );
    }

    @Override
    public List<Event> visitLinuxUnlock(LinuxUnlock e) {
        Expression zero = expressions.makeZero((IntegerType)e.getAccessType());
        return eventSequence(
                newStoreWithMo(e.getAddress(), zero, MO_REL)
        );
    }

    private List<Event> newAssignExecutionStatus(Register register, Event store) {
        final Register status = funcToBeCompiled.newUniqueRegister("status", types.getBooleanType());
        return List.of(
                newExecutionStatus(status, store),
                newLocal(register, expressions.makeNot(status))
        );
    }

    private Load newCoreLoadExclusive(Register value, Expression address, String mo) {
        return newRMWLoadExclusiveWithMo(value, address, mo);
    }

    private Store newCoreStoreExclusive(Expression address, Expression value, boolean strong, String mo) {
        return newRMWStoreExclusiveWithMo(address, value, strong, false, mo);
    }

    private Event newDmbIsh() {
        return newArmBarrier("DMB", "ISH");
    }

    private Event newDsbIsh() {
        return newArmBarrier("DSB", "ISH");
    }

    private Event newDsbIshLd() {
        return newArmBarrier("DSB", "ISHLD");
    }

    private Event newDsbIshSt() {
        return newArmBarrier("DSB", "ISHST");
    }

    // Core AArch64 barrier, e.g. DMB.ISH: a fence named "<type>.<option>" that also carries the barrier type as tag.
    private static Event newArmBarrier(String type, String option) {
        final GenericVisibleEvent barrier = newFence(type + "." + option);
        barrier.addTags(type);
        return barrier;
    }

    // =========================================== Memory-order mappings ===========================================

    private static String extractStoreMoFromCMo(String cMo) {
        return switch (cMo) {
            case C.MO_RELEASE           -> MO_REL;
            case C.MO_ACQUIRE_RELEASE   -> MO_REL;
            case C.MO_SC                -> MO_REL;
            default                     -> "";
        };
    }

    private static String extractLoadMoFromCMo(String cMo) {
        //TODO: What about MO_CONSUME loads?
        return switch (cMo) {
            case C.MO_ACQUIRE           -> MO_ACQ;
            case C.MO_ACQUIRE_RELEASE   -> MO_ACQ;
            case C.MO_SC                -> MO_ACQ;
            default                     -> "";
        };
    }

    private static String extractStoreMoFromLKMo(String lkMo) {
        return switch (lkMo) {
            case Linux.MO_RELEASE       -> MO_REL;
            case Linux.MO_MB            -> MO_REL;
            default                     -> "";
        };
    }

    private static String extractLoadMoFromLKMo(String lkMo) {
        // We return "" when lkMo.equals(Linux.MO_MB) because the caller of
        // this method will use a dmb.ish barrier for the acquire part, see e.g.,
        //      https://elixir.bootlin.com/linux/v6.1/source/arch/arm64/include/asm/cmpxchg.h#L16
        return switch (lkMo) {
            case Linux.MO_ACQUIRE       -> MO_ACQ;
            default                     -> "";
        };
    }
}
