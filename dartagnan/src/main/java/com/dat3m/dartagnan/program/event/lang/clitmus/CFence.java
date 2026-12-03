package com.dat3m.dartagnan.program.event.lang.clitmus;

import com.dat3m.dartagnan.program.event.EventVisitor;
import com.dat3m.dartagnan.program.event.common.FenceBase;
import com.google.common.base.Preconditions;

public class CFence extends FenceBase {

    public CFence(String mo) {
        Preconditions.checkArgument(!mo.isEmpty(), "Atomic events cannot have empty memory order");
        super("atomic_thread_fence", mo);
    }

    private CFence(CFence other){
        super(other);
    }

    @Override
    public String defaultString() {
        return String.format("%s(%s)", name, mo);
    }

    @Override
    public CFence getCopy(){
        return new CFence(this);
    }

    @Override
    public <T> T accept(EventVisitor<T> visitor) {
        return visitor instanceof CEventVisitor<T> v ? v.visitCFence(this) : visitor.visitLanguageEvent(this);
    }
}