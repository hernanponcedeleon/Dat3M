package com.dat3m.dartagnan.frontend.vulkan;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.frontend.vulkan.event.*;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.EventFactory;
import com.dat3m.dartagnan.program.event.Tag;
import com.dat3m.dartagnan.program.event.core.ControlBarrier;
import com.dat3m.dartagnan.program.event.core.GenericVisibleEvent;
import com.dat3m.dartagnan.program.event.core.Load;
import com.dat3m.dartagnan.program.event.core.NamedBarrier;
import com.dat3m.dartagnan.program.event.core.Store;

import java.util.List;
import java.util.Set;

import static com.google.common.base.Preconditions.checkArgument;

// The Vulkan language: its tags and a factory for its events.
public final class Vulkan {
    private Vulkan() {}

    // ============================================ Tags ============================================

    public static final String CBAR = "CBAR";
    public static final String AVDEVICE = "AVDEVICE";
    public static final String VISDEVICE = "VISDEVICE";
    // Scopes
    public static final String SUB_GROUP = "SG";
    public static final String WORK_GROUP = "WG";
    public static final String QUEUE_FAMILY = "QF";
    public static final String DEVICE = "DV";
    public static final String NON_PRIVATE = "NONPRIV";
    // Memory orders
    public static final String ATOM = "ATOM";
    public static final String ACQUIRE = "ACQ";
    public static final String RELEASE = "REL";
    public static final String ACQ_REL = "ACQ_REL";
    public static final String VISIBLE = "VIS";
    public static final String AVAILABLE = "AV";
    public static final String SEM_VISIBLE = "SEMVIS";
    public static final String SEM_AVAILABLE = "SEMAV";
    // StorageClass
    public static final String SC0 = "SC0";
    public static final String SC1 = "SC1";
    public static final String SC2 = "SC2";
    public static final String SC3 = "SC3";
    // StorageClass Semantics
    public static final String SEMSC0 = "SEMSC0";
    public static final String SEMSC1 = "SEMSC1";
    public static final String SEMSC2 = "SEMSC2";
    public static final String SEMSC3 = "SEMSC3";

    public static List<String> getScopeTags() {
        return List.of(SUB_GROUP, WORK_GROUP, QUEUE_FAMILY, DEVICE);
    }

    public static String loadMO(String mo) {
        return switch (mo) {
            case ACQ_REL, ACQUIRE -> ACQUIRE;
            default -> ATOM;
        };
    }

    public static String storeMO(String mo) {
        return switch (mo) {
            case ACQ_REL, RELEASE -> RELEASE;
            default -> ATOM;
        };
    }

    // =========================================== Events ===========================================


    public static Load newLoad(Register value, Expression address) {
        return EventFactory.newLoad(value, address);
    }

    public static Store newStore(Expression address, Expression value) {
        return EventFactory.newStore(address, value);
    }

    public static Event newLoad(Register value, Expression address, String mo) {
        return EventFactory.newLoadWithMo(value, address, mo);
    }

    public static Event newStore(Expression address, Expression value, String mo) {
        return EventFactory.newStoreWithMo(address, value, mo);
    }

    public static VulkanRMW newRMW(Expression address, Register register, Expression value,
                                      String mo, String scope) {
        return new VulkanRMW(register, address, value, mo, scope);
    }

    public static VulkanRMWOp newRMWOp(Expression address, Register register, Expression value,
                                       IntBinaryOp op, String mo, String scope) {
        return new VulkanRMWOp(register, address, op, value, mo, scope);
    }

    public static VulkanCmpXchg newVulkanCmpXchg(Expression address, Register register, Expression expected,
                                                 Expression value, String mo, String scope) {
        return new VulkanCmpXchg(register, address, expected, value, mo, scope);
    }

    public static Event newMemoryBarrier(String mo, String scope, List<String> semantics, boolean av,
            boolean vis) {
        final GenericVisibleEvent barrier = EventFactory.newGenericEvent("membar", Tag.FENCE);
        barrier.addTags(scope);
        addMemorySemantics(barrier, mo, semantics, av, vis);
        return barrier;
    }

    // A control barrier (cbar) synchronizes the threads of a workgroup. Without a memory order it is no fence;
    // with one it also acts as a memory barrier with the given semantics.
    public static ControlBarrier newControlBarrier(String name, String instanceId, String scope, String mo,
            List<String> semantics, boolean av, boolean vis) {
        final ControlBarrier barrier = EventFactory.newControlBarrier(name, instanceId, WORK_GROUP);
        addControlBarrierTags(barrier, scope, mo, semantics, av, vis);
        return barrier;
    }

    // A control barrier on the barrier resource id; only the first quorum threads (if given) take part.
    public static NamedBarrier newNamedBarrier(String name, String instanceId, Expression id, Expression quorum,
            String scope, String mo, List<String> semantics, boolean av, boolean vis) {
        final NamedBarrier barrier = EventFactory.newNamedBarrier(name, instanceId, WORK_GROUP, id, quorum);
        addControlBarrierTags(barrier, scope, mo, semantics, av, vis);
        return barrier;
    }

    private static void addControlBarrierTags(ControlBarrier barrier, String scope, String mo,
            List<String> semantics, boolean av, boolean vis) {
        barrier.addTags(CBAR, scope);
        if (mo == null) {
            barrier.removeTags(Tag.FENCE);
        } else {
            addMemorySemantics(barrier, mo, semantics, av, vis);
        }
    }

    private static void addMemorySemantics(Event barrier, String mo, List<String> semantics, boolean av,
            boolean vis) {
        checkArgument(BARRIER_MEMORY_ORDER.contains(mo), "Unknown barrier memory order '%s'.", mo);
        barrier.addTags(mo);
        barrier.addTags(semantics);
        if (av) {
            barrier.addTags(SEM_AVAILABLE);
        }
        if (vis) {
            barrier.addTags(SEM_VISIBLE);
        }
    }

    public static GenericVisibleEvent newAvDevice() {
        return EventFactory.newGenericEvent("avdevice", AVDEVICE);
    }

    public static GenericVisibleEvent newVisDevice() {
        return EventFactory.newGenericEvent("visdevice", VISDEVICE);
    }

    private static final Set<String> BARRIER_MEMORY_ORDER = Set.of(
            ACQUIRE, RELEASE, ACQ_REL
    );
}
