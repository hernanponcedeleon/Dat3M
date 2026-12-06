package com.dat3m.dartagnan.program.event;

import com.dat3m.dartagnan.configuration.Arch;
import com.dat3m.dartagnan.frontend.arch.ptx.PTX;
import com.dat3m.dartagnan.frontend.c.C;
import com.dat3m.dartagnan.frontend.c.opencl.OpenCL;
import com.dat3m.dartagnan.frontend.vulkan.Vulkan;

import java.util.List;
import java.util.Set;

/*
    Tags can be attached to any event.
    There are two types of tags:
        (1) Tags referencable from CAT
        (2) Tags used only internally (prefixed with a double underscore "__");
 */
public final class Tag {

    private Tag() { }

    public static final String VISIBLE          = "_";
    public static final String INIT             = "IW";
    public static final String READ             = "R";
    public static final String WRITE            = "W";
    public static final String MEMORY           = "M";
    public static final String FENCE            = "F";
    public static final String RMW              = "RMW";
    public static final String UB               = "UB"; // Used in stdlib.cat to detect undefined behavior.

    // ---------- Internally used tags (not referenced in CAT) ----------
    public static final String EXCL             = "__EXCL";
    // Marks the event that is reachable IFF a loop has not been fully unrolled.
    public static final String BOUND            = "__BOUND";
    // Marks jumps that designate an exceptional termination, typically due to assertion failures
    public static final String EXCEPTIONAL_TERMINATION = "__EXCEPTIONAL_TERMINATION";
    // Marks jumps that designate non-termination, typically spinloops and bound events
    // (and control barriers in the future)
    public static final String NONTERMINATION   = "__NONTERMINATION";
    // Marks jumps that terminate a thread due to spinning behaviour, i.e. side-effect-free loop iterations
    public static final String SPINLOOP         = "__SPINLOOP";
    // Some events should not be optimized (e.g. fake dependencies) or deleted (e.g. bounds)
    public static final String NOOPT            = "__NOOPT";
    public static final String NO_INSTRUCTION   = "__NO_INSTRUCTION";
    // Marks events that do not carry deps, either because an analysis said so
    // or because the event is internally generated and should not affect the program semantics.
    // TODO: Respect this tag when computing idd and its variants.
    public static final String NO_CARRY_DEPS    = "__NO_CARRY_DEPS";

    // =============================================================================================
    // ========================================= Spir-V ============================================
    // =============================================================================================
    public static final class Spirv {
        // Barriers
        public static final String CONTROL = "SPV_CONTROL";

        // Memory order
        public static final String RELAXED = "SPV_RELAXED";
        public static final String ACQUIRE = "SPV_ACQUIRE";
        public static final String RELEASE = "SPV_RELEASE";
        public static final String ACQ_REL = "SPV_ACQ_REL";
        public static final String SEQ_CST = "SPV_SEQ_CST";

        // Scope
        public static final String CROSS_DEVICE = "SPV_CROSS_DEVICE";
        public static final String DEVICE = "SPV_DEVICE";
        public static final String WORKGROUP = "SPV_WORKGROUP";
        public static final String SUBGROUP = "SPV_SUBGROUP";
        public static final String INVOCATION = "SPV_INVOCATION";
        public static final String QUEUE_FAMILY = "SPV_QUEUE_FAMILY";
        public static final String SHADER_CALL = "SPV_SHADER_CALL";

        // Memory access (non-atomic)
        public static final String MEM_VOLATILE = "SPV_MEM_VOLATILE";
        public static final String MEM_NONTEMPORAL = "SPV_MEM_NONTEMPORAL";
        public static final String MEM_NON_PRIVATE = "SPV_MEM_NON_PRIVATE";
        public static final String MEM_AVAILABLE = "SPV_MEM_AVAILABLE";
        public static final String MEM_VISIBLE = "SPV_MEM_VISIBLE";

        // Memory semantics (atomic)
        public static final String SEM_AVAILABLE = "SPV_SEM_AVAILABLE";
        public static final String SEM_VISIBLE = "SPV_SEM_VISIBLE";
        public static final String SEM_VOLATILE = "SPV_SEM_VOLATILE";

        // Memory semantics storage class (atomic)
        public static final String SEM_UNIFORM = "SPV_SEM_UNIFORM";
        public static final String SEM_SUBGROUP = "SPV_SEM_SUBGROUP";
        public static final String SEM_WORKGROUP = "SPV_SEM_WORKGROUP";
        public static final String SEM_CROSS_WORKGROUP = "SPV_SEM_CROSS_WORKGROUP";
        public static final String SEM_ATOMIC_COUNTER = "SPV_SEM_ATOMIC_COUNTER";
        public static final String SEM_IMAGE = "SPV_SEM_IMAGE";
        public static final String SEM_OUTPUT = "SPV_SEM_OUTPUT";

        // Storage class
        public static final String SC_UNIFORM_CONSTANT = "SPV_SC_UNIFORM_CONSTANT";
        public static final String SC_INPUT = "SPV_SC_INPUT";
        public static final String SC_UNIFORM = "SPV_SC_UNIFORM";
        public static final String SC_OUTPUT = "SPV_SC_OUTPUT";
        public static final String SC_WORKGROUP = "SPV_SC_WORKGROUP";
        public static final String SC_CROSS_WORKGROUP = "SPV_SC_CROSS_WORKGROUP";
        public static final String SC_PRIVATE = "SPV_SC_PRIVATE";
        public static final String SC_FUNCTION = "SPV_SC_FUNCTION";
        public static final String SC_GENERIC = "SPV_SC_GENERIC";
        public static final String SC_PUSH_CONSTANT = "SPV_SC_PUSH_CONSTANT";
        public static final String SC_ATOMIC_COUNTER = "SPV_SC_ATOMIC_COUNTER";
        public static final String SC_IMAGE = "SPV_SC_IMAGE";
        public static final String SC_STORAGE_BUFFER = "SPV_CS_STORAGE_BUFFER";
        public static final String SC_PHYS_STORAGE_BUFFER = "SPV_CS_PHYS_STORAGE_BUFFER";

        public static final Set<String> storageClassTags = Set.of(
                SC_UNIFORM_CONSTANT,
                SC_INPUT,
                SC_UNIFORM,
                SC_OUTPUT,
                SC_WORKGROUP,
                SC_CROSS_WORKGROUP,
                SC_PRIVATE,
                SC_FUNCTION,
                SC_GENERIC,
                SC_PUSH_CONSTANT,
                SC_STORAGE_BUFFER,
                SC_ATOMIC_COUNTER,
                SC_IMAGE,
                SC_PHYS_STORAGE_BUFFER
        );
        public static final Set<String> scopeTags = Set.of(
                INVOCATION,
                SUBGROUP,
                WORKGROUP,
                DEVICE,
                CROSS_DEVICE,
                QUEUE_FAMILY,
                SHADER_CALL
        );
        public static final Set<String> moTags = Set.of(
                RELAXED,
                ACQUIRE,
                RELEASE,
                ACQ_REL,
                SEQ_CST
        );

        public static boolean isSpirvTag(String tag) {
            return tag != null && tag.startsWith("SPV_");
        }

        public static String getStorageClassTag(Set<String> tags) {
            return filterOne("storage class", tags, storageClassTags);
        }

        public static String getScopeTag(Set<String> tags) {
            return filterOne("scope", tags, scopeTags);
        }

        public static String getMoTag(Set<String> tags) {
            return filterOne("memory order", tags, moTags);
        }

        private static String filterOne(String type, Set<String> tags, Set<String> filter) {
            List<String> filtered = tags.stream().filter(filter::contains).toList();
            if (filtered.isEmpty()) {
                throw new IllegalArgumentException("Cannot find a tag for " + type);
            }
            if (filtered.size() > 1) {
                throw new IllegalArgumentException("Multiple tags for " + type);
            }
            return filtered.getFirst();
        }

        public static String toOpenCLTag(String tag) {
            String model = "OpenCL";
            return switch (tag) {
                // Barriers
                case CONTROL -> null;

                // Memory order
                case RELAXED -> C.MO_RELAXED;
                case ACQUIRE -> C.MO_ACQUIRE;
                case RELEASE -> C.MO_RELEASE;
                case ACQ_REL -> C.MO_ACQUIRE_RELEASE;
                case SEQ_CST -> C.MO_SC;

                // Scope
                // subgroup is supported in OpenCL Kernel, but it is not mentioned in the model
                case INVOCATION -> OpenCL.WORK_ITEM;
                case WORKGROUP -> OpenCL.WORK_GROUP;
                case DEVICE -> OpenCL.DEVICE;
                case CROSS_DEVICE -> OpenCL.ALL;
                case SUBGROUP,
                     QUEUE_FAMILY,
                     SHADER_CALL -> throw new UnsupportedOperationException(
                             getErrorMsg(model, "scope", tag));

                // Memory access (non-atomic)
                case MEM_VOLATILE,
                     MEM_NONTEMPORAL -> null;
                case MEM_NON_PRIVATE,
                     MEM_AVAILABLE,
                     MEM_VISIBLE -> throw new UnsupportedOperationException(
                             getErrorMsg(model, "memory access", tag));

                // Memory semantics
                case SEM_IMAGE -> null;
                case SEM_SUBGROUP,
                     SEM_WORKGROUP -> OpenCL.LOCAL_SPACE;
                case SEM_CROSS_WORKGROUP,
                     SEM_ATOMIC_COUNTER -> OpenCL.GLOBAL_SPACE;
                case SEM_VOLATILE,
                     SEM_UNIFORM,
                     SEM_OUTPUT,
                     SEM_AVAILABLE,
                     SEM_VISIBLE -> throw new UnsupportedOperationException(
                             getErrorMsg(model, "memory semantics", tag));

                // Storage class
                case SC_GENERIC -> OpenCL.GENERIC_SPACE;
                case SC_FUNCTION,
                     SC_INPUT,
                     SC_WORKGROUP -> OpenCL.LOCAL_SPACE;
                case SC_UNIFORM_CONSTANT,
                     SC_PHYS_STORAGE_BUFFER,
                     SC_CROSS_WORKGROUP -> OpenCL.GLOBAL_SPACE;
                case SC_PUSH_CONSTANT,
                     SC_UNIFORM,
                     SC_OUTPUT,
                     SC_STORAGE_BUFFER,
                     SC_PRIVATE -> throw new UnsupportedOperationException(
                             getErrorMsg(model, "storage class", tag));

                default -> throw new IllegalArgumentException(
                        String.format("Unexpected non Spir-V tag '%s'", tag));
            };
        }

        public static String toVulkanTag(String tag) {
            String model = "Vulkan";
            return switch (tag) {
                // Control barrier
                case CONTROL -> Vulkan.CBAR;

                // Storage class
                case SC_UNIFORM_CONSTANT, SC_PUSH_CONSTANT
                        -> null; // read-only
                case SC_INPUT, SC_PRIVATE, SC_FUNCTION
                        -> null; // private
                case SC_UNIFORM, SC_STORAGE_BUFFER, SC_PHYS_STORAGE_BUFFER
                        -> Vulkan.SC0;
                case SC_WORKGROUP
                        -> Vulkan.SC1;
                case SC_IMAGE
                        -> Vulkan.SC2;
                case SC_OUTPUT
                        -> Vulkan.SC3;
                case SC_CROSS_WORKGROUP, SC_GENERIC, SC_ATOMIC_COUNTER
                        -> throw new UnsupportedOperationException(
                        getErrorMsg(model, "storage class", tag));

                // Scope
                case INVOCATION -> null;
                case SUBGROUP -> Vulkan.SUB_GROUP;
                case WORKGROUP -> Vulkan.WORK_GROUP;
                case QUEUE_FAMILY -> Vulkan.QUEUE_FAMILY;
                case DEVICE -> Vulkan.DEVICE;
                // The model does not support these scopes
                case SHADER_CALL, CROSS_DEVICE
                        -> throw new UnsupportedOperationException(
                        getErrorMsg(model, "scope", tag));

                // Memory operands (non-atomic)
                case MEM_VOLATILE, MEM_NONTEMPORAL -> null;
                case MEM_NON_PRIVATE -> Vulkan.NON_PRIVATE;
                case MEM_AVAILABLE -> Vulkan.AVAILABLE;
                case MEM_VISIBLE -> Vulkan.VISIBLE;

                // Memory semantics (memory order)
                case RELAXED -> null;
                case ACQUIRE -> Vulkan.ACQUIRE;
                case RELEASE -> Vulkan.RELEASE;
                case ACQ_REL -> Vulkan.ACQ_REL;
                case SEQ_CST -> throw new UnsupportedOperationException(
                        getErrorMsg(model, "memory order", tag));

                // Memory semantics (storage class)
                case SEM_UNIFORM -> Vulkan.SEMSC0;
                case SEM_WORKGROUP -> Vulkan.SEMSC1;
                case SEM_IMAGE -> Vulkan.SEMSC2;
                case SEM_OUTPUT -> Vulkan.SEMSC3;
                // Ignored by Vulkan but don't trigger a validation error for backward compatibility
                case SEM_SUBGROUP, SEM_CROSS_WORKGROUP, SEM_ATOMIC_COUNTER -> null;

                // Memory semantics (av-vis)
                case SEM_AVAILABLE -> Vulkan.SEM_AVAILABLE;
                case SEM_VISIBLE -> Vulkan.SEM_VISIBLE;

                // Memory semantics (volatile)
                case SEM_VOLATILE -> null;

                default -> throw new IllegalArgumentException(String.format("Unexpected non Spir-V tag '%s'", tag));
            };
        }

        private static String getErrorMsg(String memoryModel, String field, String tag) {
            return String.format("Spir-V '%s' '%s' is not supported by '%s' memory model", field, tag, memoryModel);
        }
    }

    public static String getScopeTag(Event e, Arch arch) {
        return switch (arch) {
            case PTX -> PTX.getScopeTags().stream().filter(e::hasTag).findFirst().orElse("");
            case VULKAN -> Vulkan.getScopeTags().stream().filter(e::hasTag).findFirst().orElse("");
            case OPENCL -> OpenCL.getScopeTags().stream().filter(e::hasTag).findFirst().orElse("");
            default -> throw new UnsupportedOperationException("Scope tags not implemented for architecture " + arch);
        };
    }
}