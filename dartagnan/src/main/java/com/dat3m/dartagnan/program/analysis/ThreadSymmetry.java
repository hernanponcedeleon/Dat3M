package com.dat3m.dartagnan.program.analysis;

import com.dat3m.dartagnan.configuration.ProgressModel;
import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.base.LiteralExpressionBase;
import com.dat3m.dartagnan.expression.integers.IntLiteral;
import com.dat3m.dartagnan.expression.ExpressionVisitor;
import com.dat3m.dartagnan.expression.LeafExpression;
import com.dat3m.dartagnan.expression.processing.ExprTransformer;
import com.dat3m.dartagnan.program.Program;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.ScopeHierarchy;
import com.dat3m.dartagnan.program.Thread;
import com.dat3m.dartagnan.program.analysis.alias.AliasAnalysis;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.EventUser;
import com.dat3m.dartagnan.program.event.MemoryEvent;
import com.dat3m.dartagnan.program.event.RegReader;
import com.dat3m.dartagnan.program.event.RegWriter;
import com.dat3m.dartagnan.program.event.Tag;
import com.dat3m.dartagnan.program.event.core.Alloc;
import com.dat3m.dartagnan.program.event.core.CondJump;
import com.dat3m.dartagnan.program.event.core.ControlBarrier;
import com.dat3m.dartagnan.program.event.core.ExecutionStatus;
import com.dat3m.dartagnan.program.event.core.GenericVisibleEvent;
import com.dat3m.dartagnan.program.event.core.IfAsJump;
import com.dat3m.dartagnan.program.event.core.Init;
import com.dat3m.dartagnan.program.event.core.InstructionBoundary;
import com.dat3m.dartagnan.program.event.core.Local;
import com.dat3m.dartagnan.program.event.core.MemoryCoreEvent;
import com.dat3m.dartagnan.program.event.core.RMWStoreExclusive;
import com.dat3m.dartagnan.program.event.core.Store;
import com.dat3m.dartagnan.program.event.core.threading.ThreadArgument;
import com.dat3m.dartagnan.program.event.core.threading.ThreadCreate;
import com.dat3m.dartagnan.program.event.core.threading.ThreadJoin;
import com.dat3m.dartagnan.program.event.core.threading.ThreadReturn;
import com.dat3m.dartagnan.program.event.core.threading.ThreadStart;
import com.dat3m.dartagnan.program.memory.Memory;
import com.dat3m.dartagnan.program.memory.MemoryObject;
import com.dat3m.dartagnan.program.misc.NonDetValue;
import com.dat3m.dartagnan.utils.equivalence.AbstractEquivalence;
import com.dat3m.dartagnan.utils.equivalence.EquivalenceClass;
import com.google.common.base.Preconditions;
import com.google.common.collect.Collections2;
import org.sosy_lab.common.configuration.Configuration;
import org.sosy_lab.common.configuration.InvalidConfigurationException;

import java.math.BigInteger;
import java.util.*;
import java.util.function.Function;
import java.util.stream.Collectors;
import java.util.stream.Stream;

/*
    Groups threads such that swapping any two threads of a class is a symmetry of the program.
    Two threads of the same size are symmetric if:
      (1) Scope: they belong to the same scope instances, and swapping them preserves all synchronization sets.
      (2) Code: corresponding events are equal up to renaming the registers, allocated objects, communication
          addresses, and nondeterministic values of the threads (shared ones are not renamed).
          The threads neither create nor join threads.
          They allocate memory only if no heap allocation can fail, since whether an allocation fits into the
          address space depends on the layout of all objects.
      (3) Arguments: corresponding ThreadArguments receive the same expression from the same creating thread,
          and no register of that expression is written between both creations.
      (4) Lifecycle: only the creator creates, joins, or accesses the communication addresses of the threads.
          Its i-th such events for both threads are equal and executed together (no jump enters or leaves the
          code between them), and the events between them are of the same phase (spawning or joining) or private
          to the creator.
      (5) Return values: the threads always return the same constant (or nothing).
      (6) Data: every memory event of another thread may access the data of both threads symmetrically, i.e., it
          may alias the i-th memory event of one thread iff it may alias the i-th memory event of the other.
      (7) Progress: the progress model does not favor threads with lower ids.
      (8) Specification: the specification (and the filter) refer to none of their registers.
    We assume that the program does not depend on the relative order of the addresses of objects allocated by
    the two threads (e.g., by comparing them with "<").
 */
public class ThreadSymmetry extends AbstractEquivalence<Thread> {

    private final Program program;
    private final Map<Thread, List<Event>> thread2Events = new HashMap<>();
    private final Map<Event, Integer> event2IdMap = new HashMap<>();
    private final AliasAnalysis alias;
    private final Map<Thread, Expression> controlAddresses = new HashMap<>();
    private final Map<MemoryCoreEvent, Boolean> privacy = new HashMap<>();
    private final Set<Thread> observedThreads = new HashSet<>();
    private final boolean idDependentProgress;
    private final boolean heapAllocationMayFail;
    private final Set<NonDetValue> sharedNonDetValues = new HashSet<>();

    private ThreadSymmetry(Program program, ProgressModel.Hierarchy progress, AliasAnalysis alias) {
        this.program = program;
        this.alias = alias;
        this.idDependentProgress = progress.dependsOnThreadIds();
        this.heapAllocationMayFail = mayHeapAllocationFail(program.getMemory());
        specifications().forEach(spec -> spec.getRegs().forEach(r -> observedThreads.add(r.getThread())));
        collectSharedNonDetValues();
        for (Thread t : program.getThreads()) {
            if (!t.getSpawningEvents().isEmpty()) {
                controlAddresses.put(t, t.getSpawningEvents().getFirst().getAddress());
            }
        }
        createEquivalenceClasses();
        createSymmetryMappings();
    }

    public static ThreadSymmetry fromConfig(Program program, ProgressModel.Hierarchy progress, AliasAnalysis alias,
            Configuration config) throws InvalidConfigurationException {
        return new ThreadSymmetry(program, progress, alias);
    }

    // ================= Private methods ===================

    // Nondeterministic values used by several threads, by initial values, or by the specification.
    private void collectSharedNonDetValues() {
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
        specifications().forEach(spec -> collectNonDetValues(spec, sharedNonDetValues));
    }

    private List<Expression> specifications() {
        return Stream.of(program.getSpecification(), program.getFilterSpecification())
                .filter(Objects::nonNull).toList();
    }

    // Candidates must have the same size. A candidate joins the first class whose representative (its first thread)
    // it can be swapped with. These transpositions generate all permutations of the class.
    private void createEquivalenceClasses() {
        final Map<Integer, List<EqClass>> candidateClasses = new HashMap<>();
        final List<Thread> threads = new ArrayList<>(program.getThreads());
        threads.sort(Comparator.comparingInt(Thread::getId));
        for (Thread thread : threads) {
            final List<EqClass> candidates = candidateClasses.computeIfAbsent(thread.getEvents().size(),
                    _ -> new ArrayList<>());
            candidates.stream().filter(c -> isProgramSymmetry(c.getRepresentative(), thread)).findFirst()
                    .orElseGet(() -> {
                        final EqClass eqClass = new EqClass();
                        candidates.add(eqClass);
                        return eqClass;
                    })
                    .addInternal(thread);
        }
    }

    private void createSymmetryMappings() {
        for (Thread thread : program.getThreads()) {
            final List<Event> threadEvents = thread.getEvents();
            thread2Events.put(thread, threadEvents);
            for (int i = 0; i < threadEvents.size(); i++) {
                event2IdMap.put(threadEvents.get(i), i);
            }
        }
    }

    // ================= Public methods ===================

    public Event map(Event source, Thread targetThread) {
        Preconditions.checkArgument(areEquivalent(source.getThread(), targetThread),
                "Target thread is not symmetric with source thread.");
        return thread2Events.get(targetThread).get(event2IdMap.get(source));
    }

    public Function<Event, Event> createEventPermutation(List<Thread> origPerm, List<Thread> targetPerm) {
        Preconditions.checkArgument(origPerm.size() == targetPerm.size(),
                "Target permutation has different size to original permutation.");
        if (origPerm.equals(targetPerm)) {
            return Function.identity();
        }

        return e -> {
            int index = origPerm.indexOf(e.getThread());
            return index < 0 ? e : map(e, targetPerm.get(index));
        };
    }

    public Function<Event, Event> createEventTransposition(Thread t1, Thread t2) {
        if (!areEquivalent(t1, t2)) {
            return Function.identity();
        }

        return e -> {
            Thread t = e.getThread();
            return (t == t1) ? map(e, t2) :
                    (t == t2) ? map(e, t1) : e;
        };
    }

    public List<Function<Event, Event>> createAllEventPermutations(EquivalenceClass<Thread> eqClass) {
        Preconditions.checkArgument(eqClass.getEquivalence() == this,
                "<eqClass> is not a symmetry class of this symmetry equivalence.");

        final List<Thread> symmThreads = new ArrayList<>(eqClass);
        symmThreads.sort(Comparator.comparingInt(Thread::getId));
        return Collections2.permutations(symmThreads).stream()
                .map(perm -> createEventPermutation(symmThreads, perm))
                .collect(Collectors.toList());
    }

    // ================= Symmetry checks ===================

    private boolean isProgramSymmetry(Thread t1, Thread t2) {
        return !idDependentProgress && !observedThreads.contains(t1) && !observedThreads.contains(t2)
                && haveSameScope(t1, t2) && haveSameCode(t1, t2) && haveSameArguments(t1, t2)
                && haveSymmetricLifecycle(t1, t2) && returnSameConstant(t1) && haveSymmetricData(t1, t2);
    }

    // ----------------------------------------------------------------------------------------------------------------
    // (1) Scope

    // Swapping threads of the same scope instances preserves which threads can synchronize at which scope.
    private boolean haveSameScope(Thread t1, Thread t2) {
        if (t1.hasScope() != t2.hasScope() || t1.hasSyncSet() != t2.hasSyncSet()) {
            return false;
        }
        if (t1.hasScope()) {
            final ScopeHierarchy s1 = t1.getScopeHierarchy();
            final ScopeHierarchy s2 = t2.getScopeHierarchy();
            if (!s1.getScopes().equals(s2.getScopes())
                    || s1.getScopes().stream().anyMatch(s -> s1.getScopeId(s) != s2.getScopeId(s))) {
                return false;
            }
        }
        return program.getThreads().stream().filter(Thread::hasSyncSet)
                .allMatch(t -> swap(t.getSyncSet(), t1, t2).equals(t == t1 ? t2.getSyncSet()
                        : t == t2 ? t1.getSyncSet() : t.getSyncSet()));
    }

    private static Set<Thread> swap(Set<Thread> threads, Thread t1, Thread t2) {
        final Set<Thread> swapped = new HashSet<>();
        threads.forEach(t -> swapped.add(t == t1 ? t2 : t == t2 ? t1 : t));
        return swapped;
    }

    // ----------------------------------------------------------------------------------------------------------------
    // (2) Code

    private boolean haveSameCode(Thread t1, Thread t2) {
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
                    || !haveSameShape(e1, e2) || !haveSameExpressions(e1, e2, rename)) {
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

    private static boolean haveSameShape(Event e1, Event e2) {
        return fieldsOf(e1).equals(fieldsOf(e2)) && haveCorrespondingReferences(e1, e2);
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

    // References within the thread must correspond, references to other threads must coincide.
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

    // ----------------------------------------------------------------------------------------------------------------
    // (3) Arguments

    private boolean haveSameArguments(Thread t1, Thread t2) {
        final ThreadCreate c1 = t1.getEntry().getCreator();
        final ThreadCreate c2 = t2.getEntry().getCreator();
        if (c1 == null || c2 == null || c1.getThread() != c2.getThread()) {
            return c1 == null && c2 == null;
        }
        final List<Expression> args1 = c1.getArguments();
        final List<Expression> args2 = c2.getArguments();
        if (args1.size() != args2.size()) {
            return false;
        }
        for (int i = 0; i < args1.size(); i++) {
            if (!args1.get(i).equals(args2.get(i)) || isWrittenBetween(args1.get(i).getRegs(), c1, c2)) {
                return false;
            }
        }
        return true;
    }

    private static boolean isWrittenBetween(Set<Register> regs, Event a, Event b) {
        return eventsBetween(a, b).stream()
                .anyMatch(e -> e instanceof RegWriter w && regs.contains(w.getResultRegister()));
    }

    // The events strictly between two events of the same function, in program order.
    private static List<Event> eventsBetween(Event a, Event b) {
        final Event from = a.getGlobalId() < b.getGlobalId() ? a : b;
        final Event to = from == a ? b : a;
        final List<Event> between = new ArrayList<>();
        for (Event e = from.getSuccessor(); e != null && e != to; e = e.getSuccessor()) {
            between.add(e);
        }
        return between;
    }

    // ----------------------------------------------------------------------------------------------------------------
    // (4) Lifecycle

    private boolean haveSymmetricLifecycle(Thread t1, Thread t2) {
        final ThreadCreate create = t1.getEntry().getCreator();
        final Thread creator = create == null ? null : create.getThread();
        if (program.getThreads().stream().anyMatch(other -> other != creator && other != t1 && other != t2
                && other.getEvents().stream()
                        .anyMatch(e -> !(e instanceof Init) && (isLifecycleOf(e, t1) || isLifecycleOf(e, t2))))) {
            return false;
        }
        if (creator == null) {
            return true;
        }
        final List<Event> lifecycle1 = creator.getEvents().stream().filter(e -> isLifecycleOf(e, t1)).toList();
        final List<Event> lifecycle2 = creator.getEvents().stream().filter(e -> isLifecycleOf(e, t2)).toList();
        if (lifecycle1.size() != lifecycle2.size()) {
            return false;
        }
        for (int i = 0; i < lifecycle1.size(); i++) {
            final Event e1 = lifecycle1.get(i);
            final Event e2 = lifecycle2.get(i);
            // No jump enters or leaves the code between both events, so they are executed together. A ThreadJoin is
            // guarded by the thread's state, read by the preceding (paired) access to its communication address.
            final Set<Event> between = new HashSet<>(eventsBetween(e1, e2));
            if (!fieldsOf(e1).equals(fieldsOf(e2)) || !between.stream().allMatch(e -> isNeutral(e, isSpawning(e1)))
                    || !(e1 instanceof ThreadJoin) && creator.getEvents(CondJump.class).stream()
                            .anyMatch(j -> between.contains(j) != between.contains(j.getLabel()))) {
                return false;
            }
        }
        return true;
    }

    // Events between corresponding lifecycle events of the two threads must not let the creator or any other thread
    // observe their order: they belong to the same lifecycle phase (spawning or joining) or are private.
    private boolean isNeutral(Event e, boolean spawning) {
        if (isLifecycle(e)) {
            return isSpawning(e) == spawning;
        }
        if (e instanceof MemoryEvent) {
            return e instanceof MemoryCoreEvent m && isPrivate(m);
        }
        return true;
    }

    private boolean isLifecycleOf(Event e, Thread t) {
        return switch (e) {
            case ThreadCreate c -> c.getSpawnedThread() == t;
            case ThreadJoin j -> j.getJoinThread() == t;
            case MemoryCoreEvent m -> m.getAddress().equals(controlAddresses.get(t));
            default -> false;
        };
    }

    private boolean isLifecycle(Event e) {
        return switch (e) {
            case ThreadCreate _, ThreadJoin _ -> true;
            case MemoryCoreEvent m -> controlAddresses.containsValue(m.getAddress());
            default -> false;
        };
    }

    private static boolean isSpawning(Event e) {
        return e instanceof ThreadCreate || e instanceof Store && !e.hasTag(Tag.RMW);
    }

    private boolean isPrivate(MemoryCoreEvent m) {
        return privacy.computeIfAbsent(m, _ -> program.getThreadEvents(MemoryCoreEvent.class).stream()
                .noneMatch(e -> e.getThread() != m.getThread() && !(e instanceof Init) && alias.mayAlias(m, e)));
    }

    // ----------------------------------------------------------------------------------------------------------------
    // (5) Return values

    // The threads always return the same constant (or nothing), so joining them yields the same values.
    private static boolean returnSameConstant(Thread t) {
        final List<Expression> returned = new ArrayList<>();
        for (ThreadReturn ret : t.getEvents(ThreadReturn.class)) {
            switch (ret.getValue().orElse(null)) {
                case null -> { }
                case Register reg -> {
                    // The returned register must only be assigned (constants, checked below).
                    final List<RegWriter> writers = t.getEvents(RegWriter.class).stream()
                            .filter(w -> w.getResultRegister() == reg).toList();
                    if (writers.isEmpty() || !writers.stream().allMatch(w -> w instanceof Local)) {
                        return false;
                    }
                    writers.forEach(w -> returned.add(((Local) w).getExpr()));
                }
                case Expression value -> returned.add(value);
            }
        }
        return returned.stream().allMatch(LiteralExpressionBase.class::isInstance)
                && new HashSet<>(returned).size() <= 1;
    }

    // ----------------------------------------------------------------------------------------------------------------
    // (6) Data

    // Every memory event of another thread may access the data of both threads symmetrically.
    private boolean haveSymmetricData(Thread t1, Thread t2) {
        final List<MemoryCoreEvent> data1 = dataEvents(t1);
        final List<MemoryCoreEvent> data2 = dataEvents(t2);
        if (data1.size() != data2.size()) {
            return false;
        }
        for (MemoryCoreEvent m : program.getThreadEvents(MemoryCoreEvent.class)) {
            if (m.getThread() == t1 || m.getThread() == t2 || isLifecycle(m) || isInitOfObjectOf(m, t1, t2)) {
                continue;
            }
            for (int i = 0; i < data1.size(); i++) {
                if (alias.mayAlias(m, data1.get(i)) != alias.mayAlias(m, data2.get(i))) {
                    return false;
                }
            }
        }
        return true;
    }

    // Objects allocated by one of the threads are mapped to the corresponding object of the other thread,
    // and so are their (identical) initializations.
    private static boolean isInitOfObjectOf(MemoryCoreEvent m, Thread t1, Thread t2) {
        if (m instanceof Init init && init.getBase().isDynamicallyAllocated()) {
            final Thread owner = init.getBase().getAllocationSite().getThread();
            return owner == t1 || owner == t2;
        }
        return false;
    }

    private List<MemoryCoreEvent> dataEvents(Thread t) {
        final Expression control = controlAddresses.get(t);
        return t.getEvents(MemoryCoreEvent.class).stream()
                .filter(e -> !e.getAddress().equals(control))
                .toList();
    }
}
