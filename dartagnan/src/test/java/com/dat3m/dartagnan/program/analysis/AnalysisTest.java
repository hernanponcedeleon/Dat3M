package com.dat3m.dartagnan.program.analysis;

import com.dat3m.dartagnan.configuration.Alias;
import com.dat3m.dartagnan.configuration.Arch;
import com.dat3m.dartagnan.configuration.ProgressModel;
import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.ExpressionFactory;
import com.dat3m.dartagnan.expression.type.IntegerType;
import com.dat3m.dartagnan.expression.type.TypeFactory;
import com.dat3m.dartagnan.frontend.utils.ProgramBuilder;
import com.dat3m.dartagnan.program.Program.SourceLanguage;
import com.dat3m.dartagnan.program.Program;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.analysis.alias.AliasAnalysis;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.EventFactory;
import com.dat3m.dartagnan.program.event.RegReader;
import com.dat3m.dartagnan.program.event.core.*;
import com.dat3m.dartagnan.program.event.functions.Return;
import com.dat3m.dartagnan.program.memory.FinalMemoryValue;
import com.dat3m.dartagnan.program.memory.Memory;
import com.dat3m.dartagnan.program.memory.MemoryObject;
import com.dat3m.dartagnan.program.processing.LoopUnrolling;
import com.dat3m.dartagnan.program.processing.MemoryAllocation;
import com.dat3m.dartagnan.program.processing.ProcessingManager;
import com.dat3m.dartagnan.program.processing.ThreadCreation;
import com.dat3m.dartagnan.program.processing.compilation.Compilation;
import com.dat3m.dartagnan.task.Context;
import com.dat3m.dartagnan.task.Task;
import com.dat3m.dartagnan.task.TaskProcessor;
import com.dat3m.dartagnan.wmm.Relation;
import com.dat3m.dartagnan.wmm.Wmm;
import com.dat3m.dartagnan.wmm.analysis.RelationAnalysis;
import com.dat3m.dartagnan.wmm.axiom.Emptiness;
import com.dat3m.dartagnan.wmm.definition.Composition;
import com.dat3m.dartagnan.wmm.definition.Intersection;
import com.dat3m.dartagnan.wmm.utils.Tuple;
import org.junit.Test;
import org.sosy_lab.common.configuration.Configuration;
import org.sosy_lab.common.configuration.InvalidConfigurationException;

import java.nio.file.Path;
import java.util.ArrayList;
import java.util.EnumSet;
import java.util.LinkedList;
import java.util.List;

import static com.dat3m.dartagnan.configuration.Alias.*;
import static com.dat3m.dartagnan.configuration.OptionNames.*;
import static com.dat3m.dartagnan.configuration.Property.PROGRAM_SPEC;
import static com.dat3m.dartagnan.program.event.EventFactory.*;
import static com.dat3m.dartagnan.test.ResourceHelper.getRootPath;
import static com.dat3m.dartagnan.test.ResourceHelper.getTestResourcePath;
import static com.dat3m.dartagnan.test.TestHelper.parseProgram;
import static com.dat3m.dartagnan.test.TestHelper.parseWmm;
import static com.dat3m.dartagnan.wmm.RelationNameRepository.*;
import static org.junit.Assert.*;

public class AnalysisTest {

    private enum Result {NONE, MAY, MUST}

    private static final Result NONE = Result.NONE;
    private static final Result MAY = Result.MAY;
    private static final Result MUST = Result.MUST;

    private static final TypeFactory types = TypeFactory.getInstance();
    private static final ExpressionFactory expressions = ExpressionFactory.getInstance();

    @Test
    public void branchEquivalenceIsSymmetricOnUnreachableCode() throws InvalidConfigurationException {
        final ProgramBuilder b = ProgramBuilder.forLanguage(SourceLanguage.LITMUS);
        b.newThread(0);
        final Label skip = b.getOrCreateLabel(0, "skip");
        b.addChildWithoutSourceLoc(0, newGoto(skip));
        b.addChildWithoutSourceLoc(0, newGoto(skip)); // unreachable
        b.addChildWithoutSourceLoc(0, skip);

        final Configuration config = Configuration.defaultConfiguration();
        final Program program = b.build();
        Compilation.newInstance().run(program);
        LoopUnrolling.newInstance().run(program);
        ThreadCreation.fromConfig(config).run(program);
        final BranchEquivalence branchEquivalence = BranchEquivalence.fromConfig(program, config);
        checkExclusiveSymmetry(branchEquivalence, program.getThreadEvents());
    }

    private void checkExclusiveSymmetry(BranchEquivalence be, List<Event> events) {
        final var mismatch = new ArrayList<Tuple>();
        for (int i0 = 0; i0 < events.size(); i0++) {
            final Event e0 = events.get(i0);
            for (int i1 = i0; i1 < events.size(); i1++) {
                final Event e1 = events.get(i1);
                if (be.areMutuallyExclusive(e0, e1) != be.areMutuallyExclusive(e1, e0)) {
                    mismatch.add(new Tuple(e0, e1));
                }
            }
        }
        assertTrue(mismatch.isEmpty());
    }

    @Test
    public void impliedInits() throws InvalidConfigurationException {
        final ProgressModel.Hierarchy progressModel = ProgressModel.uniform(ProgressModel.FAIR);
        final ProgramBuilder b = ProgramBuilder.forLanguage(Program.SourceLanguage.LITMUS);
        final MemoryObject x = b.newMemoryObject("x", 1);
        x.setInitialValue(0, expressions.makeZero(types.getByteType()));

        b.newThread(0);
        final Event store = newStore(x, expressions.makeOne(types.getByteType()));
        b.addChildWithoutSourceLoc(0, store);

        final Configuration config = Configuration.defaultConfiguration();
        final Program program = b.build();
        Compilation.newInstance().run(program);
        MemoryAllocation.newInstance().run(program);
        final Event init = program.getThreadEvents(Init.class).getFirst();
        // Required by BranchEquivalence.
        LoopUnrolling.fromConfig(config).run(program);

        final Context analyses = Context.create();
        final EventDomainRepository edr = EventDomainRepository.forProgram(program);
        analyses.register(EventDomainRepository.class, edr);
        final BranchEquivalence be = BranchEquivalence.fromConfig(program, config);
        analyses.register(BranchEquivalence.class, be);
        final ExecutionAnalysis exec = ExecutionAnalysis.fromConfig(program, progressModel, analyses, config);
        assertTrue(exec.isImplied(store, init));
    }

    @Test
    public void reachingDefinitionMustOverride() throws InvalidConfigurationException {
        reachingDefinitionMustOverride(ReachingDefinitionsAnalysis.Method.BACKWARD);
        reachingDefinitionMustOverride(ReachingDefinitionsAnalysis.Method.FORWARD);
    }

    private void reachingDefinitionMustOverride(ReachingDefinitionsAnalysis.Method method) throws InvalidConfigurationException {
        ProgramBuilder b = ProgramBuilder.forLanguage(SourceLanguage.LITMUS);
        b.newThread(0);
        Register r0 = b.getOrNewRegister(0, "r0");
        Register r1 = b.getOrNewRegister(0, "r1");
        Register r2 = b.getOrNewRegister(0, "r2");
        Label alt = b.getOrCreateLabel(0, "alt");
        b.addChildWithoutSourceLoc(0, newJump(b.newConstant(types.getBooleanType()), alt));
        Local e0 = newLocal(r0, value(1));
        b.addChildWithoutSourceLoc(0, e0);
        Local e1 = newLocal(r1, r0);
        b.addChildWithoutSourceLoc(0, e1);
        Label join = b.getOrCreateLabel(0, "join");
        b.addChildWithoutSourceLoc(0, newGoto(join));
        b.addChildWithoutSourceLoc(0, alt);
        Local e2 = newLocal(r1, value(2));
        b.addChildWithoutSourceLoc(0, e2);
        b.addChildWithoutSourceLoc(0, join);
        Local e3 = newLocal(r2, r0);
        b.addChildWithoutSourceLoc(0, e3);
        Local e4 = newLocal(r2, r1);
        b.addChildWithoutSourceLoc(0, e4);
        Local e5 = newLocal(r0, r2);
        b.addChildWithoutSourceLoc(0, e5);

        Program program = b.build();
        Compilation.newInstance().run(program);
        LoopUnrolling.newInstance().run(program);
        MemoryAllocation.newInstance().run(program);
        Configuration config = Configuration.builder().setOption(REACHING_DEFINITIONS_METHOD, method.name()).build();
        Context context = Context.create();
        context.register(EventDomainRepository.class, EventDomainRepository.forProgram(program));
        context.register(BranchEquivalence.class, BranchEquivalence.fromConfig(program, config));
        context.register(ExecutionAnalysis.class, ExecutionAnalysis.fromConfig(program, ProgressModel.uniform(ProgressModel.FAIR), context, config));
        final ReachingDefinitionsAnalysis rd = ReachingDefinitionsAnalysis.fromConfig(program, context, config);
        var me0 = (RegReader) findMatchingEventAfterProcessing(program, e0);
        var me1 = (RegReader) findMatchingEventAfterProcessing(program, e1);
        var me2 = (RegReader) findMatchingEventAfterProcessing(program, e2);
        var me3 = (RegReader) findMatchingEventAfterProcessing(program, e3);
        var me4 = (RegReader) findMatchingEventAfterProcessing(program, e4);
        var me5 = (RegReader) findMatchingEventAfterProcessing(program, e5);
        assertTrue(rd.getWriters(me1).ofRegister(r0).mustBeInitialized());
        assertList(rd.getWriters(me1).ofRegister(r0).getMayWriters(), me0);
        assertList(rd.getWriters(me1).ofRegister(r0).getMustWriters(), me0);
        assertFalse(rd.getWriters(me3).ofRegister(r0).mustBeInitialized());
        assertList(rd.getWriters(me3).ofRegister(r0).getMayWriters(), me0);
        assertList(rd.getWriters(me3).ofRegister(r0).getMustWriters(), me0);
        assertTrue(rd.getWriters(me4).ofRegister(r1).mustBeInitialized());
        assertList(rd.getWriters(me4).ofRegister(r1).getMayWriters(), me1, me2);
        assertList(rd.getWriters(me4).ofRegister(r1).getMustWriters(), me1, me2);
        assertTrue(rd.getWriters(me5).ofRegister(r2).mustBeInitialized());
        assertList(rd.getWriters(me5).ofRegister(r2).getMayWriters(), me4);
        assertList(rd.getWriters(me5).ofRegister(r2).getMustWriters(), me4);
    }



    @Test
    public void reachingDefinitionSupportsLoops() throws InvalidConfigurationException {
        ProgramBuilder b = ProgramBuilder.forLanguage(SourceLanguage.LITMUS);
        b.newFunction("test", 0, types.getFunctionType(b.getArchType(), List.of()), List.of());
        Register r0 = b.getOrNewRegister(0, "r0");
        Register r1 = b.getOrNewRegister(0, "r1");
        Register r2 = b.getOrNewRegister(0, "r2");
        Register r3 = b.getOrNewRegister(0, "r3");
        //  if * {
        Label skip0 = b.getOrCreateLabel(0, "skip0");
        b.addChildWithoutSourceLoc(0, newJump(b.newConstant(types.getBooleanType()), skip0));
        //      r0 = r0
        Local r00 = newLocal(r0, r0);
        b.addChildWithoutSourceLoc(0, r00);
        //  }
        b.addChildWithoutSourceLoc(0, skip0);
        //  r1 = r0
        Local r10 = newLocal(r1, r0);
        b.addChildWithoutSourceLoc(0, r10);
        //  r2 = r0
        Local r20 = newLocal(r2, r0);
        b.addChildWithoutSourceLoc(0, r20);
        //  r3 = 0
        Local r30 = newLocal(r3, expressions.makeZero(b.getArchType()));
        b.addChildWithoutSourceLoc(0, r30);
        //  do {
        Label begin = b.getOrCreateLabel(0, "begin");
        b.addChildWithoutSourceLoc(0, begin);
        //      if * {
        Label skip1 = b.getOrCreateLabel(0, "skip1");
        b.addChildWithoutSourceLoc(0, newJump(b.newConstant(types.getBooleanType()), skip1));
        //          r0 = r1
        Local r01 = newLocal(r0, r1);
        b.addChildWithoutSourceLoc(0, r01);
        //          r1 = r1
        Local r11 = newLocal(r1, r1);
        b.addChildWithoutSourceLoc(0, r11);
        //          r2 = r1
        Local r21 = newLocal(r2, r1);
        b.addChildWithoutSourceLoc(0, r21);
        //      }
        b.addChildWithoutSourceLoc(0, skip1);
        //      r3 = r1
        Local r31 = newLocal(r3, r1);
        b.addChildWithoutSourceLoc(0, r31);
        //  } while *
        b.addChildWithoutSourceLoc(0, newJump(b.newConstant(types.getBooleanType()), begin));
        //  if * {
        Label skip2 = b.getOrCreateLabel(0, "skip2");
        b.addChildWithoutSourceLoc(0, newJump(b.newConstant(types.getBooleanType()), skip2));
        //      r0 = r2
        Local r02 = newLocal(r0, r2);
        b.addChildWithoutSourceLoc(0, r02);
        //      r1 = r2
        Local r12 = newLocal(r1, r2);
        b.addChildWithoutSourceLoc(0, r12);
        //  }
        b.addChildWithoutSourceLoc(0, skip2);
        //  r2 = r2
        Local r22 = newLocal(r2, r2);
        b.addChildWithoutSourceLoc(0, r22);
        //  if * {
        Label skip3 = b.getOrCreateLabel(0, "skip3");
        b.addChildWithoutSourceLoc(0, newJump(b.newConstant(types.getBooleanType()), skip3));
        //      r3 = r2
        Local r32 = newLocal(r3, r2);
        b.addChildWithoutSourceLoc(0, r32);
        //  }
        b.addChildWithoutSourceLoc(0, skip3);
        //  return (r0 + r1) ^ (r2 | r3)
        Return ret = newFunctionReturn(
                expressions.makeIntXor(expressions.makeAdd(r0, r1), expressions.makeIntOr(r2, r3)));
        b.addChildWithoutSourceLoc(0, ret);

        Program program = b.build();
        Configuration config = Configuration.builder()
                .setOption(REACHING_DEFINITIONS_METHOD, ReachingDefinitionsAnalysis.Method.BACKWARD.name())
                .build();
        final ReachingDefinitionsAnalysis dep = ReachingDefinitionsAnalysis.configure(config)
                .forFunction(program.getFunctions().getFirst());
        assertFalse(dep.getWriters(r00).ofRegister(r0).mustBeInitialized());
        assertList(dep.getWriters(r00).ofRegister(r0).getMayWriters());
        assertFalse(dep.getWriters(r10).ofRegister(r0).mustBeInitialized());
        assertList(dep.getWriters(r10).ofRegister(r0).getMayWriters(), r00);
        assertFalse(dep.getWriters(r20).ofRegister(r0).mustBeInitialized());
        assertList(dep.getWriters(r20).ofRegister(r0).getMayWriters(), r00);
        assertTrue(dep.getWriters(r30).getUsedRegisters().isEmpty());
        assertList(dep.getWriters(r30).ofRegister(r0).getMayWriters());
        assertTrue(dep.getWriters(r01).ofRegister(r1).mustBeInitialized());
        assertList(dep.getWriters(r01).ofRegister(r1).getMayWriters(), r10, r11);
        assertTrue(dep.getWriters(r11).ofRegister(r1).mustBeInitialized());
        assertList(dep.getWriters(r11).ofRegister(r1).getMayWriters(), r10, r11);
        assertTrue(dep.getWriters(r21).ofRegister(r1).mustBeInitialized());
        assertList(dep.getWriters(r21).ofRegister(r1).getMayWriters(), r11);
        assertTrue(dep.getWriters(r31).ofRegister(r1).mustBeInitialized());
        assertList(dep.getWriters(r31).ofRegister(r1).getMayWriters(), r10, r11);
        assertTrue(dep.getWriters(r02).ofRegister(r2).mustBeInitialized());
        assertList(dep.getWriters(r02).ofRegister(r2).getMayWriters(), r20, r21);
        assertTrue(dep.getWriters(r12).ofRegister(r2).mustBeInitialized());
        assertList(dep.getWriters(r12).ofRegister(r2).getMayWriters(), r20, r21);
        assertTrue(dep.getWriters(r22).ofRegister(r2).mustBeInitialized());
        assertList(dep.getWriters(r22).ofRegister(r2).getMayWriters(), r20, r21);
        assertTrue(dep.getWriters(r32).ofRegister(r2).mustBeInitialized());
        assertList(dep.getWriters(r32).ofRegister(r2).getMayWriters(), r22);
        assertFalse(dep.getWriters(ret).ofRegister(r0).mustBeInitialized());
        assertList(dep.getWriters(ret).ofRegister(r0).getMayWriters(), r00, r01, r02);
        assertTrue(dep.getWriters(ret).ofRegister(r1).mustBeInitialized());
        assertList(dep.getWriters(ret).ofRegister(r1).getMayWriters(), r10, r11, r12);
        assertTrue(dep.getWriters(ret).ofRegister(r2).mustBeInitialized());
        assertList(dep.getWriters(ret).ofRegister(r2).getMayWriters(), r22);
        assertTrue(dep.getWriters(ret).ofRegister(r3).mustBeInitialized());
        assertList(dep.getWriters(ret).ofRegister(r3).getMayWriters(), r31, r32);
    }

    @Test
    public void ins0() throws InvalidConfigurationException {
        program0(FIELD_INSENSITIVE, MAY, MAY, MAY, NONE, NONE, NONE);
    }

    @Test
    public void sen0() throws InvalidConfigurationException {
        program0(FINITE_FIELDS, NONE, MUST, NONE, NONE, NONE, NONE);
    }

    @Test
    public void sd0() throws InvalidConfigurationException {
        program0(LINEAR_FIELDS, NONE, MUST, NONE, NONE, NONE, NONE);
    }

    @Test
    public void full0() throws InvalidConfigurationException {
        program0(LINEAR_MD_FIELDS, NONE, MUST, NONE, NONE, NONE, NONE);
    }

    private void program0(Alias method, Result... expect) throws InvalidConfigurationException {
        ProgramBuilder b = ProgramBuilder.forLanguage(SourceLanguage.LITMUS);

        MemoryObject x = b.newMemoryObject("x", 16);
        MemoryObject y = b.newMemoryObject("y", 8);

        b.newThread(0);
        Register r0 = b.getOrNewRegister(0, "r0");
        //In C11, this is well-defined: ((uint64_t*) ((uintptr_t) x * 1))
        b.addChildWithoutSourceLoc(0, newLocal(r0, mult(x, 1)));
        Store e0 = newStore(r0);
        b.addChildWithoutSourceLoc(0, e0);
        Store e1 = newStore(plus(r0, 8));
        b.addChildWithoutSourceLoc(0, e1);
        Store e2 = newStore(x);
        b.addChildWithoutSourceLoc(0, e2);
        Store e3 = newStore(y);
        b.addChildWithoutSourceLoc(0, e3);

        Program program = b.build();
        AliasAnalysis a = analyze(program, method);
        MemoryCoreEvent me0 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e0);
        MemoryCoreEvent me1 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e1);
        MemoryCoreEvent me2 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e2);
        MemoryCoreEvent me3 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e3);

        assertAlias(expect, a, me0, me1, me2, me3);
    }

    @Test
    public void ins1() throws InvalidConfigurationException {
        program1(FIELD_INSENSITIVE, MAY, MAY, MAY, MAY, MAY, MAY);
    }

    @Test
    public void sen1() throws InvalidConfigurationException {
        program1(FINITE_FIELDS, NONE, NONE, MUST, MUST, NONE, NONE);
    }

    @Test
    public void sd1() throws InvalidConfigurationException {
        program1(LINEAR_FIELDS, NONE, NONE, MUST, MUST, NONE, NONE);
    }

    @Test
    public void full1() throws InvalidConfigurationException {
        program1(LINEAR_MD_FIELDS, NONE, NONE, MUST, MUST, NONE, NONE);
    }

    private void program1(Alias method, Result... expect) throws InvalidConfigurationException {
        ProgramBuilder b = ProgramBuilder.forLanguage(SourceLanguage.LITMUS);
        MemoryObject x = b.newMemoryObject("x", 24);
        x.setInitialValue(0, x);

        b.newThread(0);
        Store e0 = newStore(plus(x, 8));
        b.addChildWithoutSourceLoc(0, e0);
        Register r0 = b.getOrNewRegister(0, "r0");
        Load e1 = newLoad(r0, x);
        b.addChildWithoutSourceLoc(0, e1);
        Store e2 = newStore(r0, r0);
        b.addChildWithoutSourceLoc(0, e2);
        Store e3 = newStore(plus(r0, 8), r0);
        b.addChildWithoutSourceLoc(0, e3);

        Program program = b.build();
        AliasAnalysis a = analyze(program, method);
        MemoryCoreEvent me0 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e0);
        MemoryCoreEvent me1 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e1);
        MemoryCoreEvent me2 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e2);
        MemoryCoreEvent me3 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e3);

        assertAlias(expect, a, me0, me1, me2, me3);
    }

    @Test
    public void ins2() throws InvalidConfigurationException {
        program2(FIELD_INSENSITIVE, MAY, MAY, MAY, MAY, MAY, MAY);
    }

    @Test
    public void sen2() throws InvalidConfigurationException {
        program2(FINITE_FIELDS, NONE, NONE, NONE, MAY, MAY, MAY);
    }

    @Test
    public void sd2() throws InvalidConfigurationException {
        program2(LINEAR_FIELDS, NONE, NONE, NONE, MAY, NONE, MAY);
    }

    @Test
    public void full2() throws InvalidConfigurationException {
        program2(LINEAR_MD_FIELDS, NONE, NONE, NONE, MAY, NONE, MAY);
    }

    private void program2(Alias method, Result... expect) throws InvalidConfigurationException {
        ProgramBuilder b = ProgramBuilder.forLanguage(SourceLanguage.LITMUS);
        IntegerType type = Memory.getDefaultArchType();
        MemoryObject x = b.newMemoryObject("x", 24);

        b.newThread(0);
        Register r0 = b.getOrNewRegister(0, "r0");
        b.addChildWithoutSourceLoc(0, newLocal(r0, b.newConstant(type)));
        Label l0 = b.getOrCreateLabel(0,"l0");
        b.addChildWithoutSourceLoc(0, newJump(expressions.makeOr(
                expressions.makeGT(r0, expressions.makeOne(type), true),
                expressions.makeLT(r0, expressions.makeZero(type), true)), l0));
        Store e0 = newStore(x);
        b.addChildWithoutSourceLoc(0, e0);
        Store e1 = newStore(plus(x, 8));
        b.addChildWithoutSourceLoc(0, e1);
        Store e2 = newStore(plus(x, 16));
        b.addChildWithoutSourceLoc(0, e2);
        Register r1 = b.getOrNewRegister(0, "r1");
        b.addChildWithoutSourceLoc(0, newLocal(r1, expressions.makeZero(type)));
        Store e3 = newStore(expressions.makeAdd(
                expressions.makeAdd(x, mult(r0, 16)),
                mult(r1, 32)));
        b.addChildWithoutSourceLoc(0, e3);
        b.addChildWithoutSourceLoc(0, l0);

        Program program = b.build();
        AliasAnalysis a = analyze(program, method);
        MemoryCoreEvent me0 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e0);
        MemoryCoreEvent me1 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e1);
        MemoryCoreEvent me2 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e2);
        MemoryCoreEvent me3 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e3);

        assertAlias(expect, a, me0, me1, me2, me3);
    }

    @Test
    public void ins3() throws InvalidConfigurationException {
        program3(FIELD_INSENSITIVE, MUST, MAY, MAY, MAY, MAY, MAY);
    }

    @Test
    public void sen3() throws InvalidConfigurationException {
        program3(FINITE_FIELDS, MUST, NONE, NONE, MAY, MAY, MAY);
    }

    @Test
    public void sd3() throws InvalidConfigurationException {
        program3(LINEAR_FIELDS, MUST, NONE, NONE, MAY, MAY, MAY);
    }

    @Test
    public void full3() throws InvalidConfigurationException {
        program3(LINEAR_MD_FIELDS, MUST, NONE, NONE, MAY, MAY, MAY);
    }

    private void program3(Alias method, Result... expect) throws InvalidConfigurationException {
        ProgramBuilder b = ProgramBuilder.forLanguage(SourceLanguage.LITMUS);
        MemoryObject x = b.newMemoryObject("x", 24);
        x.setInitialValue(0, x);

        b.newThread(0);
        Register r0 = b.getOrNewRegister(0, "r0");
        Load e0 = newLoad(r0, x);
        b.addChildWithoutSourceLoc(0, e0);
        Store e1 = newStore(x, plus(r0, 8));
        b.addChildWithoutSourceLoc(0, e1);
        Store e2 = newStore(plus(x, 16));
        b.addChildWithoutSourceLoc(0, e2);
        Store e3 = newStore(r0);
        b.addChildWithoutSourceLoc(0, e3);

        Program program = b.build();
        AliasAnalysis a = analyze(program, method);
        MemoryCoreEvent me0 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e0);
        MemoryCoreEvent me1 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e1);
        MemoryCoreEvent me2 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e2);
        MemoryCoreEvent me3 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e3);

        assertAlias(expect, a, me0, me1, me2, me3);
    }

    @Test
    public void ins4() throws InvalidConfigurationException {
        program4(FIELD_INSENSITIVE, NONE, MAY, NONE, NONE, NONE, NONE);
    }

    @Test
    public void sen4() throws InvalidConfigurationException {
        program4(FINITE_FIELDS, NONE, MUST, NONE, NONE, NONE, NONE);
    }

    @Test
    public void sd4() throws InvalidConfigurationException {
        program4(LINEAR_FIELDS, NONE, MUST, NONE, NONE, NONE, NONE);
    }

    @Test
    public void full4() throws InvalidConfigurationException {
        program4(LINEAR_MD_FIELDS, NONE, MUST, NONE, NONE, NONE, NONE);
    }

    private void program4(Alias method, Result... expect) throws InvalidConfigurationException {
        ProgramBuilder b = ProgramBuilder.forLanguage(SourceLanguage.LITMUS);
        MemoryObject x = b.newMemoryObject("x", 8);
        MemoryObject y = b.newMemoryObject("y", 8);
        MemoryObject z = b.newMemoryObject("z", 8);

        b.newThread(0);
        Register r0 = b.getOrNewRegister(0, "r0");
        b.addChildWithoutSourceLoc(0, newLocal(r0, mult(x, 0)));
        b.addChildWithoutSourceLoc(0, newLocal(r0, y));
        Store e0 = newStore(r0);
        b.addChildWithoutSourceLoc(0, e0);
        Store e1 = newStore(x);
        b.addChildWithoutSourceLoc(0, e1);
        Store e2 = newStore(y);
        b.addChildWithoutSourceLoc(0, e2);
        Store e3 = newStore(z);
        b.addChildWithoutSourceLoc(0, e3);

        Program program = b.build();
        AliasAnalysis a = analyze(program, method);
        MemoryCoreEvent me0 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e0);
        MemoryCoreEvent me1 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e1);
        MemoryCoreEvent me2 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e2);
        MemoryCoreEvent me3 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e3);

        assertAlias(expect, a, me0, me1, me2, me3);
    }

    @Test
    public void ins5() throws InvalidConfigurationException {
        program5(FIELD_INSENSITIVE, NONE, MAY, NONE, NONE, NONE, NONE);
    }

    @Test
    public void sen5() throws InvalidConfigurationException {
        program5(FINITE_FIELDS, NONE, MUST, NONE, NONE, NONE, NONE);
    }

    @Test
    public void sd5() throws InvalidConfigurationException {
        program5(LINEAR_FIELDS, NONE, MUST, NONE, NONE, NONE, NONE);
    }

    @Test
    public void full5() throws InvalidConfigurationException {
        program5(LINEAR_MD_FIELDS, NONE, MUST, NONE, NONE, NONE, NONE);
    }

    private void program5(Alias method, Result... expect) throws InvalidConfigurationException {
        ProgramBuilder b = ProgramBuilder.forLanguage(SourceLanguage.LITMUS);
        MemoryObject x = b.newMemoryObject("x", 8);
        MemoryObject y = b.newMemoryObject("y", 8);
        MemoryObject z = b.newMemoryObject("z", 8);

        b.newThread(0);
        Register r0 = b.getOrNewRegister(0, "r0");
        b.addChildWithoutSourceLoc(0, newLocal(r0, y));
        Store e0 = newStore(r0);
        b.addChildWithoutSourceLoc(0, e0);
        b.addChildWithoutSourceLoc(0, newLocal(r0, mult(x, 0)));
        Store e1 = newStore(x);
        b.addChildWithoutSourceLoc(0, e1);
        Store e2 = newStore(y);
        b.addChildWithoutSourceLoc(0, e2);
        Store e3 = newStore(z);
        b.addChildWithoutSourceLoc(0, e3);

        Program program = b.build();
        AliasAnalysis a = analyze(program, method);
        MemoryCoreEvent me0 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e0);
        MemoryCoreEvent me1 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e1);
        MemoryCoreEvent me2 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e2);
        MemoryCoreEvent me3 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e3);

        assertAlias(expect, a, me0, me1, me2, me3);
    }

    @Test
    public void fullPropagation0() throws InvalidConfigurationException {
        ProgramBuilder b = ProgramBuilder.forLanguage(SourceLanguage.LITMUS);
        MemoryObject x = b.newMemoryObject("x", 8);
        MemoryObject y = b.newMemoryObject("y", 8);
        x.setInitialValue(0, y);
        y.setInitialValue(0, x);

        b.newThread(0);
        Register r0 = b.getOrNewRegister(0, "r0");
        Register r1 = b.getOrNewRegister(0, "r1");
        Register r2 = b.getOrNewRegister(0, "r2");
        Register r3 = b.getOrNewRegister(0, "r3");
        Load e0 = newLoad(r0, y); // reads x
        b.addChildWithoutSourceLoc(0, e0);
        Load e1 = newLoad(r1, r0); // reads y
        b.addChildWithoutSourceLoc(0, e1);
        Load e2 = newLoad(r2, r1); // reads x
        b.addChildWithoutSourceLoc(0, e2);
        Load e3 = newLoad(r3, r2); // reads y
        b.addChildWithoutSourceLoc(0, e3);
        Store e4 = newStore(y, r3); // stores y
        b.addChildWithoutSourceLoc(0, e4);

        Program program = b.build();
        AliasAnalysis a = analyze(program, LINEAR_MD_FIELDS);
        MemoryCoreEvent me0 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e0);
        MemoryCoreEvent me1 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e1);
        MemoryCoreEvent me2 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e2);
        MemoryCoreEvent me3 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e3);

        Result[] expect = {MAY, MAY, MAY, MAY, MAY, MAY};
        assertAlias(expect, a, me0, me1, me2, me3);
    }

    @Test
    public void fullPropagation1() throws InvalidConfigurationException {
        ProgramBuilder b = ProgramBuilder.forLanguage(SourceLanguage.LITMUS);
        MemoryObject x = b.newMemoryObject("x", 8);
        MemoryObject y = b.newMemoryObject("y", 8);
        x.setInitialValue(0, y);
        y.setInitialValue(0, x);

        b.newThread(0);
        Register r0 = b.getOrNewRegister(0, "r0");
        Register r1 = b.getOrNewRegister(0, "r1");
        Register r2 = b.getOrNewRegister(0, "r2");
        Load e0 = newLoad(r0, y); // reads x
        b.addChildWithoutSourceLoc(0, e0);
        Label l0 = newLabel("l0");
        b.addChildWithoutSourceLoc(0, newJump(expressions.makeEQ(r0, x), l0));
        Load e1 = newLoad(r0, x); // reads y
        b.addChildWithoutSourceLoc(0, e1);
        b.addChildWithoutSourceLoc(0, l0);
        Load e2 = newLoad(r1, r0); // reads x
        b.addChildWithoutSourceLoc(0, e2);
        Load e3 = newLoad(r2, r1); // reads y
        b.addChildWithoutSourceLoc(0, e3);
        Store e4 = newStore(r0, r2); // stores y
        b.addChildWithoutSourceLoc(0, e4);

        Program program = b.build();
        AliasAnalysis a = analyze(program, LINEAR_MD_FIELDS);
        MemoryCoreEvent me0 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e0);
        MemoryCoreEvent me1 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e1);
        MemoryCoreEvent me2 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e2);
        MemoryCoreEvent me3 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e3);
        MemoryCoreEvent me4 = (MemoryCoreEvent) findMatchingEventAfterProcessing(program, e4);

        Result[] expect = {NONE, MAY, MAY, MAY, MAY, MAY, MAY, MAY, MUST, MAY};
        assertAlias(expect, a, me0, me1, me2, me3, me4);
    }

    private Load newLoad(Register value, Expression address) {
        return EventFactory.newLoad(value, address);
    }

    private Store newStore(Expression address) {
        return newStore(address, expressions.makeZero(Memory.getDefaultArchType()));
    }

    private Store newStore(Expression address, Expression value) {
        return EventFactory.newStore(address, value);
    }

    private Expression value(long v) {
        return expressions.makeValue(v, Memory.getDefaultArchType());
    }

    private Expression plus(Expression lhs, long rhs) {
        return expressions.makeAdd(lhs, value(rhs));
    }

    private Expression mult(Expression lhs, long rhs) {
        return expressions.makeMul(lhs, value(rhs));
    }

    private AliasAnalysis analyze(Program program, Alias method) throws InvalidConfigurationException {
        Configuration configuration = Configuration.builder()
                .setOption(ALIAS_METHOD, method.asStringOption())
                .build();
        ProcessingManager.fromConfig(configuration).run(program);
        Context analysisContext = Context.create();
        analysisContext.register(EventDomainRepository.class, EventDomainRepository.forProgram(program));
        analysisContext.register(BranchEquivalence.class, BranchEquivalence.fromConfig(program, configuration));
        analysisContext.register(ExecutionAnalysis.class, ExecutionAnalysis.fromConfig(program, ProgressModel.uniform(ProgressModel.FAIR), analysisContext, configuration));
        analysisContext.register(ReachingDefinitionsAnalysis.class, ReachingDefinitionsAnalysis.fromConfig(program, analysisContext, configuration));
        return AliasAnalysis.fromConfig(program, analysisContext, configuration, false);
    }

    private void assertAlias(Result[] expect, AliasAnalysis a, MemoryCoreEvent... events) {
        assert expect.length * 2 == events.length * (events.length - 1);
        Result[] actual = new Result[expect.length];
        int k = 0;
        for (int i = 0; i < events.length; i++) {
            for (int j = 0; j < i; j++) {
                boolean may = a.mayAlias(events[i], events[j]);
                boolean must = a.mustAlias(events[i], events[j]);
                actual[k++] = may ? must ? Result.MUST : Result.MAY : must ? null : Result.NONE;
            }
        }
        assertArrayEquals(expect, actual);
    }

    /*
     * This test may fail to show the presence of an error immediately.
     * When it fails during a merge, consider repeating it on the head of the target branch.
     */
    @Test
    public void aliasAnalysisDeterminism() throws Exception {
        final Path programPath = getTestResourcePath("libvsync/bounded_mpmc_check_empty-opt.ll");
        final String modelPath = "cat/c11.cat";
        final int ITERATIONS = 10;
        final Program program = parseProgram(programPath);
        final Wmm wmm = parseWmm(getRootPath(modelPath));
        final Configuration config = Configuration.builder()
                .setOption(ENABLE_EXTENDED_RELATION_ANALYSIS, "false")
                .build();
        final Task task = Task.builder()
                .withConfig(config)
                .withBound(1)
                .withTarget(Arch.C11)
                .build(program, wmm, EnumSet.of(PROGRAM_SPEC));
        TaskProcessor.preprocessTask(task);
        final Relation loc = wmm.getRelation(LOC);
        final List<Integer> sizes = new LinkedList<>();
        for (int i = 0; i < ITERATIONS; i++) {
            final Context context = TaskProcessor.performStaticAnalyses(task, Context.create());
            final RelationAnalysis relationAnalysis = context.get(RelationAnalysis.class);
            sizes.add(relationAnalysis.getKnowledge(loc).getMaySet().size());
        }
        for (int i = 1; i < ITERATIONS; i++) {
            assertEquals(sizes.get(i - 1), sizes.get(i));
        }
    }

    @Test
    public void threadSymmetry() throws Exception {
        // Two workers created and joined in the same block must stay symmetric.
        assertClassSizes("miscellaneous/symmetry_positive.ll", 2);
        // Static threads with the same code are symmetric, unless the specification refers to their registers.
        assertClassSizes("miscellaneous/symmetry_litmus_positive.litmus", 2);
        assertNoSymmetry("miscellaneous/symmetry_litmus_spec.litmus");
        // Threads synchronizing at different barriers are not symmetric.
        assertNoSymmetry("miscellaneous/symmetry_barrier_id.litmus");
    }

    @Test
    public void threadSymmetryWithObservedNonDetValues() throws Exception {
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
    public void threadSymmetryWithEventFields() throws Exception {
        // Threads whose events differ only in a field that is not an expression are not symmetric.
        final List<ThreadCode> codes = List.of(
                AnalysisTest::exclusiveStore, AnalysisTest::executionStatus, AnalysisTest::instructions);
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
        assertList(symm.getNonTrivialClasses().stream().map(c -> c.size()).toList(), (Object[]) sizes);
    }

    private void assertList(List<?> results, Object... expected) {
        assertArrayEquals(expected, results.toArray());
    }

    private Event findMatchingEventAfterProcessing(Program p, Event orig) {
        return p.getThreadEvents().stream().filter(e -> e.hasEqualMetadata(orig, Event.OriginalId.class)).findFirst().get();
    }

    @Test
    public void allKindsOfMixedSizeAccesses() throws Exception {
        TypeFactory types = TypeFactory.getInstance();
        ExpressionFactory expressions = ExpressionFactory.getInstance();
        ProgramBuilder b = ProgramBuilder.forLanguage(Program.SourceLanguage.LITMUS);
        IntegerType archType = b.getArchType();
        b.newThread(0);
        Register r8 = b.getOrNewRegister(0, "r8", types.getIntegerType(8));
        Register r16 = b.getOrNewRegister(0, "r16", types.getIntegerType(16));
        Register r32 = b.getOrNewRegister(0, "r32", types.getIntegerType(32));
        Register r64 = b.getOrNewRegister(0, "r64", types.getIntegerType(64));
        final var expected = new ArrayList<String>();
        final int OBJECT_SIZE = 16; // two times max size (in bytes)
        for (int i = 0; i < 16; i++) { // squared number of access sizes (four)
            final Register r = List.of(r8, r16, r32, r64).get(i % 4);
            final Register s = List.of(r8, r16, r32, r64).get(i / 4);
            final int rBytes = List.of(1, 2, 4, 8).get(i % 4);
            final int sBytes = List.of(1, 2, 4, 8).get(i / 4);
            final StringBuilder exp = new StringBuilder();
            for (int offset = 0; offset < 9; offset++) {
                final MemoryObject x = b.getOrNewMemoryObject(String.format("x%d:%d", i, offset), OBJECT_SIZE);
                final Expression address = expressions.makeAdd(x, expressions.makeValue(offset, archType));
                b.addChildWithoutSourceLoc(0, newLoad(r, x));
                b.addChildWithoutSourceLoc(0, newLoad(s, address));
                if (0 < offset && offset < rBytes) {
                    exp.append(offset);
                }
                if (0 < offset + sBytes && offset + sBytes < rBytes) {
                    exp.append(offset + sBytes);
                }
                exp.append(',');
                if (offset < rBytes && rBytes < offset + sBytes) {
                    exp.append(rBytes - offset);
                }
                exp.append(' ');
            }
            expected.add(exp.toString());
        }

        Program program = b.build();
        Configuration config = Configuration.builder()
                .setOption(ALIAS_METHOD, LINEAR_MD_FIELDS.asStringOption())
                .build();
        ProcessingManager.fromConfig(config).run(program);

        // For this test, initializations are ignored.
        assertFalse(program.getThreadEvents(Init.class).isEmpty());
        program.getThreadEvents(Init.class).forEach(Event::tryDelete);

        Context analysisContext = Context.create();
        analysisContext.register(EventDomainRepository.class, EventDomainRepository.forProgram(program));
        analysisContext.register(BranchEquivalence.class, BranchEquivalence.fromConfig(program, config));
        analysisContext.register(ExecutionAnalysis.class, ExecutionAnalysis.fromConfig(program,
                ProgressModel.defaultHierarchy(), analysisContext, config));
        analysisContext.register(ReachingDefinitionsAnalysis.class,
                ReachingDefinitionsAnalysis.fromConfig(program, analysisContext, config));
        assertTrue(program.getThreadEvents(Init.class).isEmpty());
        AliasAnalysis alias = AliasAnalysis.fromConfig(program, analysisContext, config, true);
        List<MemoryCoreEvent> events = program.getThreadEvents(MemoryCoreEvent.class);
        final var actual = new ArrayList<String>();
        for (int i = 0; i < 16; i++) {
            final var act = new StringBuilder();
            for (int offset = 0; offset < 9; offset++) {
                alias.mayMixedSizeAccesses(events.get(i * 18 + offset * 2)).forEach(act::append);
                act.append(',');
                alias.mayMixedSizeAccesses(events.get(i * 18 + offset * 2 + 1)).forEach(act::append);
                act.append(' ');
            }
            actual.add(act.toString());
        }
        assertArrayEquals(expected.toArray(), actual.toArray());
    }

    @Test
    public void mixedSizeReadModifyWrite() throws Exception {
        TypeFactory types = TypeFactory.getInstance();
        ExpressionFactory expressions = ExpressionFactory.getInstance();
        ProgramBuilder b = ProgramBuilder.forLanguage(Program.SourceLanguage.LITMUS);
        MemoryObject x = b.getOrNewMemoryObject("x", 16);
        b.newThread(0);
        b.newThread(1);
        IntegerType u32 = types.getIntegerType(32);
        IntegerType u64 = types.getIntegerType(64);
        Register r64 = b.getOrNewRegister(0, "r64", u64);
        b.addChildWithoutSourceLoc(0, newRMWLoadExclusive(r64, x));
        b.addChildWithoutSourceLoc(0, newRMWStoreExclusive(x, expressions.makeValue(0, u64), true, false));
        b.addChildWithoutSourceLoc(1, newStore(x, expressions.makeValue(0, u32)));

        Program program = b.build();
        Wmm wmm = new Wmm();
        Relation rmw = wmm.getOrCreatePredefinedRelation(LXSX);
        Relation rf = wmm.getOrCreatePredefinedRelation(RF);
        Relation co = wmm.getOrCreatePredefinedRelation(CO);
        Relation rfRmw = wmm.addDefinition(new Composition(wmm.newRelation(), rf, rmw));
        Relation coCo = wmm.addDefinition(new Composition(wmm.newRelation(), co, co));
        wmm.addConstraint(new Emptiness(wmm.addDefinition(new Intersection(wmm.newRelation(), rfRmw, coCo))));
        Configuration config = Configuration.builder()
                .setOption(MIXED_SIZE, "true")
                .setOption(ALIAS_METHOD, LINEAR_MD_FIELDS.asStringOption())
                .build();
        Task task = Task.builder().withConfig(config).build(program, wmm, EnumSet.of(PROGRAM_SPEC));
        TaskProcessor.preprocessTask(task);
        Context analysisContext = TaskProcessor.performStaticAnalyses(task, Context.create());

        RelationAnalysis.Knowledge rmwKnowledge = analysisContext.get(RelationAnalysis.class).getKnowledge(rmw);
        assertEquals(4, rmwKnowledge.getMaySet().size());
    }
}
