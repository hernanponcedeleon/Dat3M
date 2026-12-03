package com.dat3m.dartagnan.program.event.lang.clitmus;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.EventVisitor;
import com.dat3m.dartagnan.program.event.common.RMWOpResultBase;
import com.google.common.base.Preconditions;

public class CFetchOp extends RMWOpResultBase {

    public CFetchOp(Register register, Expression address, IntBinaryOp operator, Expression operand, String mo) {
        Preconditions.checkArgument(!mo.isEmpty(), "Atomic events cannot have empty memory order");
        super(register, address, operator, operand, mo);
    }

    private CFetchOp(CFetchOp other) {
        super(other);
    }

    @Override
    public String defaultString() {
        return String.format("%s = atomic_fetch_%s(%s, %s, %s)",
                resultRegister, operator.getName(), address, operand, mo);
    }

    @Override
    public CFetchOp getCopy() {
        return new CFetchOp(this);
    }

    @Override
    public <T> T accept(EventVisitor<T> visitor) {
        return visitor instanceof CEventVisitor<T> v ? v.visitCFetchOp(this) : visitor.visitLanguageEvent(this);
    }
}