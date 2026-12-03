package com.dat3m.dartagnan.program.event.lang.linux;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.program.event.EventVisitor;
import com.dat3m.dartagnan.program.event.Tag;
import com.dat3m.dartagnan.program.event.common.RMWOpBase;

public class LKMMOpNoReturn extends RMWOpBase {

    public LKMMOpNoReturn(Expression address, IntBinaryOp operator, Expression operand) {
        super(address, operator, operand, Tag.Linux.MO_ONCE);
        addTags(Tag.Linux.NORETURN);
    }

    private LKMMOpNoReturn(LKMMOpNoReturn other){
        super(other);
    }

    @Override
    public String defaultString() {
        return String.format("atomic_%s(%s, %s)", operator.getName(), operand, address);
    }

    @Override
    public LKMMOpNoReturn getCopy(){
        return new LKMMOpNoReturn(this);
    }

    @Override
    public <T> T accept(EventVisitor<T> visitor) {
		return visitor instanceof LKMMEventVisitor<T> v ? v.visitLKMMOpNoReturn(this) : visitor.visitLanguageEvent(this);
	}
}