package com.dat3m.dartagnan.program.processing.compilation;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.Type;
import com.dat3m.dartagnan.expression.type.BooleanType;
import com.dat3m.dartagnan.frontend.c.event.*;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.Tag;
import com.dat3m.dartagnan.program.event.core.*;
import com.dat3m.dartagnan.program.event.lang.llvm.*;

import java.util.List;

import static com.dat3m.dartagnan.program.event.EventFactory.*;
import static com.google.common.base.Verify.verify;

class VisitorIMM extends Compiler.Visitor implements LLVMCompilationVisitor, CEventVisitor<List<Event>> {

    // Marks the store of an RMW that IMM treats as strong (imm.cat: [W & STRONG];po;[W]).
    // IMM assumes such RMWs are mapped to an LL/SC retry loop (or an AMO plus fence), whose exit depends on the store.
    private static final String STRONG = "STRONG";

    @Override
    public List<Event> visitLoad(Load e) {
        // FIXME: It is weird to compile a core-level load by transforming its tagging.
        final MemoryCoreEvent.MemoryOrder mo = e.getMetadata(MemoryCoreEvent.MemoryOrder.class);
        final boolean isNonAtomic = (mo == null || mo.value().equals(Tag.C11.NONATOMIC));
        return eventSequence(
                newLoadWithMo(e.getResultRegister(), e.getAddress(), isNonAtomic ? Tag.C11.MO_RELAXED : mo.value())
        );
    }

    @Override
    public List<Event> visitStore(Store e) {
        // FIXME: It is weird to compile a core-level load by transforming its tagging.
        final MemoryCoreEvent.MemoryOrder mo = e.getMetadata(MemoryCoreEvent.MemoryOrder.class);
        final boolean isNonAtomic = (mo == null || mo.value().equals(Tag.C11.NONATOMIC));
        return eventSequence(
                newStoreWithMo(e.getAddress(), e.getMemValue(), isNonAtomic ? Tag.C11.MO_RELAXED : mo.value())
        );
    }

    // =============================================================================================
    // =========================================== C11 =============================================
    // =============================================================================================

    @Override
    public List<Event> visitCCmpXchg(CCmpXchg e) {
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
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
        Load loadValue = newRMWLoadWithMo(regValue, address, extractLoadMo(mo));
        Store storeValue = newRMWStoreWithMo(loadValue, address, e.getStoreValue(), extractStoreMo(mo));

        return eventSequence(
                loadExpected,
                loadValue,
                casCmpResult,
                branchOnCasCmpResult,
                storeValue,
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
        Load load = newRMWLoadWithMo(resultRegister, address, extractLoadMo(mo));

        return eventSequence(
                load,
                newLocal(dummyReg, expressions.makeIntBinary(resultRegister, e.getOperator(), e.getOperand())),
                newRMWStoreWithMo(load, address, dummyReg, extractStoreMo(mo))
        );
    }

    @Override
    public List<Event> visitCLoad(CLoad e) {
        String mo = e.getMo();
        return eventSequence(
                newLoadWithMo(e.getResultRegister(), e.getAddress(), extractLoadMo(mo))
        );
    }

    @Override
    public List<Event> visitCStore(CStore e) {
        String mo = e.getMo();
        return eventSequence(
                newStoreWithMo(e.getAddress(), e.getMemValue(), extractStoreMo(mo))
        );
    }

    @Override
    public List<Event> visitCFence(CFence e) {
        return eventSequence(
                newFence(e.getMo())
        );
    }

    @Override
    public List<Event> visitCXchg(CXchg e) {
        Expression address = e.getAddress();
        String mo = e.getMo();

        Load load = newRMWLoadWithMo(e.getResultRegister(), address, mo);

        return eventSequence(
                load,
                newRMWStoreWithMo(load, address, e.getValue(), extractStoreMo(mo))
        );
    }


    // =============================================================================================
    // =========================================== LLVM ============================================
    // =============================================================================================

    @Override
    public List<Event> visitLlvmLoad(LlvmLoad e) {
        return eventSequence(
                newLoadWithMo(e.getResultRegister(), e.getAddress(), extractLoadMo(e.getMo()))
        );
    }

    @Override
    public List<Event> visitLlvmStore(LlvmStore e) {
        return eventSequence(
                newStoreWithMo(e.getAddress(), e.getMemValue(), extractStoreMo(e.getMo()))
        );
    }

    @Override
    public List<Event> visitLlvmXchg(LlvmXchg e) {
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Load load = newRMWLoadExclusiveWithMo(resultRegister, address, extractLoadMo(mo));
        Store store = newRMWStoreExclusiveWithMo(address, e.getValue(), true, false, extractStoreMo(mo));
        store.addTags(STRONG);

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

        Load load = newRMWLoadExclusiveWithMo(resultRegister, address, extractLoadMo(mo));
        Store store = newRMWStoreExclusiveWithMo(address, dummyReg, true, false, extractStoreMo(mo));
        store.addTags(STRONG);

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

        Load load = newRMWLoadExclusiveWithMo(oldValue, address, extractLoadMo(mo));
        Store store = newRMWStoreExclusiveWithMo(address, newValue, strong, false, extractStoreMo(mo));
        if (strong) {
            store.addTags(STRONG);
        }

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
        return eventSequence(
                newFence(e.getMo())
        );
    }

    // =========================================== Memory-order mappings ===========================================

    // Store part of a C11 order: IMM splits RMWs into a load and a store, each with its share of the order.
    private static String extractStoreMo(String cMo) {
        return switch (cMo) {
            case Tag.C11.MO_ACQUIRE_RELEASE -> Tag.C11.MO_RELEASE;
            case Tag.C11.MO_ACQUIRE         -> Tag.C11.MO_RELAXED;
            default                         -> cMo;
        };
    }

    // Load part of a C11 order.
    private static String extractLoadMo(String cMo) {
        return switch (cMo) {
            case Tag.C11.MO_ACQUIRE_RELEASE -> Tag.C11.MO_ACQUIRE;
            case Tag.C11.MO_RELEASE         -> Tag.C11.MO_RELAXED;
            default                         -> cMo;
        };
    }
}
