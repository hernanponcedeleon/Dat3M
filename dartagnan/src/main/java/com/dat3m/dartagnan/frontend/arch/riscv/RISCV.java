package com.dat3m.dartagnan.frontend.arch.riscv;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.frontend.arch.common.ArchEventFactory;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.*;
import com.dat3m.dartagnan.program.event.core.*;

import java.util.Set;

import static com.dat3m.dartagnan.program.event.EventFactory.*;
import static com.google.common.base.Preconditions.checkArgument;

// The RISC-V language: its tags and a factory for its events.
public final class RISCV {
    private RISCV() {
    }

    // ============================================ Tags ============================================

    public static final String MO_ACQ       = "Acq";
    public static final String MO_REL       = "Rel";
    public static final String MO_ACQ_REL   = "AcqRel";

    // Load-reserved and store-conditional
    public static final String LRSC         = "X";

    public static final String AMO          = "AMO";

    // =========================================== Events ===========================================

    public enum MemoryOrder {
        PLAIN, ACQUIRE, RELEASE, ACQ_REL
    }

    public static Event newLoad(Register value, Expression address, MemoryOrder mo) {
        return EventFactory.newLoadWithMo(value, address, toTag(mo));
    }

    public static Event newStore(Expression address, Expression value, MemoryOrder mo) {
        return EventFactory.newStoreWithMo(address, value, toTag(mo));
    }

    public static Event newLoadReserve(Register value, Expression address, MemoryOrder mo) {
        final Load load = EventFactory.newRMWLoadExclusiveWithMo(value, address, toTag(mo));
        load.addTags(LRSC);
        return load;
    }

    public static Event newStoreConditional(Register status, Expression address, Expression value, MemoryOrder mo) {
        return ArchEventFactory.newExclusiveStore(status, address, value, toTag(mo));
    }

    public static Event newAmoSwap(Register register, Expression address, Expression value, MemoryOrder mo) {
        final Event swp = ArchEventFactory.newXchg(register, address, value);
        swp.addTags(toTag(mo));
        return swp;
    }

    public static Event newAmoOr(Register register, Expression address, Expression value, MemoryOrder mo) {
        final Event swp = ArchEventFactory.newRmwFetchOp(register, address, IntBinaryOp.OR, value);
        swp.addTags(toTag(mo));
        return swp;
    }

    public static Event newAmoAdd(Register register, Expression address, Expression value, MemoryOrder mo) {
        final Event swp = ArchEventFactory.newRmwFetchOp(register, address, IntBinaryOp.ADD, value);
        swp.addTags(toTag(mo));
        return swp;
    }

    public static Event newFence(String mode) {
        checkArgument(FENCE_MODE.contains(mode), "Invalid fence mode '%s'.", mode);
        return EventFactory.newFence("Fence."+mode);
    }

    private static String toTag(MemoryOrder mo) {
        return switch(mo) {
            case PLAIN -> "";
            case ACQUIRE -> MO_ACQ;
            case RELEASE -> MO_REL;
            case ACQ_REL -> MO_ACQ_REL;
        };
    }

    private static final Set<String> FENCE_MODE = Set.of(
            "r.r", "r.w", "r.rw", "w.r", "w.w", "w.rw", "rw.r", "rw.w", "rw.rw", "tso", "i"
    );
}
