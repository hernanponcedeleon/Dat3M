package com.dat3m.dartagnan.frontend.c.linux.event;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.frontend.c.linux.Linux;
import com.dat3m.dartagnan.program.event.EventVisitor;
import com.dat3m.dartagnan.program.event.common.RMWOpBase;

public class LinuxOpNoReturn extends RMWOpBase {

    public LinuxOpNoReturn(Expression address, IntBinaryOp operator, Expression operand) {
        super(address, operator, operand, Linux.MO_ONCE);
        addTags(Linux.NORETURN);
    }

    private LinuxOpNoReturn(LinuxOpNoReturn other){
        super(other);
    }

    @Override
    public String defaultString() {
        return String.format("atomic_%s(%s, %s)", operator.getName(), operand, address);
    }

    @Override
    public LinuxOpNoReturn getCopy(){
        return new LinuxOpNoReturn(this);
    }

    @Override
    public <T> T accept(EventVisitor<T> visitor) {
		return visitor instanceof LinuxEventVisitor<T> v ? v.visitLinuxOpNoReturn(this) : visitor.visitLanguageEvent(this);
	}
}