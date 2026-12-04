package com.dat3m.dartagnan.frontend.arch.ptx.event;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.EventFactory;

// Factory for the events of the PTX language.
public final class PTXEventFactory {
    private PTXEventFactory() {}

    public static Event newLoad(Register value, Expression address, String mo) {
        return EventFactory.newLoadWithMo(value, address, mo);
    }

    public static Event newStore(Expression address, Expression value, String mo) {
        return EventFactory.newStoreWithMo(address, value, mo);
    }

    public static Event newAtomOp(Expression address, Register register, Expression value,
            IntBinaryOp op, String mo, String scope) {
        // PTX (currently) only generates memory orders ACQ_REL and RLX for atom.
        PTXAtomOp atom = new PTXAtomOp(register, address, op, value, mo);
        atom.addTags(scope);
        return atom;
    }

    public static Event newAtomCAS(Expression address, Register register, Expression expected,
            Expression value, String mo, String scope) {
        PTXAtomCAS atom = new PTXAtomCAS(register, address, expected, value, mo);
        atom.addTags(scope);
        return atom;
    }

    public static Event newAtomExch(Expression address, Register register,
            Expression value, String mo, String scope) {
        PTXAtomExch atom = new PTXAtomExch(register, address, value, mo);
        atom.addTags(scope);
        return atom;
    }

    public static Event newRedOp(Expression address, Expression value,
            IntBinaryOp op, String mo, String scope) {
        // PTX (currently) only generates memory orders ACQ_REL and RLX for red.
        PTXRedOp red = new PTXRedOp(address, value, op, mo);
        red.addTags(scope);
        return red;
    }

    public static Event newFence(String name) {
        return EventFactory.newFence(name);
    }
}
