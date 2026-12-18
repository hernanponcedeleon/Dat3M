package com.dat3m.dartagnan.frontend.c.linux.event;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.frontend.c.linux.Linux;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.EventVisitor;
import com.dat3m.dartagnan.program.event.common.RMWXchgBase;

public class LinuxXchg extends RMWXchgBase {

    public LinuxXchg(Register register, Expression address, Expression value, String mo) {
        super(register, address, value, mo);
    }

    private LinuxXchg(LinuxXchg other) {
        super(other);
    }

    @Override
    public String defaultString() {
        return String.format("%s = atomic_xchg%s(%s, %s)",
                resultRegister, Linux.toText(mo), address, storeValue);
    }

    @Override
    public LinuxXchg getCopy() {
        return new LinuxXchg(this);
    }

    @Override
    public <T> T accept(EventVisitor<T> visitor) {
        return visitor instanceof LinuxEventVisitor<T> v ? v.visitLinuxXchg(this) : visitor.visitLanguageEvent(this);
    }
}