package com.dat3m.dartagnan.frontend.llvm;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.frontend.c.C;
import com.dat3m.dartagnan.frontend.llvm.event.*;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.EventFactory;

// The LLVM language with C flavor: we reuse the C11 memory orders instead of the LLVM orders.
// TODO: Use proper LLVM memory orders
public final class LLVM {

    private LLVM() {
    }

    // =========================================== Events ===========================================

    // Non-atomic accesses are plain core events tagged NONATOMIC; atomic ones are LLVM events.
    public static Event newLoad(Register register, Expression address, String mo) {
        return mo.equals(C.NONATOMIC) ?
                EventFactory.newLoadWithMo(register, address, C.NONATOMIC) :
                new LlvmLoad(register, address, mo);
    }

    public static Event newStore(Expression address, Expression value, String mo) {
        return mo.equals(C.NONATOMIC) ?
                EventFactory.newStoreWithMo(address, value, C.NONATOMIC) :
                new LlvmStore(address, value, mo);
    }

    public static LlvmXchg newExchange(Register register, Expression address, Expression value, String mo) {
        return new LlvmXchg(register, address, value, mo);
    }

    public static LlvmCmpXchg newCompareExchange(Register oldValueAndSuccess, Expression address,
            Expression expected, Expression newValue, String mo, boolean strong) {
        return new LlvmCmpXchg(oldValueAndSuccess, address, expected, newValue, mo, strong);
    }

    public static LlvmRMW newRMW(Register register, Expression address, Expression value, IntBinaryOp op, String mo) {
        return new LlvmRMW(register, address, op, value, mo);
    }

    public static LlvmFence newFence(String mo) {
        return new LlvmFence(mo);
    }
}
