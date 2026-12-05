package com.dat3m.dartagnan.frontend.c.linux.event;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.frontend.c.linux.Linux;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.EventVisitor;
import com.dat3m.dartagnan.program.event.common.LoadBase;

public class LKMMLoad extends LoadBase {

    public LKMMLoad(Register register, Expression address, String mo) {
        super(register, address, mo);
    }

    private LKMMLoad(LKMMLoad other) {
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
    public LKMMLoad getCopy() {
        return new LKMMLoad(this);
    }

    @Override
    public <T> T accept(EventVisitor<T> visitor) {
        return visitor instanceof LKMMEventVisitor<T> v ? v.visitLKMMLoad(this) : visitor.visitLanguageEvent(this);
    }
}
