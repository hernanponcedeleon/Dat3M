package com.dat3m.dartagnan.frontend.c.opencl;

import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.EventFactory;
import com.dat3m.dartagnan.program.event.core.ControlBarrier;

import java.util.List;

// The OpenCL dialect of C: its tags (scopes and address spaces) and a factory for its barrier.
public final class OpenCL {
    private OpenCL() {}

    // ============================================ Tags ============================================

    // Scopes
    public static final String WORK_ITEM = "WI";
    public static final String SUB_GROUP = "SG";
    public static final String WORK_GROUP = "WG";
    public static final String DEVICE = "DV";
    public static final String ALL = "ALL";
    // Space
    public static final String GLOBAL_SPACE = "GLOBAL";
    public static final String LOCAL_SPACE = "LOCAL";
    public static final String GENERIC_SPACE = "GENERIC";
    // Default Tags
    public static final String DEFAULT_SPACE = GENERIC_SPACE;
    public static final String DEFAULT_SCOPE = DEVICE;
    public static final String DEFAULT_WEAK_SCOPE = WORK_ITEM;

    public static List<String> getScopeTags() {
        return List.of(SUB_GROUP, WORK_GROUP, DEVICE, ALL);
    }

    public static List<String> getSpaceTags() {
        return List.of(GLOBAL_SPACE, LOCAL_SPACE, GENERIC_SPACE);
    }

    public static List<String> getSpaceTags(Event e) {
        return getSpaceTags().stream().filter(e::hasTag).toList();
    }

    // =========================================== Events ===========================================

    // A work-group control barrier that also fences the address spaces given by its flags (GLOBAL/LOCAL).
    public static ControlBarrier newBarrier(String name, String instanceId, List<String> flags) {
        final ControlBarrier barrier = EventFactory.newControlBarrier(name, instanceId, WORK_GROUP);
        barrier.addTags(flags);
        barrier.addTags(WORK_GROUP);
        return barrier;
    }
}
