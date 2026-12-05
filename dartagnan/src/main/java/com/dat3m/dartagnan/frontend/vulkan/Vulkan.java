package com.dat3m.dartagnan.frontend.vulkan;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.frontend.vulkan.event.*;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.EventFactory;
import com.dat3m.dartagnan.program.event.Tag;
import com.dat3m.dartagnan.program.event.core.GenericVisibleEvent;
import com.dat3m.dartagnan.program.event.core.Load;
import com.dat3m.dartagnan.program.event.core.Store;

import java.util.List;
import java.util.Set;

import static com.google.common.base.Preconditions.checkArgument;

// The Vulkan language: a factory for its events. Its tags are still in Tag.
public final class Vulkan {
    private Vulkan() {}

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
        checkArgument(BARRIER_MEMORY_ORDER.contains(mo), "Unknown barrier memory order '%s'.", mo);
        final GenericVisibleEvent barrier = new GenericVisibleEvent("membar", Tag.FENCE);
        barrier.addTags(semantics);
        barrier.addTags(mo, scope, av ? Tag.Vulkan.SEM_AVAILABLE : "", vis ? Tag.Vulkan.SEM_VISIBLE : "");
        return barrier;
    }

    public static GenericVisibleEvent newAvDevice() {
        return new GenericVisibleEvent("avdevice", Tag.Vulkan.AVDEVICE);
    }

    public static GenericVisibleEvent newVisDevice() {
        return new GenericVisibleEvent("visdevice", Tag.Vulkan.VISDEVICE);
    }

    private static final Set<String> BARRIER_MEMORY_ORDER = Set.of(
            Tag.Vulkan.ACQUIRE, Tag.Vulkan.RELEASE, Tag.Vulkan.ACQ_REL
    );
}
