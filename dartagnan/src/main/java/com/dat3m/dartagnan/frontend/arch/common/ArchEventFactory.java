package com.dat3m.dartagnan.frontend.arch.common;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.*;
import com.dat3m.dartagnan.program.event.core.*;

import static com.dat3m.dartagnan.program.event.EventFactory.*;

// Factory for non-core events shared by several hardware languages.
public final class ArchEventFactory {
    private ArchEventFactory() {
    }

    public static StoreExclusive newExclusiveStore(Register register, Expression address, Expression value, String mo) {
        return new StoreExclusive(register, address, value, mo);
    }

    public static Xchg newXchg(Register register, Expression address, Expression storeValue) {
        return new Xchg(register, address, storeValue);
    }

    public static CAS newCAS(Register srcReg, Expression address, Expression cmpVal, Expression storeValue) {
        return new CAS(srcReg, address, cmpVal, storeValue);
    }

    public static RMWFetchOp newRmwFetchOp(Register resultReg, Expression address, IntBinaryOp op, Expression operand) {
        return new RMWFetchOp(resultReg, address, op, operand);
    }

    public static RMWOp newRmwOp(Expression address, IntBinaryOp op, Expression operand) {
        return new RMWOp(address, op, operand);
    }
}
