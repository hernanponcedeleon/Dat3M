package com.dat3m.dartagnan.program.processing.compilation;

import com.dat3m.dartagnan.configuration.Arch;
import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.frontend.c.C;
import com.dat3m.dartagnan.frontend.c.linux.Linux;
import com.dat3m.dartagnan.program.Function;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.EventFactory;
import com.dat3m.dartagnan.program.event.core.Init;
import com.dat3m.dartagnan.program.memory.MemoryObject;

import java.util.List;

/*
    Lowers by building a high-level event of a dialect the compiler understands and compiling it.
    The compilation schemes thus stay defined in one place: the compilation visitors.
 */
class CompilerBasedLowering implements TargetLowering {

    private final Arch target;
    private final Compiler compiler;
    // VisitorLKMM only compiles Linux events, all other compilers accept C11-style atomics.
    // FIXME: We should probably use LLVM events instead of C events if the source is LLVM
    //  For now, this causes no issues because their compilation agrees.
    private final boolean useLinuxEvents;

    CompilerBasedLowering(Compiler compiler) {
        this.target = compiler.getTarget();
        this.compiler = compiler;
        this.useLinuxEvents = target == Arch.LKMM;
    }

    @Override
    public List<Event> newLoad(Function context, Register result, Expression address, Order order) {
        final Event load = useLinuxEvents(order) ?
                Linux.newLoad(result, address, toLinux(order)) :
                C.newLoad(result, address, toC11(order));
        return compile(context, load);
    }

    @Override
    public List<Event> newStore(Function context, Expression address, Expression value, Order order) {
        final Event store = useLinuxEvents(order) ?
                Linux.newStore(address, value, toLinux(order)) :
                C.newStore(address, value, toC11(order));
        return compile(context, store);
    }

    @Override
    public List<Event> newFetchOp(Function context, Register result, Expression address, Expression operand,
                                  IntBinaryOp op, Order order) {
        final Event fetchOp = useLinuxEvents ?
                Linux.newRMWFetchOp(address, result, operand, op, toLinux(order)) :
                C.newFetchOp(result, address, operand, op, toC11(order));
        return compile(context, fetchOp);
    }

    @Override
    public Init newInit(MemoryObject base, int offset) {
        final Init init = EventFactory.newInit(base, offset);
        if (target == Arch.C11 || target == Arch.OPENCL) {
            init.addTags(C.NONATOMIC);
        }
        return init;
    }

    // ------------------------------------------------------------------------------------------

    // Like the C litmus frontend, plain accesses use the C dialect even for Linux.
    private boolean useLinuxEvents(Order order) {
        return useLinuxEvents && order != Order.PLAIN;
    }

    private List<Event> compile(Function context, Event highLevelEvent) {
        return compiler.compile(highLevelEvent, context);
    }

    private static String toC11(Order order) {
        return switch (order) {
            case PLAIN -> C.NONATOMIC;
            case RELAXED -> C.MO_RELAXED;
            case ACQUIRE -> C.MO_ACQUIRE;
            case RELEASE -> C.MO_RELEASE;
            case ACQ_REL -> C.MO_ACQUIRE_RELEASE;
            case SEQ_CST -> C.MO_SC;
        };
    }

    private static String toLinux(Order order) {
        return switch (order) {
            case PLAIN -> throw new IllegalArgumentException("Plain accesses are created as C accesses");
            case RELAXED -> Linux.MO_ONCE;
            case ACQUIRE -> Linux.MO_ACQUIRE;
            case RELEASE -> Linux.MO_RELEASE;
            case SEQ_CST -> Linux.MO_MB;
            case ACQ_REL -> throw new UnsupportedOperationException("Linux has no acquire-release accesses");
        };
    }
}
