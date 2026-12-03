package com.dat3m.dartagnan.program.event.lang.clitmus;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.EventVisitor;
import com.dat3m.dartagnan.program.event.common.RMWXchgBase;
import com.google.common.base.Preconditions;

public class CXchg extends RMWXchgBase {

    public CXchg(Register register, Expression address, Expression value, String mo) {
        Preconditions.checkArgument(!mo.isEmpty(), "Atomic events cannot have empty memory order");
        super(register, address, value, mo);
    }

    private CXchg(CXchg other) {
        super(other);
    }

    @Override
    public String defaultString() {
        return String.format("%s = atomic_exchange(%s, %s, %s)", resultRegister, address, storeValue, mo);
    }

    @Override
    public CXchg getCopy() {
        return new CXchg(this);
    }

    @Override
    public <T> T accept(EventVisitor<T> visitor) {
        return visitor instanceof CEventVisitor<T> v ? v.visitCXchg(this) : visitor.visitLanguageEvent(this);
    }
}