package com.dat3m.dartagnan.frontend.arch.x86;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.frontend.arch.x86.event.TSOXchg;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.*;
import com.dat3m.dartagnan.program.event.core.*;
import com.dat3m.dartagnan.program.memory.MemoryObject;

import static com.dat3m.dartagnan.program.event.EventFactory.*;

// The x86 (TSO) language: its tags and a factory for its events.
public final class TSO {
    private TSO() {
    }

    // ============================================ Tags ============================================

    public static final String ATOM = "A";

    // =========================================== Events ===========================================

    public static Load newLoad(Register register, Expression address) {
        return EventFactory.newLoad(register, address);
    }

    public static Store newStore(Expression address, Expression value) {
        return EventFactory.newStore(address, value);
    }

    public static TSOXchg newExchange(MemoryObject address, Register register) {
        return new TSOXchg(address, register);
    }

    public static Event newMemoryFence(String type) {
        final String name = switch (type) {
            case "mfence" -> type;
            case "lfence", "sfence" -> throw new UnsupportedOperationException("X86 fence '%s'.".formatted(type));
            default -> throw new IllegalArgumentException("Invalid X86 fence '%s'".formatted(type));
        };
        return newFence(name);
    }
}
