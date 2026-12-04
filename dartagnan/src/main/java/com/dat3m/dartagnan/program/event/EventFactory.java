package com.dat3m.dartagnan.program.event;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.ExpressionFactory;
import com.dat3m.dartagnan.expression.Type;
import com.dat3m.dartagnan.expression.booleans.BoolLiteral;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.expression.type.FunctionType;
import com.dat3m.dartagnan.expression.type.IntegerType;
import com.dat3m.dartagnan.expression.type.TypeFactory;
import com.dat3m.dartagnan.program.Function;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.Thread;
import com.dat3m.dartagnan.program.event.core.*;
import com.dat3m.dartagnan.program.event.core.annotations.*;
import com.dat3m.dartagnan.program.event.core.special.*;
import com.dat3m.dartagnan.program.event.core.threading.*;
import com.dat3m.dartagnan.program.event.functions.*;
import com.dat3m.dartagnan.program.event.lang.dat3m.*;
import com.dat3m.dartagnan.program.event.lang.linux.*;
import com.dat3m.dartagnan.program.event.lang.llvm.*;
import com.dat3m.dartagnan.program.event.lang.spirv.*;
import com.dat3m.dartagnan.program.event.lang.svcomp.*;
import com.dat3m.dartagnan.program.memory.Memory;
import com.dat3m.dartagnan.program.memory.MemoryObject;

import java.util.*;
import java.util.stream.Collectors;


public class EventFactory {

    private static final ExpressionFactory expressions = ExpressionFactory.getInstance();
    private static final TypeFactory types = TypeFactory.getInstance();

    // Static class
    private EventFactory() {
    }

    // =============================================================================================
    // ========================================= Utility ===========================================
    // =============================================================================================

    public static List<Event> eventSequence(Event... events) {
        return eventSequence(Arrays.asList(events));
    }

    public static List<Event> eventSequence(Collection<? extends Event> events) {
        return events.stream().filter(Objects::nonNull).collect(Collectors.toList());
    }

    public static List<Event> eventSequence(Object... events) {
        List<Event> retVal = new ArrayList<>();
        eventSequenceInternal(Arrays.asList(events), retVal);
        return retVal;
    }

    private static void eventSequenceInternal(Iterable<?> iterable, List<Event> collector) {
        for (Object obj : iterable) {
            if (obj == null) {
                continue;
            }
            switch (obj) {
                case Event event -> collector.add(event);
                case Iterable<?> iter -> eventSequenceInternal(iter, collector);
                default -> throw new IllegalArgumentException("Cannot parse " + obj.getClass() + " as event.");
            }
        }
    }


    // =============================================================================================
    // ======================================= DAT3m events ========================================
    // =============================================================================================

    // ------------------------------------------ Memory events ------------------------------------------

    public static Alloc newAlloc(Register register, Type allocType, Expression arraySize,
                                 boolean isHeapAlloc, boolean doesZeroOutMemory) {
        final IntegerType archType = types.getIntegerType(types.getMemorySizeInBits(register.getType()));
        final Expression defaultAlignment = expressions.makeValue(Memory.DEFAULT_ALIGNMENT, archType);
        return newAlignedAlloc(register, allocType, arraySize, defaultAlignment, isHeapAlloc, doesZeroOutMemory);
    }

    public static Alloc newAlignedAlloc(Register register, Type allocType, Expression arraySize, Expression alignment,
                                 boolean isHeapAlloc, boolean doesZeroOutMemory) {
        final IntegerType archType = types.getIntegerType(types.getMemorySizeInBits(register.getType()));
        arraySize = expressions.makeCast(arraySize, archType, false);
        alignment = expressions.makeCast(alignment, archType, false);
        return new Alloc(register, allocType, arraySize, alignment, isHeapAlloc, doesZeroOutMemory);
    }

    public static Dealloc newDealloc(Expression address) {
        // Accesses zero bytes to avoid Tearing.
        return new Dealloc(address, types.getUnitType());
    }

    public static Load newLoad(Register register, Expression address) {
        return new Load(register, address);
    }

    public static Load newLoadWithMo(Register register, Expression address, String mo) {
        Load load = newLoad(register, address);
        load.setMemoryOrder(mo);
        return load;
    }

    public static Store newStore(Expression address, Expression value) {
        return new Store(address, value);
    }

    public static Store newStoreWithMo(Expression address, Expression value, String mo) {
        Store store = newStore(address, value);
        store.setMemoryOrder(mo);
        return store;
    }

    public static GenericVisibleEvent newFence(String name) {
        return new GenericVisibleEvent(name, name, Tag.FENCE);
    }

    public static ControlBarrier newControlBarrier(String name, String instanceId, String execScope) {
        return new ControlBarrier(name, instanceId, execScope);
    }

    public static NamedBarrier newNamedBarrier(String name, String instanceId, String execScope, Expression id, Expression quorum) {
        return new NamedBarrier(name, instanceId, execScope, id, quorum);
    }

    public static Init newInit(MemoryObject base, int offset) {
        //TODO: We simplify here because virtual aliasing currently fails when pointer arithmetic is involved
        // meaning that <addr> and <addr + 0> are treated differently.
        final Expression address = offset == 0 ? base :
                expressions.makeAdd(base, expressions.makeValue(offset, (IntegerType) base.getType()));
        final Init init = new Init(base, offset, address);
        init.addTags(base.getFeatureTags());
        return init;
    }

    public static ValueFunctionCall newValueFunctionCall(Register resultRegister, Function function, List<Expression> arguments) {
        return new ValueFunctionCall(resultRegister, function.getFunctionType(), function, arguments);
    }

    public static ValueFunctionCall newValueFunctionCall(Register resultRegister, FunctionType funcType,
                                                         Expression funcPtr, List<Expression> arguments) {
        return new ValueFunctionCall(resultRegister, funcType, funcPtr, arguments);
    }

    public static VoidFunctionCall newVoidFunctionCall(Function function, List<Expression> arguments) {
        return new VoidFunctionCall(function.getFunctionType(), function, arguments);
    }
    public static VoidFunctionCall newVoidFunctionCall(FunctionType funcType, Expression funcPtr, List<Expression> arguments) {
        return new VoidFunctionCall(funcType, funcPtr, arguments);
    }

    public static Return newFunctionReturn(Expression returnExpression) {
        return new Return(returnExpression);
    }

    public static AbortIf newAbort(String... tags) {
        return newAbortIf(expressions.makeTrue(), tags);
    }

    public static AbortIf newAbortIf(Expression condition, String... tags) {
        final var event = new AbortIf(condition);
        event.addTags(tags);
        return event;
    }

    public static GenericVisibleEvent newUnreachable() {
        return new GenericVisibleEvent("Unreachable", Tag.UB);
    }

    // ------------------------------------------ Local events ------------------------------------------

    // TODO: Unused, but "new Skip()" calls are used in several unit tests
    //  Generally, this event is pointless and could be deleted entirely
    public static Skip newSkip() {
        return new Skip();
    }

    public static FunCallMarker newFunctionCallMarker(String funName) {
        return new FunCallMarker(funName);
    }

    public static FunReturnMarker newFunctionReturnMarker(String funName) {
        return new FunReturnMarker(funName);
    }

    public static StringAnnotation newStringAnnotation(String annotation) {
        return new StringAnnotation(annotation);
    }

    public static InstructionBoundary newInstructionBegin() {
        return new InstructionBoundary(null, null);
    }

    public static InstructionBoundary newInstructionEnd(InstructionBoundary begin) {
        return new InstructionBoundary(null, begin);
    }

    public static Local newLocal(Register register, Expression expr) {
        return new Local(register, expr);
    }

    public static NonDetChoice newNonDetChoice(Register register) {
        return new NonDetChoice(register);
    }

    public static Label newLabel(String name) {
        return new Label(name);
    }

    public static CondJump newJump(Expression cond, Label target) {
        return new CondJump(cond, target);
    }

    public static CondJump newJumpUnless(Expression cond, Label target) {
        if (cond instanceof BoolLiteral constant && !constant.getValue()) {
            return newGoto(target);
        }
        return new CondJump(expressions.makeNot(cond), target);
    }

    public static IfAsJump newIfJump(Expression expr, Label label, Label end) {
        return new IfAsJump(expr, label, end);
    }

    public static IfAsJump newIfJumpUnless(Expression expr, Label label, Label end) {
        return newIfJump(expressions.makeNot(expr), label, end);
    }

    public static CondJump newGoto(Label target) {
        return newJump(expressions.makeTrue(), target);
    }

    public static List<Event> newFakeCtrlDep(Register reg) {
        final Label label = newLabel("FakeDep");
        CondJump jump = newJump(expressions.makeEQ(reg, reg), label);
        jump.addTags(Tag.NOOPT);
        return List.of(jump, label);
    }

    public static Assume newAssume(Expression expr) {
        return new Assume(expr);
    }

    public static Assert newAssert(Expression expr, String errorMessage) {
        return new Assert(expr, errorMessage);
    }

    public static LoopBound newLoopBound(Expression bound) {
        return new LoopBound(bound);
    }

    // ------------------------------------------ RMW events ------------------------------------------

    public static Load newRMWLoad(Register reg, Expression address) {
        Load load = newLoad(reg, address);
        load.addTags(Tag.RMW);
        return load;
    }

    public static Load newRMWLoadWithMo(Register reg, Expression address, String mo) {
        Load load = newLoadWithMo(reg, address, mo);
        load.addTags(Tag.RMW);
        return load;
    }

    public static RMWStore newRMWStore(Load loadEvent, Expression address, Expression value) {
        return new RMWStore(loadEvent, address, value);
    }

    public static RMWStore newRMWStoreWithMo(Load loadEvent, Expression address, Expression value, String mo) {
        RMWStore store = newRMWStore(loadEvent, address, value);
        store.setMemoryOrder(mo);
        return store;
    }

    public static Load newRMWLoadExclusive(Register reg, Expression address) {
        Load load = newLoad(reg, address);
        load.addTags(Tag.RMW, Tag.EXCL);
        return load;
    }

    public static Load newRMWLoadExclusiveWithMo(Register reg, Expression address, String mo) {
        Load load = newRMWLoadExclusive(reg, address);
        load.setMemoryOrder(mo);
        return load;
    }

    public static RMWStoreExclusive newRMWStoreExclusive(Expression address, Expression value, boolean isStrong,
            boolean requiresMatchingAddresses) {
        return new RMWStoreExclusive(address, value, isStrong, requiresMatchingAddresses);
    }

    public static RMWStoreExclusive newRMWStoreExclusiveWithMo(Expression address, Expression value, boolean isStrong,
            boolean requiresMatchingAddresses, String mo) {
        final RMWStoreExclusive store = newRMWStoreExclusive(address, value, isStrong, requiresMatchingAddresses);
        store.setMemoryOrder(mo);
        return store;
    }

    public static ExecutionStatus newExecutionStatus(Register register, Event event) {
        return new ExecutionStatus(register, event, false);
    }

    public static ExecutionStatus newExecutionStatusWithDependencyTracking(Register register, Event event) {
        return new ExecutionStatus(register, event, true);
    }

    // ------------------------------------------ Threading events ------------------------------------------

    public static DynamicThreadCreate newDynamicThreadCreate(Register tidRegister, FunctionType funcType, Expression functionPtr, List<Expression> arguments) {
        return new DynamicThreadCreate(tidRegister, funcType, functionPtr, arguments);
    }

    public static DynamicThreadCreate newDynamicThreadCreate(Register tidRegister, Expression tidAddress, FunctionType funcType,
                                                             Expression functionPtr, List<Expression> arguments) {
        return new DynamicThreadCreate(tidRegister, tidAddress, funcType, functionPtr, arguments);
    }

    public static DynamicThreadJoin newDynamicThreadJoin(Register resultRegister, Expression tidExpr) {
        return new DynamicThreadJoin(resultRegister, tidExpr);
    }

    public static DynamicThreadDetach newDynamicThreadDetach(Register statusReg, Expression tidExpr) {
        return new DynamicThreadDetach(statusReg, tidExpr);
    }

    public static DynamicThreadLocalCreate newDynamicThreadLocalCreate(Register key, Expression destructor) {
        return new DynamicThreadLocalCreate(key, destructor);
    }

    public static DynamicThreadLocalDelete newDynamicThreadLocalDelete(Expression key) {
        return new DynamicThreadLocalDelete(key);
    }

    public static DynamicThreadLocalGet newDynamicThreadLocalGet(Register value, Expression key) {
        return new DynamicThreadLocalGet(value, key);
    }

    public static DynamicThreadLocalSet newDynamicThreadLocalSet(Register success, Expression key, Expression value) {
        return new DynamicThreadLocalSet(success, key, value);
    }

    public static ThreadCreate newThreadCreate(List<Expression> arguments) {
        return new ThreadCreate(arguments);
    }

    public static ThreadJoin newThreadJoin(Register resultRegister, Thread thread) {
        return new ThreadJoin(resultRegister, thread);
    }

    public static ThreadArgument newThreadArgument(Register resultReg, ThreadCreate creator, int argIndex) {
        return new ThreadArgument(resultReg, creator, argIndex);
    }

    public static ThreadStart newThreadStart(ThreadCreate creator) {
        return new ThreadStart(creator);
    }

    public static ThreadReturn newThreadReturn(Expression value) {
        return new ThreadReturn(value);
    }

    public static class Special {
        private Special() {
        }


        public static StateSnapshot newStateSnapshot(List<? extends Expression> expressions) {
            return new StateSnapshot(expressions);
        }
    }

    // =============================================================================================
    // =========================================== LLVM ============================================
    // =============================================================================================

    public static class Llvm {
        private Llvm() {
        }

        public static LlvmLoad newLoad(Register register, Expression address, String mo) {
            return new LlvmLoad(register, address, mo);
        }

        public static LlvmStore newStore(Expression address, Expression value, String mo) {
            return new LlvmStore(address, value, mo);
        }

        public static LlvmXchg newExchange(Register register, Expression address, Expression value, String mo) {
            return new LlvmXchg(register, address, value, mo);
        }

        public static LlvmCmpXchg newCompareExchange(Register oldValueAndSuccess, Expression address,
                Expression expected, Expression newValue, String mo, boolean strong) {
            return new LlvmCmpXchg(oldValueAndSuccess, address, expected, newValue, mo, strong);
        }

        public static LlvmRMW newRMW(Register register, Expression address, Expression value, IntBinaryOp op, String mo) {
            return new LlvmRMW(register, address, op, value, mo);
        }

        public static LlvmFence newFence(String mo) {
            return new LlvmFence(mo);
        }

    }

    // =============================================================================================
    // ========================================== Svcomp ===========================================
    // =============================================================================================

    public static class Svcomp {
        private Svcomp() {
        }

        public static BeginAtomic newBeginAtomic() {
            return new BeginAtomic();
        }

        public static EndAtomic newEndAtomic(BeginAtomic begin) {
            return new EndAtomic(begin);
        }
    }

    // =============================================================================================
    // =========================================== Linux ===========================================
    // =============================================================================================
    public static class Linux {
        private Linux() {
        }

        public static LKMMLoad newLoad(Register reg, Expression address, String mo) {
            return new LKMMLoad(reg, address, mo);
        }

        public static LKMMStore newStore(Expression address, Expression value, String mo) {
            return new LKMMStore(address, value, mo);
        }

        public static LKMMAddUnless newRMWAddUnless(Expression address, Register register, Expression cmp, Expression value) {
            return new LKMMAddUnless(register, address, value, cmp);
        }

        public static LKMMCmpXchg newRMWCompareExchange(Expression address, Register register, Expression cmp, Expression value, String mo) {
            return new LKMMCmpXchg(register, address, cmp, value, mo);
        }

        public static LKMMFetchOp newRMWFetchOp(Expression address, Register register, Expression value, IntBinaryOp op, String mo) {
            return new LKMMFetchOp(register, address, op, value, mo);
        }

        public static LKMMOpNoReturn newRMWOp(Expression address, Expression value, IntBinaryOp op) {
            return new LKMMOpNoReturn(address, op, value);
        }

        public static LKMMOpAndTest newRMWOpAndTest(Expression address, Register register, Expression value, IntBinaryOp op) {
            return new LKMMOpAndTest(register, address, op, value);
        }

        public static LKMMOpReturn newRMWOpReturn(Expression address, Register register, Expression value, IntBinaryOp op, String mo) {
            return new LKMMOpReturn(register, address, op, value, mo);
        }

        public static LKMMXchg newRMWExchange(Expression address, Register register, Expression value, String mo) {
            return new LKMMXchg(register, address, value, mo);
        }

        public static LKMMFence newBarrier(String name) {
            return new LKMMFence(name);
        }

        public static LKMMLock newLock(Expression address) {
            return new LKMMLock(address);
        }

        public static LKMMUnlock newUnlock(Expression address) {
            return new LKMMUnlock(address);
        }

        public static GenericMemoryEvent newSrcuSync(Expression address) {
            // Accesses zero bytes to avoid tearing.
            GenericMemoryEvent srcuSync = new GenericMemoryEvent(address, types.getUnitType(), "synchronize_srcu");
            srcuSync.addTags(Tag.Linux.SRCU_SYNC);
            return srcuSync;
        }
    }

    // =============================================================================================
    // =========================================== Spir-V ==========================================
    // =============================================================================================

    public static class Spirv {
        private Spirv() {}

        public static Event newLoad(Register register, Expression address, String scope, Set<String> tags) {
            return new SpirvLoad(register, address, scope, tags);
        }

        public static Event newStore(Expression address, Expression value, String scope, Set<String> tags) {
            return new SpirvStore(address, value, scope, tags);
        }

        public static Event newXchg(Register register, Expression address, Expression value, String scope,
                Set<String> tags) {
            return new SpirvXchg(register, address, value, scope, tags);
        }

        public static Event newRmw(Register register, Expression address, IntBinaryOp op, Expression value,
                String scope, Set<String> tags) {
            return new SpirvRmw(register, address, op, value, scope, tags);
        }

        public static Event newCmpXchg(Register register, Expression address, Expression cmp, Expression value,
                String scope, Set<String> eqTags, Set<String> neqTags) {
            return new SpirvCmpXchg(register, address, cmp, value, scope, eqTags, neqTags);
        }
    }
}
