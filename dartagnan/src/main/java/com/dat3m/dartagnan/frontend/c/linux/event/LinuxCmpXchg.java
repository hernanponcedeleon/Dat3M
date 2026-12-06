package com.dat3m.dartagnan.frontend.c.linux.event;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.frontend.c.linux.Linux;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.EventVisitor;
import com.dat3m.dartagnan.program.event.common.RMWCmpXchgBase;

public class LinuxCmpXchg extends RMWCmpXchgBase {

    public LinuxCmpXchg(Register register, Expression address, Expression cmp, Expression value, String mo) {
        super(register, address, cmp, value, true, mo);
    }

    private LinuxCmpXchg(LinuxCmpXchg other){
        super(other);
    }

    @Override
    public String defaultString() {
        return String.format("%s = atomic_cmpxchg%s(%s, %s, %s)",
                resultRegister, Linux.toText(mo), address, expectedValue, storeValue);
    }

    @Override
    public LinuxCmpXchg getCopy(){
        return new LinuxCmpXchg(this);
    }

    @Override
    public <T> T accept(EventVisitor<T> visitor) {
		return visitor instanceof LinuxEventVisitor<T> v ? v.visitLinuxCmpXchg(this) : visitor.visitLanguageEvent(this);
	}
}