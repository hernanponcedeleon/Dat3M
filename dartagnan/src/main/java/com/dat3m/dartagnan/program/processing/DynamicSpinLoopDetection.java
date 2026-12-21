package com.dat3m.dartagnan.program.processing;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.ExpressionFactory;
import com.dat3m.dartagnan.expression.type.AggregateType;
import com.dat3m.dartagnan.expression.type.TypeFactory;
import com.dat3m.dartagnan.program.Function;
import com.dat3m.dartagnan.program.Program;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.analysis.ExitImplicationAnalysis;
import com.dat3m.dartagnan.program.analysis.LiveRegistersAnalysis;
import com.dat3m.dartagnan.program.analysis.LoopAnalysis;
import com.dat3m.dartagnan.program.event.*;

import com.google.common.base.Preconditions;
import com.google.common.collect.Iterables;
import com.google.common.collect.Lists;
import com.google.common.collect.Sets;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.sosy_lab.common.configuration.Configuration;

import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/*
    This pass instruments loops that do not cause a side effect in an iteration to terminate, i.e., to avoid spinning.
    In other words, only the last loop iteration is allowed to be side-effect-free.

    Instrumentation:
        loop_header:
            __localLiveSnapshot <- ( <list of writable live registers> )  // To track local side effects
            __globalSideEffect  <- false                                  // To track global side effects
            // ---------- Loop body ----------
            ...
            __globalSideEffect <- true  // Store is a guaranteed global effect
            store(...)
            ...
            // ---------- Backjump ----------
            // Local side effect if value of any live register changed.
            __localSideEffect <- __localLiveSnapshot != ( <list of writable live registers> )
            if (!(__localSideEffect || __globalSideEffect)) goto END_OF_T ### SPINLOOP
            goto loop_header

    NOTE: "<list of writable live registers>" refers to those registers
           (1) that are live inside or after the loop
       and (2) that are potentially written to inside the loop (i.e. are not invariant).


    NOTE: This pass is required to detect termination violations involving side-effect-free spinning.

    If a loop has no written live registers and every global side effect implies an exit of the loop,
    i.e., no path on which the side effect executes reaches the back-jump (see ExitImplicationAnalysis), then every
    iteration that reaches the back-jump is side-effect-free and gets cut by the instrumentation above.
 */
public class DynamicSpinLoopDetection implements ProgramProcessor {

    private static final Logger logger = LoggerFactory.getLogger(DynamicSpinLoopDetection.class);

    public static DynamicSpinLoopDetection fromConfig(Configuration config) {
        return new DynamicSpinLoopDetection();
    }

    @Override
    public void run(Program program) {
        Preconditions.checkArgument(!program.isUnrolled(),
                "DynamicSpinLoopDetection cannot be run on already unrolled programs.");

        final LoopAnalysis loopAnalysis = LoopAnalysis.newInstance(program);
        AnalysisStats stats = new AnalysisStats(0);
        for (Function func : Iterables.concat(program.getFunctions(), program.getThreads())) {
            final List<LoopData> loops = computeLoopData(func, loopAnalysis);
            final LiveRegistersAnalysis liveRegsAna =  LiveRegistersAnalysis.forFunction(func);
            loops.forEach(loop -> this.collectSideEffects(loop, liveRegsAna));
            loops.forEach(this::instrumentLoop);
            stats = stats.add(collectStats(loops));
        }
        IdReassignment.newInstance().run(program); // Reassign ids for the instrumented code.

        logger.info("Found {} static spin loops.", stats.numStaticSpinLoops());
    }

    // ==================================================================================================
    // Internals

    private List<LoopData> computeLoopData(Function func, LoopAnalysis loopAnalysis) {
        final List<LoopAnalysis.LoopInfo> loops = loopAnalysis.getLoopsOfFunction(func);
        return loops.stream().map(LoopData::new).toList();
    }

    // We assume side effects for all writes, writing intrinsics, and non-intrinsic function calls.
    public static boolean isGlobalSideEffect(Event e) {
        return e.hasTag(Tag.WRITE) || (e instanceof CallEvent call &&
                (!call.isDirectCall()
                        || !call.getDirectCallTarget().isIntrinsic()
                        || call.getDirectCallTarget().getIntrinsicInfo().writesMemory()));
    }

    private void collectSideEffects(LoopData loop, LiveRegistersAnalysis liveRegsAna) {
        final Set<Register> writtenRegisters = new LinkedHashSet<>();
        final Set<Register> readRegisters = new LinkedHashSet<>();
        Event cur = loop.getStart();
        do {
            if (cur instanceof RegReader reader) {
                reader.getRegisterReads().stream().map(Register.Read::register).forEach(readRegisters::add);
            }
            if (cur instanceof RegWriter writer) {
                writtenRegisters.add(writer.getResultRegister());
            }
            if (isGlobalSideEffect(cur)) {
                loop.globalSideEffects.add(cur);
            }
        } while ((cur = cur.getSuccessor()) != loop.getEnd().getSuccessor());

        // Every live register that is written to is a potential local side effect.
        final Set<Register> writtenLiveRegisters = Sets.intersection(
                writtenRegisters,
                liveRegsAna.getLiveRegistersAt(loop.getStart())
        );
        loop.writtenLiveRegisters.addAll(writtenLiveRegisters);

        // Every written live register that is also read within the loop is potentially live on backjump.
        // (This is a rough approximation).
        loop.writtenLiveOnBackjumpRegisters.addAll(Sets.intersection(
                writtenLiveRegisters,
                readRegisters
        ));

        // Check if all global side effects are guaranteed to leave the loop (e.g., successful CAS).
        if (writtenLiveRegisters.isEmpty() && !loop.globalSideEffects.isEmpty()) {
            final ExitImplicationAnalysis exitImplicationAnalysis = ExitImplicationAnalysis.forLoop(loop.loopInfo);
            loop.allSideEffectsImplyExit = loop.globalSideEffects.stream()
                    .allMatch(exitImplicationAnalysis::impliesExit);
        }
    }

    private void instrumentLoop(LoopData loop) {
        final TypeFactory types = TypeFactory.getInstance();
        final ExpressionFactory expressions = ExpressionFactory.getInstance();

        final Function func = loop.loopInfo.function();
        final int loopNum = loop.loopInfo.loopNumber();

        final AggregateType liveRegsType = types.getAggregateType(Lists.transform(loop.writtenLiveRegisters, Register::getType));
        final Expression liveRegistersVector = expressions.makeConstruct(liveRegsType, loop.writtenLiveRegisters);
        final Register entryLiveStateRegister = func.newRegister("__localLiveSnapshot#" + loopNum, liveRegsType);
        final Register tempReg = func.newRegister("__possiblySideEffectless#" + loopNum, types.getBooleanType());
        final Register globalSideEffectReg = func.newRegister("__globalSideEffect#" + loopNum, types.getBooleanType());

        // ---------------- Instrumentation ----------------
        // Init tracking registers
        for (Register liveReg : loop.writtenLiveRegisters) {
            final Event initReg = func.getProgram().registersAreZeroInitialized()
                    ? EventFactory.newLocal(liveReg, expressions.makeGeneralZero(liveReg.getType()))
                    : EventFactory.newNonDetChoice(liveReg);
            loop.getStart().getFunction().getEntry().insertAfter(initReg);
        }
        loop.getStart().insertAfter(List.of(
                EventFactory.newLocal(entryLiveStateRegister, liveRegistersVector),
                EventFactory.newLocal(globalSideEffectReg, expressions.makeFalse())
        ));

        // Track global side effects
        for (Event sideEffect : loop.globalSideEffects) {
            final List<Event> updateSideEffect = new ArrayList<>();
            if (sideEffect.cfImpliesExec()) {
                updateSideEffect.add(EventFactory.newLocal(globalSideEffectReg, expressions.makeTrue()));
            } else {
                updateSideEffect.addAll(List.of(
                        EventFactory.newExecutionStatus(tempReg, sideEffect),
                        EventFactory.newLocal(globalSideEffectReg, expressions.makeOr(globalSideEffectReg, expressions.makeNot(tempReg)))
                ));

            }
            sideEffect.insertBefore(updateSideEffect);
        }

        // Check if any local or global side effects occurred. If not, spin!
        final Register localSideEffectReg = func.newRegister("__localSideEffect#" + loopNum, types.getBooleanType());
        final Expression hasSideEffect = expressions.makeOr(localSideEffectReg, globalSideEffectReg);

        final Event assignLocalSideEffectReg = EventFactory.newLocal(localSideEffectReg, expressions.makeNEQ(entryLiveStateRegister, liveRegistersVector));
        final Event assumeSideEffect = newSpinTerminator(expressions.makeNot(hasSideEffect), loop);
        loop.getEnd().insertBefore(List.of(
                assignLocalSideEffectReg,
                assumeSideEffect
        ));

        // Special snapshot event for non-termination detection
        if (!loop.writtenLiveOnBackjumpRegisters.isEmpty()) {
            loop.getEnd().insertBefore(
                    EventFactory.Special.newStateSnapshot(loop.writtenLiveOnBackjumpRegisters)
            );
        }

        // Special case: If every back-jumping iteration is side-effect-free, we can set its unrolling bound to 1.
        if (loop.isStaticSpinLoop()) {
            final Event loopBound = EventFactory.newLoopBound(expressions.makeOne(types.getIntegerType(32)));
            loop.getStart().insertBefore(loopBound);
        }
    }

    private Event newSpinTerminator(Expression guard, LoopData loop) {
        final Event terminator = EventFactory.newAbortIf(guard, Tag.SPINLOOP, Tag.NONTERMINATION, Tag.NO_CARRY_DEPS);
        terminator.copyAllMetadataFrom(loop.getStart());
        return terminator;
    }

    private AnalysisStats collectStats(List<LoopData> loops) {
        int numStaticSpinLoops = Math.toIntExact(loops.stream().filter(LoopData::isStaticSpinLoop).count());
        return new AnalysisStats(numStaticSpinLoops);
    }

    // ==================================================================================================
    // Inner data structures

    private static class LoopData {
        private final LoopAnalysis.LoopInfo loopInfo;
        private final List<Event> globalSideEffects = new ArrayList<>();
        private final List<Register> writtenLiveRegisters = new ArrayList<>();
        private final List<Register> writtenLiveOnBackjumpRegisters = new ArrayList<>();
        private boolean allSideEffectsImplyExit = false;

        // Every iteration that reaches the back jump is side-effect-free (and hence cut by the instrumentation).
        public boolean isStaticSpinLoop() {
            return writtenLiveRegisters.isEmpty() && (globalSideEffects.isEmpty() || allSideEffectsImplyExit);
        }

        private LoopData(LoopAnalysis.LoopInfo loopInfo) {
            this.loopInfo = loopInfo;
        }

        private Event getStart() { return loopInfo.iterations().getFirst().getIterationStart(); }
        private Event getEnd() { return loopInfo.iterations().getFirst().getIterationEnd(); }

        @Override
        public String toString() {
            return String.format("(%d: %s) --to--> (%d: %s)",
                    getStart().getLocalId(), getStart(), getEnd().getLocalId(), getEnd());
        }
    }

    private record AnalysisStats(int numStaticSpinLoops) {

        private AnalysisStats add(AnalysisStats stats) {
            return new AnalysisStats(this.numStaticSpinLoops + stats.numStaticSpinLoops);
        }
    }
}
