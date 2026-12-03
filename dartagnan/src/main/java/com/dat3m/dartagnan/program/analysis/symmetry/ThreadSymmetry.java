package com.dat3m.dartagnan.program.analysis.symmetry;

import com.dat3m.dartagnan.configuration.ProgressModel;
import com.dat3m.dartagnan.program.Program;
import com.dat3m.dartagnan.program.Thread;
import com.dat3m.dartagnan.program.analysis.alias.AliasAnalysis;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.utils.equivalence.AbstractEquivalence;
import com.google.common.base.Preconditions;

import java.util.*;
import java.util.function.Function;

/*
    Classes of symmetric threads, i.e., swapping any two threads of a class is a symmetry of the program (see
    ThreadSymmetryAnalysis), and the mappings between the corresponding events of symmetric threads.
 */
public class ThreadSymmetry extends AbstractEquivalence<Thread> {

    private final Map<Thread, List<Event>> thread2Events = new HashMap<>();
    private final Map<Event, Integer> event2IdMap = new HashMap<>();

    private ThreadSymmetry(Program program, List<List<Thread>> classes) {
        for (List<Thread> threads : classes) {
            final EqClass eqClass = new EqClass();
            threads.forEach(eqClass::addInternal);
        }
        for (Thread thread : program.getThreads()) {
            final List<Event> threadEvents = thread.getEvents();
            thread2Events.put(thread, threadEvents);
            for (int i = 0; i < threadEvents.size(); i++) {
                event2IdMap.put(threadEvents.get(i), i);
            }
        }
    }

    public static ThreadSymmetry of(Program program, ProgressModel.Hierarchy progress, AliasAnalysis alias) {
        return new ThreadSymmetry(program, new ThreadSymmetryAnalysis(program, progress, alias).computeClasses());
    }

    public Event map(Event source, Thread targetThread) {
        Preconditions.checkArgument(areEquivalent(source.getThread(), targetThread),
                "Target thread is not symmetric with source thread.");
        return thread2Events.get(targetThread).get(event2IdMap.get(source));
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
}
