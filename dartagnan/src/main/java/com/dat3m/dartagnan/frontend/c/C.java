package com.dat3m.dartagnan.frontend.c;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.frontend.c.event.*;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.EventFactory;

// The C language (C11 atomics and plain accesses): its tags and a factory for its events.
// LLVM shares the C11 memory orders; SV-COMP's atomic blocks and C-tagged core accesses use ATOMIC/NONATOMIC.
public final class C {

    private C() {
    }

    // ============================================ Tags ============================================

    public static final String ATOMIC               = "A";
    public static final String NONATOMIC            = "NA";
    public static final String NON_ATOMIC_LOCATION  = "NAL";

    public static final String MO_RELAXED           = "RLX";
    public static final String MO_CONSUME           = "CON";
    public static final String MO_ACQUIRE           = "ACQ";
    public static final String MO_RELEASE           = "REL";
    public static final String MO_ACQUIRE_RELEASE   = "ACQ_REL";
    public static final String MO_SC                = "SC";

    public static final String DEFAULT_MO           = MO_SC;

    public static final String NORETURN             = "NORETURN";

    // =========================================== Events ===========================================

    public static CCmpXchg newCompareExchange(Register register, Expression address, Expression expectedAddr, Expression desiredValue, String mo, boolean isStrong) {
        return new CCmpXchg(register, address, expectedAddr, desiredValue, mo, isStrong);
    }

    public static CFetchOp newFetchOp(Register register, Expression address, Expression value, IntBinaryOp op, String mo) {
        return new CFetchOp(register, address, op, value, mo);
    }

    public static CStoreOp newRMWOp(Expression address, Expression value, IntBinaryOp op, String mo) {
        return new CStoreOp(address, op, value, mo);
    }

    // Non-atomic accesses are plain core events tagged NONATOMIC; atomic ones are C events.
    // TODO: We will reconcile this later and allow CLoad to carry NONATOMIC tags.
    public static Event newLoad(Register register, Expression address, String mo) {
        return mo.equals(NONATOMIC) ?
                EventFactory.newLoadWithMo(register, address, NONATOMIC) :
                new CLoad(register, address, mo);
    }

    public static Event newStore(Expression address, Expression value, String mo) {
        return mo.equals(NONATOMIC) ?
                EventFactory.newStoreWithMo(address, value, NONATOMIC) :
                new CStore(address, value, mo);
    }

    public static CFence newFence(String mo) {
        return new CFence(mo);
    }

    public static CXchg newExchange(Register register, Expression address, Expression value, String mo) {
        return new CXchg(register, address, value, mo);
    }
}
