package com.dat3m.dartagnan.program.event.lang.spirv;

import com.dat3m.dartagnan.program.event.EventVisitor;

// Visitor for SPIR-V events.
// Events whose method is not overridden are visited by EventVisitor.visitLanguageEvent.
public interface SpirvEventVisitor<T> extends EventVisitor<T> {

    default T visitSpirvLoad(SpirvLoad e) { return visitLanguageEvent(e); }
    default T visitSpirvStore(SpirvStore e) { return visitLanguageEvent(e); }
    default T visitSpirvRMW(SpirvRmw e) { return visitLanguageEvent(e); }
    default T visitSpirvXchg(SpirvXchg e) { return visitLanguageEvent(e); }
    default T visitSpirvCmpXchg(SpirvCmpXchg e) { return visitLanguageEvent(e); }
}
