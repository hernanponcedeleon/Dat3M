package com.dat3m.dartagnan.program.event.lang.catomic;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.program.event.EventVisitor;
import com.dat3m.dartagnan.program.event.common.RMWOpBase;
import com.dat3m.dartagnan.program.event.Tag;
import com.google.common.base.Preconditions;

/*
    A read-modify-write whose read value is not returned (C11 "atomic_store_<op>").
    Valid orders are relaxed, release and seq_cst, which all apply to the store part.
    The read part carries no memory order of its own; targets may exploit that the value is unused
    (e.g. ARMv8 compiles it to a "NoRet" RMW whose read is not ordered by load barriers).
 */
public class AtomicOp extends RMWOpBase {

    public AtomicOp(Expression address, IntBinaryOp operator, Expression operand, String mo) {
        // No value is read, so only orders for the store part are valid.
        Preconditions.checkArgument(mo.equals(Tag.C11.MO_RELAXED) || mo.equals(Tag.C11.MO_RELEASE) || mo.equals(Tag.C11.MO_SC),
                "No-return RMWs only support relaxed, release and seq_cst orders, not '%s'", mo);
        super(address, operator, operand, mo);
        addTags(Tag.C11.NORETURN);
    }

    private AtomicOp(AtomicOp other) {
        super(other);
    }

    @Override
    public String defaultString() {
        return String.format("atomic_store_%s(*%s, %s, %s)\t### C11", operator.getName(), address, operand, mo);
    }

    @Override
    public AtomicOp getCopy() {
        return new AtomicOp(this);
    }

    @Override
    public <T> T accept(EventVisitor<T> visitor) {
        return visitor instanceof AtomicEventVisitor<T> v ? v.visitAtomicOp(this) : visitor.visitLanguageEvent(this);
    }
}