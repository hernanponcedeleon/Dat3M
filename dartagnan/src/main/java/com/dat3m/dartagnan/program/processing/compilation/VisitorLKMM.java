package com.dat3m.dartagnan.program.processing.compilation;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.ExpressionFactory;
import com.dat3m.dartagnan.expression.type.IntegerType;
import com.dat3m.dartagnan.frontend.c.linux.Linux;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.EventFactory;
import com.dat3m.dartagnan.program.event.Tag;
import com.dat3m.dartagnan.program.event.core.CondJump;
import com.dat3m.dartagnan.program.event.core.Label;
import com.dat3m.dartagnan.program.event.core.Load;
import com.dat3m.dartagnan.program.event.core.RMWStore;
import com.dat3m.dartagnan.program.event.core.Store;
import com.dat3m.dartagnan.frontend.c.linux.event.*;

import java.util.List;

import static com.dat3m.dartagnan.program.Program.SourceLanguage.LITMUS;
import static com.dat3m.dartagnan.program.event.EventFactory.*;

public class VisitorLKMM extends Compiler.Visitor implements LinuxEventVisitor<List<Event>> {

    @Override
    public List<Event> visitLinuxAddUnless(LinuxAddUnless e) {
        Register resultRegister = e.getResultRegister();
        Expression operand = e.getOperand();
        Register dummy = funcToBeCompiled.newRegister(operand.getType());
        Expression cmp = e.getCmp();
        Expression address = e.getAddress();
        Expression unexpected = expressions.makeNEQ(dummy, cmp);
        Register havocRegister = funcToBeCompiled.getOrNewRegister("__guess", types.getBooleanType());

        Label success = newLabel("RMW_success");
        Label end = newLabel("RMW_end");
        Load rmwLoad;
        return eventSequence(
                EventFactory.newNonDetChoice(havocRegister),
                newJump(havocRegister, success),
                newCoreLoad(dummy, address, Linux.MO_ONCE),
                newAssume(expressions.makeEQ(dummy, cmp)),
                newGoto(end),
                success, // RMW success branch
                rmwLoad = newRMWLoadWithMo(dummy, address, Linux.MO_MB),
                newAssume(unexpected),
                newRMWStoreWithMo(rmwLoad, address, expressions.makeAdd(dummy, operand), Linux.MO_MB),
                end,
                newLocal(resultRegister, expressions.makeCast(unexpected, resultRegister.getType()))
        );
    }

    @Override
    public List<Event> visitLinuxCmpXchg(LinuxCmpXchg e) {
        Register resultRegister = e.getResultRegister();
        Expression cmp = e.getExpectedValue();
        Expression address = e.getAddress();
        String mo = e.getMo();
        Register havocRegister = funcToBeCompiled.getOrNewRegister("__guess", types.getBooleanType());

        Label success = newLabel("CAS_success");
        Label end = newLabel("CAS_end");
        Register dummy = funcToBeCompiled.newRegister(resultRegister.getType());
        Load loadFail = newCoreLoad(dummy, address, Linux.MO_ONCE);
        loadFail.addTags(Tag.RMW);
        Load loadSuccess;
        return eventSequence(
                EventFactory.newNonDetChoice(havocRegister),
                newJump(havocRegister, success),
                // Cas failure branch
                loadFail,
                newAssume(expressions.makeNEQ(dummy, cmp)),
                newGoto(end),
                success,
                // CAS success branch
                loadSuccess = newRMWLoadWithMo(dummy, address, mo),
                newAssume(expressions.makeEQ(dummy, cmp)),
                newRMWStoreWithMo(loadSuccess, address, e.getStoreValue(), mo),
                end,
                newLocal(resultRegister, dummy)
        );
    }

    @Override
    public List<Event> visitLinuxFetchOp(LinuxFetchOp e) {
        Register resultRegister = e.getResultRegister();
        String mo = e.getMo();
        Expression address = e.getAddress();

        Register dummy = funcToBeCompiled.newRegister(resultRegister.getType());
        Load load = newRMWLoadWithMo(dummy, address, mo);
        Expression storeValue = expressions.makeIntBinary(dummy, e.getOperator(), e.getOperand());

        return eventSequence(
                load,
                newRMWStoreWithMo(load, address, storeValue, mo),
                newLocal(resultRegister, dummy)
        );
    }

    @Override
    public List<Event> visitLinuxOpNoReturn(LinuxOpNoReturn e) {
        Expression address = e.getAddress();

        Register dummy = funcToBeCompiled.newRegister(e.getAccessType());
        Expression storeValue = expressions.makeIntBinary(dummy, e.getOperator(), e.getOperand());
        Load load = newRMWLoadWithMo(dummy, address, Linux.MO_ONCE);
        load.addTags(Linux.NORETURN);

        return eventSequence(
                load,
                newRMWStoreWithMo(load, address, storeValue, Linux.MO_ONCE)
        );
    }

    @Override
    public List<Event> visitLinuxOpAndTest(LinuxOpAndTest e) {
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        Expression operand = e.getOperand();
        Register dummy = funcToBeCompiled.newRegister(operand.getType());
        Load load = newRMWLoadWithMo(dummy, address, Linux.MO_MB);
        Expression testResult = expressions.makeNot(expressions.makeBooleanCast(dummy));

        return eventSequence(
                load,
                newLocal(dummy, expressions.makeIntBinary(dummy, e.getOperator(), operand)),
                newRMWStoreWithMo(load, address, dummy, Linux.MO_MB),
                newLocal(resultRegister, expressions.makeCast(testResult, resultRegister.getType()))
        );
    }

    @Override
    public List<Event> visitLinuxOpReturn(LinuxOpReturn e) {
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        String mo = e.getMo();

        Register dummy = funcToBeCompiled.newRegister(resultRegister.getType());
        Load load = newRMWLoadWithMo(dummy, address, mo);

        return eventSequence(
                load,
                newLocal(dummy, expressions.makeIntBinary(dummy, e.getOperator(), e.getOperand())),
                newRMWStoreWithMo(load, address, dummy, mo),
                newLocal(resultRegister, dummy)
        );
    }

    @Override
    public List<Event> visitLinuxFence(LinuxFence e) {
        return eventSequence(
                newFence(e.getMo())
        );
    }

    @Override
    public List<Event> visitLinuxLoad(LinuxLoad e) {
        return eventSequence(
                newCoreLoad(e.getResultRegister(), e.getAddress(), e.getMo())
        );
    }

    @Override
    public List<Event> visitLinuxStore(LinuxStore e) {
        return eventSequence(
                newCoreStore(e.getAddress(), e.getMemValue(), e.getMo())
        );
    }

    @Override
    public List<Event> visitLinuxXchg(LinuxXchg e) {
        Register resultRegister = e.getResultRegister();
        String mo = e.getMo();
        Expression address = e.getAddress();

        Register dummy = funcToBeCompiled.newRegister(resultRegister.getType());
        Load load = newRMWLoadWithMo(dummy, address, mo);

        return eventSequence(
                load,
                newRMWStoreWithMo(load, address, e.getValue(), mo),
                newLocal(resultRegister, dummy)
        );
    }

    @Override
    public List<Event> visitLinuxLock(LinuxLock e) {
        boolean litmusFormat = funcToBeCompiled.getProgram().getFormat().equals(LITMUS);
        IntegerType type = (IntegerType) e.getAccessType(); // TODO: Boolean should be sufficient
        Register dummy = funcToBeCompiled.newRegister(type);
        Expression zeroDummy = expressions.makeNot(expressions.makeBooleanCast(dummy));

        Load lockRead = newLockRead(dummy, e.getLock());
        Label spinLoopHead = litmusFormat ? null : newLabel("__spinloop_head");
        Label spinLoopEnd = litmusFormat ? null : newLabel("__spinloop_end");
        CondJump gotoHead = litmusFormat ? null : newGoto(spinLoopHead);
        // In litmus tests, spin locks are guaranteed to succeed, i.e. its read part gets value 0
        Event checkLockValue = litmusFormat ? newAssume(zeroDummy) : newJump(zeroDummy, spinLoopEnd);

        return eventSequence(
                spinLoopHead,
                lockRead,
                checkLockValue,
                gotoHead,
                spinLoopEnd,
                newLockWrite(lockRead, e.getLock())
        );
    }

    @Override
    public List<Event> visitLinuxUnlock(LinuxUnlock e) {
        Store lockRelease = newStoreWithMo(e.getAddress(), e.getMemValue(), e.getMo());
        lockRelease.addTags(Linux.UNLOCK);
        return eventSequence(
                lockRelease
        );
    }

    // ============================== Helper methods to lower LKMM events to core events ===========================
    /*
        The following helper methods are used to generate core-level events with additional metadata attached,
        for example, with custom printing capabilities.
     */

    private static Load newCoreLoad(Register reg, Expression addr, String mo) {
        return EventFactory.newLoadWithMo(reg, addr, mo);
    }

    private static Store newCoreStore(Expression addr, Expression value, String mo) {
        return EventFactory.newStoreWithMo(addr, value, mo);
    }

    private static Load newLockRead(Register dummy, Expression lockAddr) {
        Load lockRead = newRMWLoadWithMo(dummy, lockAddr, Linux.MO_ACQUIRE);
        lockRead.addTags(Linux.LOCK_READ);
        return lockRead;
    }

    private static RMWStore newLockWrite(Load lockRead, Expression lockAddr) {
        Expression one = ExpressionFactory.getInstance().makeOne((IntegerType) lockRead.getAccessType());
        RMWStore lockWrite = newRMWStoreWithMo(lockRead, lockAddr, one, Linux.MO_ONCE);
        lockWrite.addTags(Linux.LOCK_WRITE);
        return lockWrite;
    }

}