package com.dat3m.dartagnan.frontend.c.linux;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.expression.type.TypeFactory;
import com.dat3m.dartagnan.frontend.c.linux.event.*;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.core.GenericMemoryEvent;

// The Linux-kernel dialect of C
public final class Linux {

    private Linux() {
    }

    // ============================================ Tags ============================================

    public static final String NORETURN                 = "NORETURN";
    public static final String RCU_SYNC                 = "Sync-rcu";
    public static final String RCU_LOCK                 = "Rcu-lock";
    public static final String RCU_UNLOCK               = "Rcu-unlock";
    public static final String SRCU_SYNC                = "Sync-srcu";
    public static final String SRCU_LOCK                = "Srcu-lock";
    public static final String SRCU_UNLOCK              = "Srcu-unlock";
    public static final String AFTER_SRCU_READ_UNLOCK   = "After-srcu-read-unlock";
    public static final String MO_MB                    = "MB";
    public static final String MO_RMB                   = "Rmb";
    public static final String MO_WMB                   = "Wmb";
    public static final String BARRIER                  = "Barrier";
    public static final String MO_RELEASE               = "RELEASE";
    public static final String MO_ACQUIRE               = "ACQUIRE";
    public static final String MO_ONCE                  = "ONCE";
    public static final String LOCK_READ                = "LKR";
    public static final String LOCK_WRITE               = "LKW";
    public static final String UNLOCK                   = "UL";
    public static final String LOCK_FAIL                = "LF";
    public static final String READ_LOCKED              = "RL";
    public static final String READ_UNLOCKED            = "RU";
    public static final String BEFORE_ATOMIC            = "Before-atomic";
    public static final String AFTER_ATOMIC             = "After-atomic";
    public static final String AFTER_SPINLOCK           = "After-spinlock";
    public static final String AFTER_UNLOCK_LOCK        = "After-unlock-lock";

    public static String toText(String mo) {
        return switch (mo) {
            case MO_ONCE    -> "_relaxed"; // The Linux kernel often uses "relaxed" to refer to "once"
            case MO_ACQUIRE -> "_acquire";
            case MO_RELEASE -> "_release";
            case MO_MB      -> "";
            default -> throw new IllegalArgumentException("Unrecognised memory order " + mo);
        };
    }

    // =========================================== Events ===========================================

    public static LinuxLoad newLoad(Register reg, Expression address, String mo) {
        return new LinuxLoad(reg, address, mo);
    }

    public static LinuxStore newStore(Expression address, Expression value, String mo) {
        return new LinuxStore(address, value, mo);
    }

    public static LinuxAddUnless newRMWAddUnless(Expression address, Register register, Expression cmp, Expression value) {
        return new LinuxAddUnless(register, address, value, cmp);
    }

    public static LinuxCmpXchg newRMWCompareExchange(Expression address, Register register, Expression cmp, Expression value, String mo) {
        return new LinuxCmpXchg(register, address, cmp, value, mo);
    }

    public static LinuxFetchOp newRMWFetchOp(Expression address, Register register, Expression value, IntBinaryOp op, String mo) {
        return new LinuxFetchOp(register, address, op, value, mo);
    }

    public static LinuxOpNoReturn newRMWOp(Expression address, Expression value, IntBinaryOp op) {
        return new LinuxOpNoReturn(address, op, value);
    }

    public static LinuxOpAndTest newRMWOpAndTest(Expression address, Register register, Expression value, IntBinaryOp op) {
        return new LinuxOpAndTest(register, address, op, value);
    }

    public static LinuxOpReturn newRMWOpReturn(Expression address, Register register, Expression value, IntBinaryOp op, String mo) {
        return new LinuxOpReturn(register, address, op, value, mo);
    }

    public static LinuxXchg newRMWExchange(Expression address, Register register, Expression value, String mo) {
        return new LinuxXchg(register, address, value, mo);
    }

    public static LinuxFence newBarrier(String name) {
        return new LinuxFence(name);
    }

    public static LinuxLock newLock(Expression address) {
        return new LinuxLock(address);
    }

    public static LinuxUnlock newUnlock(Expression address) {
        return new LinuxUnlock(address);
    }

    public static GenericMemoryEvent newSrcuSync(Expression address) {
        // Accesses zero bytes to avoid tearing.
        GenericMemoryEvent srcuSync = new GenericMemoryEvent(address, TypeFactory.getInstance().getUnitType(), "synchronize_srcu");
        srcuSync.addTags(SRCU_SYNC);
        return srcuSync;
    }
}
