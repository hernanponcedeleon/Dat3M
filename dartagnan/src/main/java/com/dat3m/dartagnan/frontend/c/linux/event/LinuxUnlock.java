package com.dat3m.dartagnan.frontend.c.linux.event;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.ExpressionFactory;
import com.dat3m.dartagnan.expression.type.TypeFactory;
import com.dat3m.dartagnan.frontend.c.linux.Linux;
import com.dat3m.dartagnan.program.event.EventVisitor;
import com.dat3m.dartagnan.program.event.common.StoreBase;

import static com.dat3m.dartagnan.frontend.c.linux.Linux.MO_RELEASE;

public class LinuxUnlock extends StoreBase {

    public LinuxUnlock(Expression lock) {
        super(lock, ExpressionFactory.getInstance().makeZero(TypeFactory.getInstance().getIntegerType(32)), MO_RELEASE);
        addTags(Linux.UNLOCK);
    }

    protected LinuxUnlock(LinuxUnlock other) {
        super(other);
    }

    @Override
    public String defaultString() {
        return String.format("spin_unlock(%s)", address);
    }

    @Override
    public LinuxUnlock getCopy() {
        return new LinuxUnlock(this);
    }

    @Override
    public <T> T accept(EventVisitor<T> visitor) {
        return visitor instanceof LinuxEventVisitor<T> v ? v.visitLinuxUnlock(this) : visitor.visitLanguageEvent(this);
    }
}
