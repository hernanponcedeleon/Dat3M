package com.dat3m.dartagnan.program.event.lang.catomic;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.EventVisitor;
import com.dat3m.dartagnan.program.event.common.RMWOpResultBase;
import com.google.common.base.Preconditions;

public class AtomicFetchOp extends RMWOpResultBase {

    public AtomicFetchOp(Register register, Expression address, IntBinaryOp operator, Expression operand, String mo) {
        Preconditions.checkArgument(!mo.isEmpty(), "Atomic events cannot have empty memory order");
        super(register, address, operator, operand, mo);
    }

    private AtomicFetchOp(AtomicFetchOp other) {
        super(other);
    }

    @Override
    public String defaultString() {
        return String.format("%s = atomic_fetch_%s(%s, %s, %s)",
                resultRegister, operator.getName(), address, operand, mo);
    }

    @Override
    public AtomicFetchOp getCopy() {
        return new AtomicFetchOp(this);
    }

    @Override
    public <T> T accept(EventVisitor<T> visitor) {
        return visitor instanceof AtomicEventVisitor<T> v ? v.visitAtomicFetchOp(this) : visitor.visitLanguageEvent(this);
    }
}