package com.dat3m.dartagnan.program.processing.compilation;

import com.dat3m.dartagnan.configuration.Arch;
import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.Type;
import com.dat3m.dartagnan.expression.type.BooleanType;
import com.dat3m.dartagnan.frontend.c.event.*;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.EventFactory;
import com.dat3m.dartagnan.program.event.MemoryEvent;
import com.dat3m.dartagnan.program.event.Tag;
import com.dat3m.dartagnan.program.event.core.*;
import com.dat3m.dartagnan.program.event.lang.llvm.*;

import java.util.List;

import static com.dat3m.dartagnan.program.event.EventFactory.*;
import static com.dat3m.dartagnan.frontend.c.C.ATOMIC;
import static com.dat3m.dartagnan.frontend.c.C.MO_ACQUIRE;
import static com.dat3m.dartagnan.frontend.c.C.MO_ACQUIRE_RELEASE;
import static com.dat3m.dartagnan.frontend.c.C.MO_RELAXED;
import static com.dat3m.dartagnan.frontend.c.C.MO_RELEASE;
import static com.dat3m.dartagnan.frontend.c.C.MO_SC;
import static com.dat3m.dartagnan.frontend.c.C.NONATOMIC;
import static com.dat3m.dartagnan.frontend.c.C.NORETURN;
import static com.google.common.base.Verify.verify;

public class VisitorC11 extends Compiler.Visitor implements LLVMCompilationVisitor, CEventVisitor<List<Event>> {

    @Override
    public List<Event> visitLoad(Load e) {
        return tagList(eventSequence(e));
    }

    @Override
    public List<Event> visitStore(Store e) {
        return tagList(eventSequence(e));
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
        Load loadValue = newRMWLoadWithMo(regValue, address, loadMO(mo));
        Store storeValue = newRMWStoreWithMo(loadValue, address, e.getStoreValue(), storeMO(mo));

        return tagList(e, eventSequence(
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
        ));
    }

    @Override
    public List<Event> visitCFetchOp(CFetchOp e) {
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Register dummyReg = funcToBeCompiled.newRegister(resultRegister.getType());
        Load load = newRMWLoadWithMo(resultRegister, address, loadMO(mo));
        Local localOp = newLocal(dummyReg, expressions.makeIntBinary(resultRegister, e.getOperator(), e.getOperand()));
        RMWStore store = newRMWStoreWithMo(load, address, dummyReg, storeMO(mo));

        return tagList(e, eventSequence(
                load,
                localOp,
                store
        ));
    }

    @Override
    public List<Event> visitCStoreOp(CStoreOp e) {
        Expression address = e.getAddress();
        String mo = e.getMo();

        Register dummyReg = funcToBeCompiled.newRegister(e.getAccessType());
        Load load = newRMWLoad(dummyReg, address);
        Local localOp = newLocal(dummyReg, expressions.makeIntBinary(dummyReg, e.getOperator(), e.getOperand()));
        RMWStore store = newRMWStoreWithMo(load, address, dummyReg, storeMO(mo));

        load.addTags(ATOMIC, NORETURN); // Note that the load has no mo, but is still atomic!
        store.addTags(NORETURN);

        return tagList(e, eventSequence(
                load,
                localOp,
                store
        ));
    }

    @Override
    public List<Event> visitCLoad(CLoad e) {
        return tagList(e, eventSequence(
                newLoadWithMo(e.getResultRegister(), e.getAddress(), loadMO(e.getMo()))
        ));
    }

    @Override
    public List<Event> visitCStore(CStore e) {
        return tagList(e, eventSequence(
                newStoreWithMo(e.getAddress(), e.getMemValue(), storeMO(e.getMo()))
        ));
    }

    @Override
    public List<Event> visitCFence(CFence e) {
        return tagList(e, eventSequence(
                newFence(e.getMo())
        ));
    }

    @Override
    public List<Event> visitCXchg(CXchg e) {
        Expression address = e.getAddress();
        String mo = e.getMo();

        Load load = newRMWLoadWithMo(e.getResultRegister(), address, loadMO(mo));
        RMWStore store = newRMWStoreWithMo(load, address, e.getValue(), storeMO(mo));

        return tagList(e, eventSequence(
                load,
                store
        ));
    }

    @Override
    public List<Event> visitControlBarrier(ControlBarrier e) {
        Event barrier = EventFactory.newControlBarrier(e.getName(), e.getInstanceId(), e.getExecScope());
        barrier.addTags(MO_ACQUIRE_RELEASE);
        return tagList(e, eventSequence(barrier));
    }

    // =============================================================================================
    // =========================================== LLVM ============================================
    // =============================================================================================

    @Override
    public List<Event> visitLlvmLoad(LlvmLoad e) {
        return tagList(eventSequence(
                newLoadWithMo(e.getResultRegister(), e.getAddress(), loadMO(e.getMo()))
        ));
    }

    @Override
    public List<Event> visitLlvmStore(LlvmStore e) {
        return tagList(eventSequence(
                newStoreWithMo(e.getAddress(), e.getMemValue(), storeMO(e.getMo()))
        ));
    }

    @Override
    public List<Event> visitLlvmXchg(LlvmXchg e) {
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Load load = newRMWLoadWithMo(resultRegister, address, loadMO(mo));
        Store store = newRMWStoreWithMo(load, address, e.getValue(), storeMO(mo));

        return tagList(eventSequence(
                load,
                store
        ));
    }

    @Override
    public List<Event> visitLlvmRMW(LlvmRMW e) {
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Register dummyReg = funcToBeCompiled.newRegister(resultRegister.getType());
        Local localOp = newLocal(dummyReg, expressions.makeIntBinary(resultRegister, e.getOperator(), e.getOperand()));

        Load load = newRMWLoadWithMo(resultRegister, address, loadMO(mo));
        Store store = newRMWStoreWithMo(load, address, dummyReg, storeMO(mo));

        return tagList(eventSequence(
                load,
                localOp,
                store
        ));
    }

    @Override
    public List<Event> newLlvmCmpXchg(Register oldValue, Register success, Expression address, Expression expected,
            Expression newValue, String mo, boolean strong) {
        verify(success.getType() instanceof BooleanType, "Non-boolean success register.");

        Local casCmpResult = newLocal(success, expressions.makeEQ(oldValue, expected));
        Label casEnd = newLabel("CAS_end");
        CondJump branchOnCasCmpResult = newJumpUnless(success, casEnd);

        Load load = newRMWLoadExclusiveWithMo(oldValue, address, loadMO(mo));
        Store store = newRMWStoreExclusiveWithMo(address, newValue, strong, false, storeMO(mo));

        return tagList(eventSequence(
                load,
                casCmpResult,
                branchOnCasCmpResult,
                store,
                strong ? null : newExecutionStatus(success, store),
                strong ? null : newLocal(success, expressions.makeNot(success)),
                casEnd
        ));
    }

    @Override
    public List<Event> visitLlvmFence(LlvmFence e) {
        return tagList(eventSequence(
                newFence(e.getMo())
        ));
    }

    protected List<Event> tagList(List<Event> in) {
        in.forEach(e -> tagEvent(null, e));
        return in;
    }

    protected List<Event> tagList(Event originalEvent, List<Event> in) {
        in.forEach(e -> tagEvent(originalEvent, e));
        return in;
    }

    private void tagEvent(Event originalEvent, Event e) {
        if (originalEvent != null) {
            String scope = Tag.getScopeTag(originalEvent, Arch.OPENCL);
            List<String> spaces = Tag.OpenCL.getSpaceTags(originalEvent);
            if (e instanceof MemoryEvent || e instanceof GenericVisibleEvent) {
                if (!scope.isEmpty()) {
                    e.addTags(scope);
                }
                e.addTags(spaces);
            }
        }
        if (e instanceof MemoryEvent) {
            MemoryCoreEvent.MemoryOrder mo = e.getMetadata(MemoryCoreEvent.MemoryOrder.class);
            boolean canRace = mo == null || mo.value().equals(NONATOMIC);
            e.addTags(canRace ? NONATOMIC : ATOMIC);
        }
    }

    // =========================================== Memory-order mappings ===========================================

    // Load part of a C11 order, e.g. for the load of an RMW.
    protected static String loadMO(String mo) {
        return switch (mo) {
            case MO_ACQUIRE         -> MO_ACQUIRE;
            case MO_ACQUIRE_RELEASE -> MO_ACQUIRE;
            case MO_SC              -> MO_SC;
            default                 -> MO_RELAXED;
        };
    }

    // Store part of a C11 order, e.g. for the store of an RMW.
    protected static String storeMO(String mo) {
        return switch (mo) {
            case MO_RELEASE         -> MO_RELEASE;
            case MO_ACQUIRE_RELEASE -> MO_RELEASE;
            case MO_SC              -> MO_SC;
            default                 -> MO_RELAXED;
        };
    }
}
