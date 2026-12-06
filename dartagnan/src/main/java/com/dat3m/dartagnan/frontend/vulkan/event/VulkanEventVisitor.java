package com.dat3m.dartagnan.frontend.vulkan.event;

import com.dat3m.dartagnan.program.event.EventVisitor;

public interface VulkanEventVisitor<T> extends EventVisitor<T> {

    default T visitVulkanRMW(VulkanRMW e) { return visitLanguageEvent(e); }
    default T visitVulkanRMWOp(VulkanRMWOp e) { return visitLanguageEvent(e); }
    default T visitVulkanCmpXchg(VulkanCmpXchg e) { return visitLanguageEvent(e); }
}
