package com.dat3m.dartagnan.frontend.c.linux.event;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.frontend.c.linux.Linux;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.EventVisitor;
import com.dat3m.dartagnan.program.event.common.RMWOpResultBase;

public class LinuxOpAndTest extends RMWOpResultBase {

    public LinuxOpAndTest(Register register, Expression address, IntBinaryOp op, Expression operand) {
        super(register, address, op, operand, Linux.MO_MB);
    }

    private LinuxOpAndTest(LinuxOpAndTest other){
        super(other);
    }

    @Override
    public String defaultString() {
        return String.format("%s = atomic_%s_and_test(%s, %s)",
                resultRegister, operator.getName(), operand, address);
    }

    @Override
    public LinuxOpAndTest getCopy(){
        return new LinuxOpAndTest(this);
    }

    @Override
    public <T> T accept(EventVisitor<T> visitor) {
        return visitor instanceof LinuxEventVisitor<T> v ? v.visitLinuxOpAndTest(this) : visitor.visitLanguageEvent(this);
    }
}