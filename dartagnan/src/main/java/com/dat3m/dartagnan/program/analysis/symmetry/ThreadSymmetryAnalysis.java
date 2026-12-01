package com.dat3m.dartagnan.program.analysis.symmetry;

import com.dat3m.dartagnan.configuration.ProgressModel;
import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.base.LiteralExpressionBase;
import com.dat3m.dartagnan.program.Program;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.ScopeHierarchy;
import com.dat3m.dartagnan.program.Thread;
import com.dat3m.dartagnan.program.analysis.alias.AliasAnalysis;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.MemoryEvent;
import com.dat3m.dartagnan.program.event.RegWriter;
import com.dat3m.dartagnan.program.event.Tag;
import com.dat3m.dartagnan.program.event.core.CondJump;
import com.dat3m.dartagnan.program.event.core.Init;
import com.dat3m.dartagnan.program.event.core.Local;
import com.dat3m.dartagnan.program.event.core.MemoryCoreEvent;
import com.dat3m.dartagnan.program.event.core.Store;
import com.dat3m.dartagnan.program.event.core.threading.ThreadCreate;
import com.dat3m.dartagnan.program.event.core.threading.ThreadJoin;
import com.dat3m.dartagnan.program.event.core.threading.ThreadReturn;

import java.util.*;

/*
    Groups threads such that swapping any two threads of a group is a symmetry of the program.
    Two threads of the same size are symmetric if:
      (1) Scope: they belong to the same scope instances, and swapping them preserves all synchronization sets.
      (2) Code: corresponding events are equal up to renaming the registers, allocated objects, communication
          addresses, and nondeterministic values of the threads (see SymmetricEventMatcher).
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
class ThreadSymmetryAnalysis {

    private final Program program;
    private final AliasAnalysis alias;
    private final SymmetricEventMatcher matcher;
    private final Map<Thread, Expression> controlAddresses = new HashMap<>();
    private final Map<MemoryCoreEvent, Boolean> privacy = new HashMap<>();
    private final Set<Thread> observedThreads = new HashSet<>();
    private final boolean idDependentProgress;

    ThreadSymmetryAnalysis(Program program, ProgressModel.Hierarchy progress, AliasAnalysis alias) {
        this.program = program;
        this.alias = alias;
        this.idDependentProgress = progress.dependsOnThreadIds();
        SymmetricEventMatcher.specifications(program)
                .forEach(spec -> spec.getRegs().forEach(r -> observedThreads.add(r.getThread())));
        for (Thread t : program.getThreads()) {
            if (!t.getSpawningEvents().isEmpty()) {
                controlAddresses.put(t, t.getSpawningEvents().getFirst().getAddress());
            }
        }
        this.matcher = new SymmetricEventMatcher(program, controlAddresses);
    }

    // The groups of symmetric threads (including singletons), ordered by their first thread. Candidates must have the
    // same size. A candidate joins the first group whose first thread it can be swapped with. These transpositions
    // generate all permutations of the group.
    List<List<Thread>> computeClasses() {
        final Map<Integer, List<List<Thread>>> candidateClasses = new HashMap<>();
        final List<Thread> threads = new ArrayList<>(program.getThreads());
        threads.sort(Comparator.comparingInt(Thread::getId));
        for (Thread thread : threads) {
            final List<List<Thread>> candidates = candidateClasses.computeIfAbsent(thread.getEvents().size(),
                    _ -> new ArrayList<>());
            candidates.stream().filter(c -> isProgramSymmetry(c.getFirst(), thread)).findFirst()
                    .orElseGet(() -> {
                        final List<Thread> symmetricThreads = new ArrayList<>();
                        candidates.add(symmetricThreads);
                        return symmetricThreads;
                    })
                    .add(thread);
        }
        return candidateClasses.values().stream().flatMap(List::stream)
                .sorted(Comparator.comparingInt(c -> c.getFirst().getId())).toList();
    }

    // ================= Symmetry checks ===================

    private boolean isProgramSymmetry(Thread t1, Thread t2) {
        return !idDependentProgress && !observedThreads.contains(t1) && !observedThreads.contains(t2)
                && haveSameScope(t1, t2) && matcher.haveSameCode(t1, t2) && haveSameArguments(t1, t2)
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
    // (2) Code: see SymmetricEventMatcher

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
            if (!SymmetricEventMatcher.haveSameFields(e1, e2)
                    || !between.stream().allMatch(e -> isNeutral(e, isSpawning(e1)))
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
