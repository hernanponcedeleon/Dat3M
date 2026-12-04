package com.dat3m.dartagnan.frontend.arch.ppc.event;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.frontend.arch.common.ArchEventFactory;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.*;
import com.dat3m.dartagnan.program.event.core.*;

import java.util.Set;

import static com.dat3m.dartagnan.program.event.EventFactory.*;
import static com.google.common.base.Preconditions.checkArgument;

// Factory for the Power language.
public final class PowerEventFactory {
    private PowerEventFactory() {
    }

    public static Event newLoad(Register value, Expression address) {
        return EventFactory.newLoad(value, address);
    }

    public static Event newLoadReserve(Register value, Expression address) {
        return EventFactory.newRMWLoadExclusive(value, address);
    }

    public static Event newStore(Expression address, Expression value) {
        return EventFactory.newStore(address, value);
    }

    public static Event newStoreConditional(Register status, Expression address, Expression value) {
        return ArchEventFactory.newExclusiveStore(status, address, value, "");
    }

    public static GenericVisibleEvent newBarrier(String type) {
        checkArgument(BARRIER_TYPE.contains(type), "Invalid barrier '%s'.", type);
        return newFence(type);
    }

    private static final Set<String> BARRIER_TYPE = Set.of("isync", "sync", "lwsync");
}
