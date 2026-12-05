package com.dat3m.dartagnan.frontend.c;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.frontend.c.event.*;
import com.dat3m.dartagnan.program.Register;

// The C language (C11 atomics and plain accesses): a factory for its events. Its tags are still in Tag.
public final class C {

    private C() {
    }

    public static CCmpXchg newCompareExchange(Register register, Expression address, Expression expectedAddr, Expression desiredValue, String mo, boolean isStrong) {
        return new CCmpXchg(register, address, expectedAddr, desiredValue, mo, isStrong);
    }

    public static CFetchOp newFetchOp(Register register, Expression address, Expression value, IntBinaryOp op, String mo) {
        return new CFetchOp(register, address, op, value, mo);
    }

    public static CStoreOp newRMWOp(Expression address, Expression value, IntBinaryOp op, String mo) {
        return new CStoreOp(address, op, value, mo);
    }

    public static CLoad newLoad(Register register, Expression address, String mo) {
        return new CLoad(register, address, mo);
    }

    public static CStore newStore(Expression address, Expression value, String mo) {
        return new CStore(address, value, mo);
    }

    public static CFence newFence(String mo) {
        return new CFence(mo);
    }

    public static CXchg newExchange(Register register, Expression address, Expression value, String mo) {
        return new CXchg(register, address, value, mo);
    }
}
