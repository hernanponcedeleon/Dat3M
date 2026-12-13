package com.dat3m.dartagnan.program;

import com.dat3m.dartagnan.configuration.Arch;
import com.dat3m.dartagnan.frontend.arch.ptx.PTX;
import com.dat3m.dartagnan.frontend.c.opencl.OpenCL;
import com.dat3m.dartagnan.frontend.vulkan.Vulkan;
import com.dat3m.dartagnan.program.event.Event;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

public class ScopeHierarchy {

    // There is a hierarchy of scopes, the order of keys
    // is important, thus we use a LinkedHashMap
    protected final Map<String, Integer> scopeIds = new LinkedHashMap<>();

    private ScopeHierarchy() {}

    public static ScopeHierarchy ScopeHierarchyForVulkan(int queueFamily, int workGroup, int subGroup) {
        ScopeHierarchy scopeHierarchy = new ScopeHierarchy();
        scopeHierarchy.scopeIds.put(Vulkan.DEVICE, 0);
        scopeHierarchy.scopeIds.put(Vulkan.QUEUE_FAMILY, queueFamily);
        scopeHierarchy.scopeIds.put(Vulkan.WORK_GROUP, workGroup);
        scopeHierarchy.scopeIds.put(Vulkan.SUB_GROUP, subGroup);
        return scopeHierarchy;
    }

    public static ScopeHierarchy ScopeHierarchyForPTX(int gpu, int cta) {
        ScopeHierarchy scopeHierarchy = new ScopeHierarchy();
        scopeHierarchy.scopeIds.put(PTX.SYS, 0);
        scopeHierarchy.scopeIds.put(PTX.GPU, gpu);
        scopeHierarchy.scopeIds.put(PTX.CTA, cta);
        return scopeHierarchy;
    }

    public static ScopeHierarchy ScopeHierarchyForOpenCL(int dev, int wg, int sg) {
        ScopeHierarchy scopeHierarchy = new ScopeHierarchy();
        scopeHierarchy.scopeIds.put(OpenCL.ALL, 0);
        scopeHierarchy.scopeIds.put(OpenCL.DEVICE, dev);
        scopeHierarchy.scopeIds.put(OpenCL.WORK_GROUP, wg);
        scopeHierarchy.scopeIds.put(OpenCL.SUB_GROUP, sg);
        return scopeHierarchy;
    }

    // The scope tag of the event in the given architecture, or "" if it has none.
    public static String getScopeTag(Event e, Arch arch) {
        return switch (arch) {
            case PTX -> PTX.getScopeTags().stream().filter(e::hasTag).findFirst().orElse("");
            case VULKAN -> Vulkan.getScopeTags().stream().filter(e::hasTag).findFirst().orElse("");
            case OPENCL -> OpenCL.getScopeTags().stream().filter(e::hasTag).findFirst().orElse("");
            default -> throw new UnsupportedOperationException("Scope tags not implemented for architecture " + arch);
        };
    }

    public List<String> getScopes() {
        return new ArrayList<>(scopeIds.keySet());
    }

    public int getScopeId(String scope) {
        return scopeIds.getOrDefault(scope, -1);
    }

    // For any scope higher than the given one, we check both threads have the same scope id.
    public boolean canSyncAtScope(ScopeHierarchy other, String scope) {
        if (!this.getScopes().contains(scope)) {
            return false;
        }

        List<String> scopes = this.getScopes();
        int validIndex = scopes.indexOf(scope);
        // scopes(0) is highest in hierarchy
        // i = 0 is global, every thread will always have the same id, so start from i = 1
        for (int i = 1; i <= validIndex; i++) {
            if (!atSameScopeId(other, scopes.get(i))) {
                return false;
            }
        }
        return true;
    }

    private boolean atSameScopeId(ScopeHierarchy other, String scope) {
        int thisId = this.getScopeId(scope);
        int otherId = other.getScopeId(scope);
        return (thisId == otherId && thisId != -1);
    }

    @Override
    public String toString() {
        return scopeIds.entrySet().stream()
                .map(entry -> entry.getKey() + ":" + entry.getValue())
                .collect(Collectors.joining(",", "[", "]"));
    }
}
