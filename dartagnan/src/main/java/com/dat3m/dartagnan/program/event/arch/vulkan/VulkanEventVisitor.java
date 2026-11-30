package com.dat3m.dartagnan.program.event.arch.vulkan;

import com.dat3m.dartagnan.program.event.EventVisitor;

// Visitor for Vulkan instructions.
// Events whose method is not overridden are visited by EventVisitor.visitLanguageEvent.
public interface VulkanEventVisitor<T> extends EventVisitor<T> {

    default T visitVulkanRMW(VulkanRMW e) { return visitLanguageEvent(e); }
    default T visitVulkanRMWOp(VulkanRMWOp e) { return visitLanguageEvent(e); }
    default T visitVulkanCmpXchg(VulkanCmpXchg e) { return visitLanguageEvent(e); }
}
