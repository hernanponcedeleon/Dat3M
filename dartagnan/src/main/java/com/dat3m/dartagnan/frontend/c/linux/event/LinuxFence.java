package com.dat3m.dartagnan.frontend.c.linux.event;

import com.dat3m.dartagnan.program.event.EventVisitor;
import com.dat3m.dartagnan.program.event.common.FenceBase;

public class LinuxFence extends FenceBase {

    public LinuxFence(String name) {
        super(name, name); // Name and Mo are identical
    }

    protected LinuxFence(LinuxFence other) {
        super(other);
    }

    @Override
    public String defaultString() {
        return name;
    }

    @Override
    public LinuxFence getCopy() {
        return new LinuxFence(this);
    }

    @Override
    public <T> T accept(EventVisitor<T> visitor) {
        return visitor instanceof LinuxEventVisitor<T> v ? v.visitLinuxFence(this) : visitor.visitLanguageEvent(this);
    }
}
