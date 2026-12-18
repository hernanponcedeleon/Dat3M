package com.dat3m.dartagnan.frontend.c.linux.event;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.frontend.c.linux.Linux;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.EventVisitor;
import com.dat3m.dartagnan.program.event.common.RMWOpResultBase;

public class LinuxFetchOp extends RMWOpResultBase {

    public LinuxFetchOp(Register register, Expression address, IntBinaryOp op, Expression operand, String mo) {
        super(register, address, op, operand, mo);
    }

    private LinuxFetchOp(LinuxFetchOp other){
        super(other);
    }

    @Override
    public String defaultString() {
        return String.format("%s = atomic_fetch_%s%s(%s, %s)",
                resultRegister, operator.getName(), Linux.toText(mo), operand, address);
    }

    @Override
    public LinuxFetchOp getCopy(){
        return new LinuxFetchOp(this);
    }

    @Override
    public <T> T accept(EventVisitor<T> visitor) {
        return visitor instanceof LinuxEventVisitor<T> v ? v.visitLinuxFetchOp(this) : visitor.visitLanguageEvent(this);
    }
}