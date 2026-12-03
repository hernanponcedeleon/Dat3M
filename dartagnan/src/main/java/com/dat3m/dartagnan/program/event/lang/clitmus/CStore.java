package com.dat3m.dartagnan.program.event.lang.clitmus;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.program.event.EventVisitor;
import com.dat3m.dartagnan.program.event.common.StoreBase;
import com.google.common.base.Preconditions;

import static com.dat3m.dartagnan.program.event.Tag.C11.MO_ACQUIRE;
import static com.dat3m.dartagnan.program.event.Tag.C11.MO_ACQUIRE_RELEASE;

public class CStore extends StoreBase {

    public CStore(Expression address, Expression value, String mo){
        Preconditions.checkArgument(!mo.isEmpty(), "Atomic events cannot have empty memory order");
        super(address, value, mo);
        Preconditions.checkArgument(!mo.equals(MO_ACQUIRE) && !mo.equals(MO_ACQUIRE_RELEASE),
                getClass().getSimpleName() + " cannot have memory order: " + mo);
    }

    private CStore(CStore other) {
        super(other);
    }

    @Override
    public String defaultString() {
        return String.format("atomic_store(%s, %s, %s)", address, value, mo);
    }

    @Override
    public CStore getCopy() {
        return new CStore(this);
    }

    @Override
    public <T> T accept(EventVisitor<T> visitor) {
        return visitor instanceof CEventVisitor<T> v ? v.visitCStore(this) : visitor.visitLanguageEvent(this);
    }
}