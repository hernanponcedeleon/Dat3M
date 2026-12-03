package com.dat3m.dartagnan.program.event.lang.clitmus;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.EventVisitor;
import com.dat3m.dartagnan.program.event.common.LoadBase;
import com.google.common.base.Preconditions;

import static com.dat3m.dartagnan.program.event.Tag.C11.MO_ACQUIRE_RELEASE;
import static com.dat3m.dartagnan.program.event.Tag.C11.MO_RELEASE;

public class CLoad extends LoadBase {


    public CLoad(Register register, Expression address, String mo) {
        Preconditions.checkArgument(!mo.isEmpty(), "Atomic events cannot have empty memory order");
        super(register, address, mo);
        Preconditions.checkArgument(!mo.equals(MO_RELEASE) && !mo.equals(MO_ACQUIRE_RELEASE),
                getClass().getSimpleName() + " cannot have memory order: " + mo);
    }

    private CLoad(CLoad other) {
        super(other);
    }

    @Override
    public String defaultString() {
        return String.format("%s = atomic_load(%s, %s)", resultRegister, address, mo);
    }

    @Override
    public CLoad getCopy() {
        return new CLoad(this);
    }

    @Override
    public <T> T accept(EventVisitor<T> visitor) {
        return visitor instanceof CEventVisitor<T> v ? v.visitCLoad(this) : visitor.visitLanguageEvent(this);
    }
}