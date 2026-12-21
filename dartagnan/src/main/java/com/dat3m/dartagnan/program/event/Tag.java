package com.dat3m.dartagnan.program.event;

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
    // =========================================== SVCOMP ==========================================
    // =============================================================================================

    public static final class Svcomp {
        private Svcomp() { }

        // Markers of atomic blocks (__VERIFIER_atomic_begin/end and __VERIFIER_atomic_* functions).
        // Their semantics is defined by the memory model.
        public static final String BEGIN_ATOMIC     = "BEGIN_ATOMIC";
        public static final String END_ATOMIC       = "END_ATOMIC";
    }
}
