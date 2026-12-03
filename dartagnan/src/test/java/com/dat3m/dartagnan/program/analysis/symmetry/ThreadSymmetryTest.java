package com.dat3m.dartagnan.program.analysis.symmetry;

import com.dat3m.dartagnan.configuration.Arch;
import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.ExpressionFactory;
import com.dat3m.dartagnan.expression.type.IntegerType;
import com.dat3m.dartagnan.expression.type.TypeFactory;
import com.dat3m.dartagnan.frontend.utils.ProgramBuilder;
import com.dat3m.dartagnan.program.Program;
import com.dat3m.dartagnan.program.Program.SourceLanguage;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.EventFactory;
import com.dat3m.dartagnan.program.event.core.InstructionBoundary;
import com.dat3m.dartagnan.program.event.core.Load;
import com.dat3m.dartagnan.program.memory.FinalMemoryValue;
import com.dat3m.dartagnan.program.memory.MemoryObject;
import com.dat3m.dartagnan.program.processing.CoreCodeVerification;
import com.dat3m.dartagnan.task.Context;
import com.dat3m.dartagnan.task.Task;
import com.dat3m.dartagnan.task.TaskProcessor;
import com.dat3m.dartagnan.wmm.Wmm;
import org.junit.Test;
import org.sosy_lab.common.configuration.Configuration;

import java.util.EnumSet;
import java.util.List;

import static com.dat3m.dartagnan.configuration.Property.PROGRAM_SPEC;
import static com.dat3m.dartagnan.test.ResourceHelper.getRootPath;
import static com.dat3m.dartagnan.test.ResourceHelper.getTestResourcePath;
import static com.dat3m.dartagnan.test.TestHelper.parseProgram;
import static com.dat3m.dartagnan.test.TestHelper.parseWmm;
import static org.junit.Assert.assertArrayEquals;
import static org.junit.Assert.assertTrue;

public class ThreadSymmetryTest {

    @Test
    public void coreEventsAreSupported() {
        // Every event that may remain after processing must be classified by the event matcher.
        for (Class<? extends Event> kind : CoreCodeVerification.getCoreClasses()) {
            assertTrue(kind.getSimpleName(), SymmetricEventMatcher.isSupported(kind));
        }
    }

    @Test
    public void symmetricThreads() throws Exception {
        // Two workers created and joined in the same block must stay symmetric.
        assertClassSizes("miscellaneous/symmetry_positive.ll", 2);
        // Static threads with the same code are symmetric, unless the specification refers to their registers.
        assertClassSizes("miscellaneous/symmetry_litmus_positive.litmus", 2);
        assertNoSymmetry("miscellaneous/symmetry_litmus_spec.litmus");
        // Threads synchronizing at different barriers are not symmetric.
        assertNoSymmetry("miscellaneous/symmetry_barrier_id.litmus");
    }

    @Test
    public void observedNonDetValues() throws Exception {
        // Each thread stores its own nondeterministic value; the specification (or the filter) refers to thread 0's.
        for (boolean useFilter : List.of(false, true)) {
            final ExpressionFactory expressions = ExpressionFactory.getInstance();
            final IntegerType type = TypeFactory.getInstance().getByteType();
            final ProgramBuilder b = ProgramBuilder.forArch(SourceLanguage.LITMUS, Arch.C11);
            final MemoryObject x = b.newMemoryObject("x", 1);
            final Expression nonDet0 = b.newConstant(type);
            final Expression nonDet1 = b.newConstant(type);
            b.newThread(0);
            b.newThread(1);
            b.addChildWithoutSourceLoc(0, EventFactory.newStore(x, nonDet0));
            b.addChildWithoutSourceLoc(1, EventFactory.newStore(x, nonDet1));
            // Holds iff thread 0 stored last (with a value different from thread 1's).
            final Expression stores0Last = expressions.makeAnd(
                    expressions.makeEQ(new FinalMemoryValue(type, x, 0), nonDet0),
                    expressions.makeNEQ(nonDet0, nonDet1));
            if (useFilter) {
                b.setAssert(Program.SpecificationType.FORALL, expressions.makeFalse());
                b.setAssertFilter(stores0Last);
            } else {
                b.setAssert(Program.SpecificationType.FORALL, expressions.makeNot(stores0Last));
            }
            assertNoSymmetry(b.build(), Arch.C11);
        }
    }

    @Test
    public void eventFields() throws Exception {
        // Threads whose events differ only in a field that is not an expression are not symmetric.
        final List<ThreadCode> codes = List.of(ThreadSymmetryTest::exclusiveStore,
                ThreadSymmetryTest::executionStatus, ThreadSymmetryTest::instructions);
        for (ThreadCode code : codes) {
            assertClassSizes(twoThreads(code, true), Arch.C11, 2);
            assertNoSymmetry(twoThreads(code, false), Arch.C11);
        }
    }

    // The code of a thread, where 'flag' selects one of two variants of an event.
    private interface ThreadCode {
        void add(ProgramBuilder builder, int tid, boolean flag);
    }

    // Two threads running the given code, with the same variant or with different ones.
    private static Program twoThreads(ThreadCode code, boolean sameVariant) {
        final ProgramBuilder b = ProgramBuilder.forArch(SourceLanguage.LITMUS, Arch.C11);
        b.newMemoryObject("x", 4);
        b.newThread(0);
        code.add(b, 0, true);
        b.newThread(1);
        code.add(b, 1, sameVariant);
        return b.build();
    }

    // An exclusive load-store pair whose store does or does not require matching addresses.
    private static void exclusiveStore(ProgramBuilder b, int tid, boolean requiresMatchingAddresses) {
        final IntegerType type = TypeFactory.getInstance().getIntegerType(32);
        final Register r = b.getOrNewRegister(tid, "r", type);
        b.addChildWithoutSourceLoc(tid, EventFactory.newRMWLoadExclusive(r, b.getMemoryObject("x")));
        b.addChildWithoutSourceLoc(tid, EventFactory.newRMWStoreExclusive(b.getMemoryObject("x"),
                ExpressionFactory.getInstance().makeOne(type), false, requiresMatchingAddresses));
    }

    // A load and its execution status, with or without tracking dependencies.
    private static void executionStatus(ProgramBuilder b, int tid, boolean trackDependencies) {
        final Register r = b.getOrNewRegister(tid, "r", TypeFactory.getInstance().getIntegerType(32));
        final Register status = b.getOrNewRegister(tid, "s", TypeFactory.getInstance().getBooleanType());
        final Load load = EventFactory.newLoad(r, b.getMemoryObject("x"));
        b.addChildWithoutSourceLoc(tid, load);
        b.addChildWithoutSourceLoc(tid, trackDependencies
                ? EventFactory.newExecutionStatusWithDependencyTracking(status, load)
                : EventFactory.newExecutionStatus(status, load));
    }

    // Two stores in separate instructions, or in nested ones (the outer instruction encloses both stores).
    private static void instructions(ProgramBuilder b, int tid, boolean separate) {
        final Expression one = ExpressionFactory.getInstance().makeOne(TypeFactory.getInstance().getIntegerType(32));
        final InstructionBoundary outer = EventFactory.newInstructionBegin();
        final InstructionBoundary inner = EventFactory.newInstructionBegin();
        b.addChildWithoutSourceLoc(tid, outer);
        b.addChildWithoutSourceLoc(tid, EventFactory.newStore(b.getMemoryObject("x"), one));
        if (separate) {
            b.addChildWithoutSourceLoc(tid, EventFactory.newInstructionEnd(outer));
            b.addChildWithoutSourceLoc(tid, inner);
            b.addChildWithoutSourceLoc(tid, EventFactory.newStore(b.getMemoryObject("x"), one));
            b.addChildWithoutSourceLoc(tid, EventFactory.newInstructionEnd(inner));
        } else {
            b.addChildWithoutSourceLoc(tid, inner);
            b.addChildWithoutSourceLoc(tid, EventFactory.newStore(b.getMemoryObject("x"), one));
            b.addChildWithoutSourceLoc(tid, EventFactory.newInstructionEnd(inner));
            b.addChildWithoutSourceLoc(tid, EventFactory.newInstructionEnd(outer));
        }
    }

    private void assertNoSymmetry(String path) throws Exception {
        assertClassSizes(path);
    }

    private void assertNoSymmetry(Program program, Arch target) throws Exception {
        assertClassSizes(program, target);
    }

    private void assertClassSizes(String path, Integer... sizes) throws Exception {
        assertClassSizes(parseProgram(getTestResourcePath(path)), Arch.IMM, sizes);
    }

    private void assertClassSizes(Program program, Arch target, Integer... sizes) throws Exception {
        final Wmm wmm = parseWmm(getRootPath("cat/imm.cat"));
        final Task task = Task.builder()
                .withConfig(Configuration.defaultConfiguration())
                .withBound(1)
                .withTarget(target)
                .build(program, wmm, EnumSet.of(PROGRAM_SPEC));
        TaskProcessor.preprocessTask(task);
        final Context context = TaskProcessor.performStaticAnalyses(task, Context.create());
        final ThreadSymmetry symm = context.requires(ThreadSymmetry.class);
        assertArrayEquals(sizes, symm.getNonTrivialClasses().stream().map(c -> c.size()).toArray());
    }

}
