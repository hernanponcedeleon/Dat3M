package com.dat3m.dartagnan.frontend.arch.x86.event;

import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.*;
import com.dat3m.dartagnan.program.event.core.*;
import com.dat3m.dartagnan.program.memory.MemoryObject;

import static com.dat3m.dartagnan.program.event.EventFactory.*;

// Factory for the x86 language.
public final class X86EventFactory {
    private X86EventFactory() {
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
