package com.dat3m.dartagnan.program.processing.compilation;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.frontend.vulkan.Vulkan;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.frontend.vulkan.event.VulkanCmpXchg;
import com.dat3m.dartagnan.frontend.vulkan.event.VulkanRMW;
import com.dat3m.dartagnan.frontend.vulkan.event.VulkanRMWOp;
import com.dat3m.dartagnan.program.event.core.*;

import com.dat3m.dartagnan.frontend.vulkan.event.VulkanEventVisitor;

import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

import static com.dat3m.dartagnan.program.event.EventFactory.*;

public class VisitorVulkan extends Compiler.Visitor implements VulkanEventVisitor<List<Event>> {

    private static final Set<String> commonTags = Set.of(
            Vulkan.SUB_GROUP, Vulkan.WORK_GROUP,
            Vulkan.QUEUE_FAMILY, Vulkan.DEVICE,
            Vulkan.NON_PRIVATE, Vulkan.ATOM,
            Vulkan.SC0, Vulkan.SC1, Vulkan.SC2, Vulkan.SC3);

    private static final Set<String> semScTags = Set.of(
            Vulkan.SEMSC0, Vulkan.SEMSC1, Vulkan.SEMSC2, Vulkan.SEMSC3);

    private static final Set<String> loadTags = Set.of(
            Vulkan.ACQUIRE, Vulkan.VISIBLE, Vulkan.SEM_VISIBLE);

    private static final Set<String> storeTags = Set.of(
            Vulkan.RELEASE, Vulkan.AVAILABLE, Vulkan.SEM_AVAILABLE);

    private int labelIdx = 0;

    @Override
    public List<Event> visitGenericVisibleEvent(GenericVisibleEvent e) {
        return eventSequence(replaceAcqRelMemoryOrder(e));
    }

    @Override
    public List<Event> visitControlBarrier(ControlBarrier e) {
        return eventSequence(replaceAcqRelMemoryOrder(e));
    }

    @Override
    public List<Event> visitVulkanRMW(VulkanRMW e) {
        replaceAcqRelMemoryOrder(e);
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        Register dummy = funcToBeCompiled.newRegister(resultRegister.getType());
        Load load = newRMWLoadWithMo(dummy, address, Vulkan.loadMO(e.getMo()));
        RMWStore store = newRMWStoreWithMo(load, address, e.getValue(), Vulkan.storeMO(e.getMo()));
        propagateLoadTags(e, load);
        propagateStoreTags(e, store);
        return eventSequence(
                load,
                store,
                newLocal(resultRegister, dummy)
        );
    }

    @Override
    public List<Event> visitVulkanRMWOp(VulkanRMWOp e) {
        replaceAcqRelMemoryOrder(e);
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        Register dummy = funcToBeCompiled.newRegister(resultRegister.getType());
        Load load = newRMWLoadWithMo(dummy, address, Vulkan.loadMO(e.getMo()));
        RMWStore store = newRMWStoreWithMo(load, address,
                expressions.makeIntBinary(dummy, e.getOperator(), e.getOperand()), Vulkan.storeMO(e.getMo()));
        propagateLoadTags(e, load);
        propagateStoreTags(e, store);
        return eventSequence(
                load,
                store,
                newLocal(resultRegister, dummy)
        );
    }

    @Override
    public List<Event> visitVulkanCmpXchg(VulkanCmpXchg e) {
        replaceAcqRelMemoryOrder(e);
        Register resultRegister = e.getResultRegister();
        Expression address = e.getAddress();
        Expression expected = e.getExpectedValue();
        Expression value = e.getStoreValue();
        Register cmpResultRegister = funcToBeCompiled.newRegister(types.getBooleanType());
        Label casEnd = newLabel("CAS_end_" + labelIdx++);
        Load load = newRMWLoadWithMo(resultRegister, address, Vulkan.loadMO(e.getMo()));
        RMWStore store = newRMWStoreWithMo(load, address, value, Vulkan.storeMO(e.getMo()));
        Local local = newLocal(cmpResultRegister, expressions.makeEQ(resultRegister, expected));
        CondJump condJump = newJumpUnless(cmpResultRegister, casEnd);
        propagateLoadTags(e, load);
        propagateStoreTags(e, store);
        return eventSequence(
                load,
                local,
                condJump,
                store,
                casEnd
        );
    }

    private Event replaceAcqRelMemoryOrder(Event event) {
        if (event.hasTag(Vulkan.ACQ_REL)) {
            event.removeTags(Vulkan.ACQ_REL);
            event.addTags(Vulkan.ACQUIRE, Vulkan.RELEASE);
        }
        return event;
    }

    private void propagateLoadTags(Event source, Event target) {
        boolean isAcq = source.hasTag(Vulkan.ACQUIRE);
        Set<String> tags = source.getTags().stream()
                .filter(t -> commonTags.contains(t) || loadTags.contains(t) || isAcq && semScTags.contains(t))
                .collect(Collectors.toSet());
        target.addTags(tags);
    }

    private void propagateStoreTags(Event source, Event target) {
        boolean isRel = source.hasTag(Vulkan.RELEASE);
        Set<String> tags = source.getTags().stream()
                .filter(t -> commonTags.contains(t) || storeTags.contains(t) || isRel && semScTags.contains(t))
                .collect(Collectors.toSet());
        target.addTags(tags);
    }
}
