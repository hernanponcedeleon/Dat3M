package com.dat3m.dartagnan.frontend.c.linux.event;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.frontend.c.linux.Linux;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.EventVisitor;
import com.dat3m.dartagnan.program.event.common.RMWOpResultBase;

public class LinuxOpReturn extends RMWOpResultBase {

    public LinuxOpReturn(Register register, Expression address, IntBinaryOp op, Expression operand, String mo) {
        super(register, address, op, operand, mo);
    }

    private LinuxOpReturn(LinuxOpReturn other){
        super(other);
    }

    @Override
    public String defaultString() {
        return String.format("%s = atomic_%s_return%s(%s, %s)",
                resultRegister, operator.getName(), Linux.toText(mo), operand, address);
    }

    @Override
    public LinuxOpReturn getCopy(){
        return new LinuxOpReturn(this);
    }

    @Override
    public <T> T accept(EventVisitor<T> visitor) {
		return visitor instanceof LinuxEventVisitor<T> v ? v.visitLinuxOpReturn(this) : visitor.visitLanguageEvent(this);
	}
}