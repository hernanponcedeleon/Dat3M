package com.dat3m.dartagnan.frontend.c.linux.event;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.frontend.c.linux.Linux;
import com.dat3m.dartagnan.program.event.EventVisitor;
import com.dat3m.dartagnan.program.event.common.StoreBase;

public class LinuxStore extends StoreBase {

    public LinuxStore(Expression address, Expression value, String mo) {
        super(address, value, mo);
    }

    private LinuxStore(LinuxStore other) {
        super(other);
    }

    @Override
    public String defaultString() {
        if (mo.equals(Linux.MO_ONCE)) {
            return "STORE_ONCE(" + address + ", " + value + ")";
        }
        return super.defaultString();
    }

    @Override
    public LinuxStore getCopy() {
        return new LinuxStore(this);
    }

    @Override
    public <T> T accept(EventVisitor<T> visitor) {
        return visitor instanceof LinuxEventVisitor<T> v ? v.visitLinuxStore(this) : visitor.visitLanguageEvent(this);
    }

}
