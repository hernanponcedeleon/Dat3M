package com.dat3m.dartagnan.frontend.c.event;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.ExpressionFactory;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.expression.type.IntegerType;
import com.dat3m.dartagnan.program.Register;

// Factory for the events of the C language (C11 atomics and plain accesses).
public final class CEventFactory {

    private static final ExpressionFactory expressions = ExpressionFactory.getInstance();

    private CEventFactory() {
    }

    public static CCmpXchg newCompareExchange(Register register, Expression address, Expression expectedAddr, Expression desiredValue, String mo, boolean isStrong) {
        return new CCmpXchg(register, address, expectedAddr, desiredValue, mo, isStrong);
    }

    public static CCmpXchg newCompareExchange(Register register, Expression address, Expression expectedAddr, Expression desiredValue, String mo) {
        return newCompareExchange(register, address, expectedAddr, desiredValue, mo, false);
    }

    public static CFetchOp newFetchOp(Register register, Expression address, Expression value, IntBinaryOp op, String mo) {
        return new CFetchOp(register, address, op, value, mo);
    }

    public static CFetchOp newFADD(Register register, Expression address, Expression value, String mo) {
        return newFetchOp(register, address, value, IntBinaryOp.ADD, mo);
    }

    public static CStoreOp newRMWOp(Expression address, Expression value, IntBinaryOp op, String mo) {
        return new CStoreOp(address, op, value, mo);
    }

    public static CFetchOp newIncrement(Register register, Expression address, String mo) {
        if (!(register.getType() instanceof IntegerType integerType)) {
            throw new IllegalArgumentException(
                    String.format("Non-integer type %s for increment operation.", register.getType()));
        }
        return newFetchOp(register, address, expressions.makeOne(integerType), IntBinaryOp.ADD, mo);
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
