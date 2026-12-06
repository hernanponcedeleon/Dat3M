package com.dat3m.dartagnan.frontend.c.linux.event;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.frontend.c.linux.Linux;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.EventVisitor;
import com.dat3m.dartagnan.program.event.common.LoadBase;

public class LinuxLoad extends LoadBase {

    public LinuxLoad(Register register, Expression address, String mo) {
        super(register, address, mo);
    }

    private LinuxLoad(LinuxLoad other) {
        super(other);
    }

    @Override
    public String defaultString() {
        if (mo.equals(Linux.MO_ONCE)) {
            return resultRegister + " = READ_ONCE(" + address + ")";
        }
        return super.defaultString();
    }

    @Override
    public LinuxLoad getCopy() {
        return new LinuxLoad(this);
    }

    @Override
    public <T> T accept(EventVisitor<T> visitor) {
        return visitor instanceof LinuxEventVisitor<T> v ? v.visitLinuxLoad(this) : visitor.visitLanguageEvent(this);
    }
}
