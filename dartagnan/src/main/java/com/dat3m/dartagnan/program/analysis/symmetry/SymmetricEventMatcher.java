package com.dat3m.dartagnan.program.analysis.symmetry;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.ExpressionVisitor;
import com.dat3m.dartagnan.expression.LeafExpression;
import com.dat3m.dartagnan.expression.integers.IntLiteral;
import com.dat3m.dartagnan.expression.processing.ExprTransformer;
import com.dat3m.dartagnan.program.Program;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.Thread;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.EventUser;
import com.dat3m.dartagnan.program.event.RegReader;
import com.dat3m.dartagnan.program.event.RegWriter;
import com.dat3m.dartagnan.program.event.core.Alloc;
import com.dat3m.dartagnan.program.event.core.Assert;
import com.dat3m.dartagnan.program.event.core.Assume;
import com.dat3m.dartagnan.program.event.core.CondJump;
import com.dat3m.dartagnan.program.event.core.ControlBarrier;
import com.dat3m.dartagnan.program.event.core.Dealloc;
import com.dat3m.dartagnan.program.event.core.ExecutionStatus;
import com.dat3m.dartagnan.program.event.core.GenericMemoryEvent;
import com.dat3m.dartagnan.program.event.core.GenericVisibleEvent;
import com.dat3m.dartagnan.program.event.core.IfAsJump;
import com.dat3m.dartagnan.program.event.core.InstructionBoundary;
import com.dat3m.dartagnan.program.event.core.Label;
import com.dat3m.dartagnan.program.event.core.Load;
import com.dat3m.dartagnan.program.event.core.Local;
import com.dat3m.dartagnan.program.event.core.MemoryCoreEvent;
import com.dat3m.dartagnan.program.event.core.RMWStoreExclusive;
import com.dat3m.dartagnan.program.event.core.Skip;
import com.dat3m.dartagnan.program.event.core.Store;
import com.dat3m.dartagnan.program.event.core.annotations.CodeAnnotation;
import com.dat3m.dartagnan.program.event.core.special.StateSnapshot;
import com.dat3m.dartagnan.program.event.core.threading.ThreadArgument;
import com.dat3m.dartagnan.program.event.core.threading.ThreadCreate;
import com.dat3m.dartagnan.program.event.core.threading.ThreadJoin;
import com.dat3m.dartagnan.program.event.core.threading.ThreadReturn;
import com.dat3m.dartagnan.program.event.core.threading.ThreadStart;
import com.dat3m.dartagnan.program.event.lang.svcomp.BeginAtomic;
import com.dat3m.dartagnan.program.event.lang.svcomp.EndAtomic;
import com.dat3m.dartagnan.program.memory.Memory;
import com.dat3m.dartagnan.program.memory.MemoryObject;
import com.dat3m.dartagnan.program.misc.NonDetValue;

import java.math.BigInteger;
import java.util.*;
import java.util.stream.Stream;

/*
    Condition (2) of ThreadSymmetryAnalysis: two threads have the same code if their corresponding events are equal
    up to renaming the registers, allocated objects, communication addresses, and nondeterministic values of the
    threads. Corresponding events agree on all fields that are not expressions (e.g., tags, access types, barrier
    ids, allocation flags), and they reference corresponding events of their own thread or the same events of other
    threads. Nondeterministic values shared with other threads, initial values, or the specification are not
    renamed. The threads neither create nor join threads. They allocate memory only if no heap allocation can fail,
    since whether an allocation fits into the address space depends on the layout of all objects.
 */
class SymmetricEventMatcher {

    private final Map<Thread, Expression> controlAddresses;
    private final boolean heapAllocationMayFail;
    private final Set<NonDetValue> sharedNonDetValues = new HashSet<>();

    SymmetricEventMatcher(Program program, Map<Thread, Expression> controlAddresses) {
        this.controlAddresses = controlAddresses;
        this.heapAllocationMayFail = mayHeapAllocationFail(program.getMemory());
        collectSharedNonDetValues(program);
    }

    static List<Expression> specifications(Program program) {
        return Stream.of(program.getSpecification(), program.getFilterSpecification())
                .filter(Objects::nonNull).toList();
    }

    // Nondeterministic values used by several threads, by initial values, or by the specification.
    private void collectSharedNonDetValues(Program program) {
        final Set<NonDetValue> used = new HashSet<>();
        for (Thread t : program.getThreads()) {
            for (NonDetValue v : nonDetValuesOf(t.getEvents())) {
                if (!used.add(v)) {
                    sharedNonDetValues.add(v);
                }
            }
        }
        for (MemoryObject obj : program.getMemory().getObjects()) {
            for (int offset : obj.getInitializedFields()) {
                collectNonDetValues(obj.getInitialValue(offset), sharedNonDetValues);
            }
        }
        specifications(program).forEach(spec -> collectNonDetValues(spec, sharedNonDetValues));
    }

    boolean haveSameCode(Thread t1, Thread t2) {
        final List<Event> events1 = t1.getEvents();
        final List<Event> events2 = t2.getEvents();
        final Map<Register, Register> registers = registerRenaming(events1, events2);
        if (registers == null) {
            return false;
        }
        final Map<NonDetValue, NonDetValue> nonDetValues = nonDetRenaming(t1, t2);
        if (nonDetValues == null) {
            return false;
        }
        final ExprTransformer rename = new Renaming(registers, objectRenaming(t1, t2, events1, events2), nonDetValues);
        for (int i = 0; i < events1.size(); i++) {
            final Event e1 = events1.get(i);
            final Event e2 = events2.get(i);
            if (e1 instanceof ThreadCreate || e1 instanceof ThreadJoin || e1 instanceof Alloc && heapAllocationMayFail
                    || !haveSameFields(e1, e2) || !haveCorrespondingReferences(e1, e2)
                    || !haveSameExpressions(e1, e2, rename)) {
                return false;
            }
        }
        return true;
    }

    // Over-approximates the end of the memory layout by placing all objects with their maximal padding.
    private static boolean mayHeapAllocationFail(Memory memory) {
        BigInteger end = BigInteger.ZERO;
        for (MemoryObject obj : memory.getObjects()) {
            if (!obj.hasKnownSize() || !obj.hasKnownAlignment()) {
                return true;
            }
            end = end.add(obj.getKnownSize()).add(((IntLiteral) obj.alignment()).getValue());
        }
        return !memory.getArchType().canContain(end);
    }

    // The kinds of events the matcher supports. A kind with fields that affect the semantics, other than its class,
    // tags, expressions, and references, needs a case in fieldsOf.
    private static final List<Class<? extends Event>> SUPPORTED_EVENTS = List.of(
            Load.class, Store.class, Local.class, CondJump.class, Label.class, Assume.class, Assert.class, Skip.class,
            Alloc.class, Dealloc.class, GenericMemoryEvent.class, GenericVisibleEvent.class, ExecutionStatus.class,
            RMWStoreExclusive.class, InstructionBoundary.class, StateSnapshot.class, ThreadStart.class,
            ThreadArgument.class, ThreadCreate.class, ThreadJoin.class, ThreadReturn.class, BeginAtomic.class,
            EndAtomic.class, CodeAnnotation.class);

    static boolean isSupported(Class<? extends Event> kind) {
        return SUPPORTED_EVENTS.stream().anyMatch(supported -> supported.isAssignableFrom(kind));
    }

    // Events of unsupported kinds never have the same fields.
    static boolean haveSameFields(Event e1, Event e2) {
        return isSupported(e1.getClass()) && fieldsOf(e1).equals(fieldsOf(e2));
    }

    // The fields of an event that are neither expressions nor references to other events.
    private static List<Object> fieldsOf(Event e) {
        final List<Object> fields = new ArrayList<>(Arrays.asList(e.getClass(), e.getTags(),
                e instanceof RegWriter w ? w.getResultRegister().getType() : null,
                e instanceof MemoryCoreEvent m ? m.getAccessType() : null));
        fields.addAll(switch (e) {
            case Alloc a -> List.of(a.getAllocationType(), a.isHeapAllocation(), a.doesZeroOutMemory());
            case RMWStoreExclusive s -> List.of(s.isStrong(), s.doesRequireMatchingAddresses());
            case ExecutionStatus s -> List.of(s.doesTrackDep());
            case ThreadArgument a -> List.of(a.getIndex());
            case ControlBarrier b -> Arrays.asList(b.getName(), b.getInstanceId(), b.getExecScope());
            case GenericVisibleEvent v -> Arrays.asList(v.getName());
            // Instructions must enclose the same events (an end boundary sits at the same position in both threads).
            case InstructionBoundary b -> List.of(b.getInstructionEvents().size());
            // The end of an if bounds its control dependencies.
            case IfAsJump j -> List.of(j.getEndIf().getLocalId());
            default -> List.of();
        });
        return fields;
    }

    // References within the thread must correspond, references to other threads must coincide. The creators that
    // ThreadStart and ThreadArgument reference necessarily differ; they are compared by conditions (3) and (4).
    private static boolean haveCorrespondingReferences(Event e1, Event e2) {
        if (!(e1 instanceof EventUser u1) || e1 instanceof ThreadStart || e1 instanceof ThreadArgument) {
            return true;
        }
        final List<Event> refs1 = sortedReferences(u1);
        final List<Event> refs2 = sortedReferences((EventUser) e2);
        if (refs1.size() != refs2.size()) {
            return false;
        }
        for (int i = 0; i < refs1.size(); i++) {
            final Event r1 = refs1.get(i);
            final Event r2 = refs2.get(i);
            final boolean local = r1.getThread() == e1.getThread() && r2.getThread() == e2.getThread();
            if (local ? r1.getLocalId() != r2.getLocalId() : r1 != r2) {
                return false;
            }
        }
        return true;
    }

    private static List<Event> sortedReferences(EventUser user) {
        final List<Event> refs = new ArrayList<>(user.getReferencedEvents());
        refs.sort(Comparator.comparingInt((Event e) ->
                e.getThread() == user.getThread() ? e.getLocalId() : e.getGlobalId()));
        return refs;
    }

    private static boolean haveSameExpressions(Event e1, Event e2, ExprTransformer rename) {
        if (!(e1 instanceof RegReader r1)) {
            return true;
        }
        return expressionsOf(r1).equals(expressionsOf((RegReader) e2).stream().map(e -> e.accept(rename)).toList());
    }

    private static List<Expression> expressionsOf(RegReader reader) {
        final List<Expression> exprs = new ArrayList<>();
        reader.transformExpressions(new ExpressionVisitor<Expression>() {
            @Override
            public Expression visitExpression(Expression expr) {
                exprs.add(expr);
                return expr;
            }
        });
        return exprs;
    }

    // Maps the registers written by t2 to those written at the same positions by t1, or returns null if impossible.
    private static Map<Register, Register> registerRenaming(List<Event> events1, List<Event> events2) {
        final Map<Register, Register> renaming = new HashMap<>();
        for (int i = 0; i < events1.size(); i++) {
            if (events1.get(i) instanceof RegWriter w1 && events2.get(i) instanceof RegWriter w2) {
                final Register old = renaming.putIfAbsent(w2.getResultRegister(), w1.getResultRegister());
                if (old != null && old != w1.getResultRegister()) {
                    return null;
                }
            }
        }
        return new HashSet<>(renaming.values()).size() == renaming.size() ? renaming : null;
    }

    // Maps the objects allocated by t2 and its communication address to those of t1.
    private Map<MemoryObject, MemoryObject> objectRenaming(Thread t1, Thread t2, List<Event> events1,
            List<Event> events2) {
        final Map<MemoryObject, MemoryObject> renaming = new HashMap<>();
        for (int i = 0; i < events1.size(); i++) {
            if (events1.get(i) instanceof Alloc a1 && events2.get(i) instanceof Alloc a2
                    && a1.getAllocatedObject() != null && a2.getAllocatedObject() != null) {
                renaming.put(a2.getAllocatedObject(), a1.getAllocatedObject());
            }
        }
        if (controlAddresses.get(t1) instanceof MemoryObject c1
                && controlAddresses.get(t2) instanceof MemoryObject c2) {
            renaming.put(c2, c1);
        }
        return renaming;
    }

    // Maps the nondeterministic values of t2 to those of t1 in order of first occurrence, or returns null if
    // impossible. The subsequent comparison of expressions checks that they correspond everywhere.
    private Map<NonDetValue, NonDetValue> nonDetRenaming(Thread t1, Thread t2) {
        final List<NonDetValue> nonDet1 = List.copyOf(nonDetValuesOf(t1.getEvents()));
        final List<NonDetValue> nonDet2 = List.copyOf(nonDetValuesOf(t2.getEvents()));
        if (nonDet1.size() != nonDet2.size()) {
            return null;
        }
        final Map<NonDetValue, NonDetValue> renaming = new HashMap<>();
        for (int i = 0; i < nonDet1.size(); i++) {
            final NonDetValue v1 = nonDet1.get(i);
            final NonDetValue v2 = nonDet2.get(i);
            if (!v1.getType().equals(v2.getType())
                    || v1 != v2 && (sharedNonDetValues.contains(v1) || sharedNonDetValues.contains(v2))) {
                return null;
            }
            renaming.put(v2, v1);
        }
        return renaming;
    }

    private static Set<NonDetValue> nonDetValuesOf(List<Event> events) {
        final Set<NonDetValue> nonDetValues = new LinkedHashSet<>();
        for (Event e : events) {
            if (e instanceof RegReader reader) {
                expressionsOf(reader).forEach(expr -> collectNonDetValues(expr, nonDetValues));
            }
        }
        return nonDetValues;
    }

    private static void collectNonDetValues(Expression expr, Set<NonDetValue> nonDetValues) {
        if (expr instanceof NonDetValue nonDet) {
            nonDetValues.add(nonDet);
        }
        expr.getOperands().forEach(op -> collectNonDetValues(op, nonDetValues));
    }

    private static final class Renaming extends ExprTransformer {
        private final Map<Register, Register> registers;
        private final Map<MemoryObject, MemoryObject> objects;
        private final Map<NonDetValue, NonDetValue> nonDetValues;

        private Renaming(Map<Register, Register> registers, Map<MemoryObject, MemoryObject> objects,
                Map<NonDetValue, NonDetValue> nonDetValues) {
            this.registers = registers;
            this.objects = objects;
            this.nonDetValues = nonDetValues;
        }

        @Override
        public Expression visitLeafExpression(LeafExpression expr) {
            if (expr instanceof Register reg) {
                return registers.getOrDefault(reg, reg);
            }
            if (expr instanceof MemoryObject obj) {
                return objects.getOrDefault(obj, obj);
            }
            if (expr instanceof NonDetValue nonDet) {
                return nonDetValues.getOrDefault(nonDet, nonDet);
            }
            return expr;
        }
    }
}
