package com.dat3m.dartagnan.frontend.c.linux.event;

import com.dat3m.dartagnan.program.event.EventVisitor;

public interface LinuxEventVisitor<T> extends EventVisitor<T> {

    default T visitLinuxAddUnless(LinuxAddUnless e) { return visitLanguageEvent(e); }
    default T visitLinuxCmpXchg(LinuxCmpXchg e) { return visitLanguageEvent(e); }
    default T visitLinuxFetchOp(LinuxFetchOp e) { return visitLanguageEvent(e); }
    default T visitLinuxOpNoReturn(LinuxOpNoReturn e) { return visitLanguageEvent(e); }
    default T visitLinuxOpAndTest(LinuxOpAndTest e) { return visitLanguageEvent(e); }
    default T visitLinuxOpReturn(LinuxOpReturn e) { return visitLanguageEvent(e); }
    default T visitLinuxXchg(LinuxXchg e) { return visitLanguageEvent(e); }
    default T visitLinuxFence(LinuxFence e) { return visitLanguageEvent(e); }
    default T visitLinuxLoad(LinuxLoad e) { return visitLanguageEvent(e); }
    default T visitLinuxStore(LinuxStore e) { return visitLanguageEvent(e); }
    default T visitLinuxLock(LinuxLock e) { return visitLanguageEvent(e); }
    default T visitLinuxUnlock(LinuxUnlock e) { return visitLanguageEvent(e); }
}
