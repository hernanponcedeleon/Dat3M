package com.dat3m.dartagnan.frontend.arch.aarch64;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.Type;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.expression.integers.IntUnaryExpr;
import com.dat3m.dartagnan.expression.type.IntegerType;
import com.dat3m.dartagnan.frontend.arch.common.*;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.*;
import com.dat3m.dartagnan.program.event.core.*;

import java.util.Optional;
import java.util.Set;

import static com.dat3m.dartagnan.program.event.EventFactory.*;
import static com.google.common.base.Preconditions.checkArgument;

// The ARMv8 (AArch64) language: its tags and a factory for its events.
public final class ARM8 {
    private ARM8() {
    }

    // ============================================ Tags ============================================

    public static final String MO_REL       = "L";
    public static final String MO_ACQ       = "A";
    public static final String MO_ACQ_PC    = "Q";
    public static final String NO_RET       = "NoRet";

    // =========================================== Events ===========================================

    public enum MemoryOrder {
        PLAIN, ACQUIRE, RELEASE, ACQ_REL
    }

    public static Event newLoad(Register value, Expression address, MemoryOrder mo) {
        return EventFactory.newLoadWithMo(value, address, toAcqTag(mo));
    }

    public static Event newStore(Expression address, Expression value, MemoryOrder mo) {
        return EventFactory.newStoreWithMo(address, value, toRelTag(mo));
    }

    public static Event newLoadExclusive(Register value, Expression address, MemoryOrder mo) {
        return EventFactory.newRMWLoadExclusiveWithMo(value, address, toAcqTag(mo));
    }

    public static Event newStoreExclusive(Register status, Expression address, Expression value, MemoryOrder mo) {
        return ArchEventFactory.newExclusiveStore(status, address, value, toRelTag(mo));
    }

    public static Event newLoadOp(Register register, Expression address, IntBinaryOp operator, Expression operand,
            MemoryOrder mo) {
        final Event ld = ArchEventFactory.newRmwFetchOp(register, address, operator, operand);
        ld.addTags(toAcqTag(mo), toRelTag(mo));
        ld.setMetadata(LDOP_PRINTING);
        return ld;
    }

    public static Event newStoreOp(Expression address, IntBinaryOp operator, Expression operand, MemoryOrder mo) {
        checkArgument(mo.equals(MemoryOrder.PLAIN) || mo.equals(MemoryOrder.RELEASE),
                "Invalid memory order '%s' for newStoreOp", mo);
        final Event st = ArchEventFactory.newRmwOp(address, operator, operand);
        st.addTags(toRelTag(mo));
        st.setMetadata(STOP_PRINTING);
        return st;
    }

    public static Event newSwap(Register register, Expression address, Expression value, MemoryOrder mo) {
        final Event swp = ArchEventFactory.newXchg(register, address, value);
        swp.addTags(toAcqTag(mo), toRelTag(mo));
        swp.setMetadata(SWP_PRINTING);
        return swp;
    }

    public static Event newCas(Register register, Expression address, Expression expected, Expression desired,
            MemoryOrder mo) {
        final Event cas = ArchEventFactory.newCAS(register, address, expected, desired);
        cas.addTags(toAcqTag(mo), toRelTag(mo));
        cas.setMetadata(CAS_PRINTING);
        return cas;
    }

    public static GenericVisibleEvent newBarrier(String type, String option) {
        final String typeUpper = type.toUpperCase();
        final String optionUpper = option.toUpperCase();
        checkArgument(BARRIER_TYPE.contains(typeUpper), "Unknown barrier type '%s'.", type);
        checkArgument(BARRIER_OPT.contains(optionUpper), "Unknown barrier option '%s'.", option);
        final String name = "%s.%s".formatted(typeUpper, optionUpper);
        return new GenericVisibleEvent(name, name, Tag.FENCE, typeUpper);
    }

    private static final Set<String> BARRIER_TYPE = Set.of("DMB", "DSB", "ISB");

    private static final Set<String> BARRIER_OPT = Set.of(
            "SY", "LD", "ST", "ISH", "ISHLD", "ISHST", "OSH", "OSHLD", "OSHST", "NSH", "NSHLD", "NSHST"
    );

    private static String toAcqTag(MemoryOrder mo) {
        return switch (mo) {
            case ACQUIRE, ACQ_REL -> MO_ACQ;
            default -> "";
        };
    }

    private static String toRelTag(MemoryOrder mo) {
        return switch (mo) {
            case RELEASE, ACQ_REL -> MO_REL;
            default -> "";
        };
    }

    private static final Event.CustomPrinting LDOP_PRINTING = e -> {
        if (!(e instanceof RMWFetchOp ldop)) {
            return Optional.empty();
        }
        final String acq = ldop.hasTag(MO_ACQ) ? "A" : "";
        final String rel = ldop.hasTag(MO_REL) ? "L" : "";
        final String op = opToArmOpCode(ldop.getOperator());
        final String size = getArmSizeSuffix(ldop.getAccessType());
        final Expression operand = ldop.getOperand() instanceof IntUnaryExpr x ? x.getOperand() : ldop.getOperand();
        final Register loadReg = ldop.getResultRegister();
        final Expression address = ldop.getAddress();
        return Optional.of("LD%s%s%s%s %s, %s, [%s]".formatted(op, acq, rel, size, loadReg, operand, address));
    };

    private static final Event.CustomPrinting STOP_PRINTING = e -> {
        if (!(e instanceof RMWOp stop)) {
            return Optional.empty();
        }
        final String rel = stop.hasTag(MO_REL) ? "L" : "";
        final String op = opToArmOpCode(stop.getOperator());
        final String size = getArmSizeSuffix(stop.getAccessType());
        final Expression operand = stop.getOperand() instanceof IntUnaryExpr x ? x.getOperand() : stop.getOperand();
        final Expression address = stop.getAddress();
        return Optional.of("ST%s%s%s %s, [%s]".formatted(op, rel, size, operand, address));
    };

    private static final Event.CustomPrinting SWP_PRINTING = e -> {
        if (!(e instanceof Xchg xchg)) {
            return Optional.empty();
        }
        final String acq = xchg.hasTag(MO_ACQ) ? "A" : "";
        final String rel = xchg.hasTag(MO_REL) ? "L" : "";
        final String size = getArmSizeSuffix(xchg.getAccessType());
        final Expression value = xchg.getValue();
        final Register loadReg = xchg.getResultRegister();
        final Expression address = xchg.getAddress();
        return Optional.of("SWP%s%s%s %s, %s, [%s]".formatted(acq, rel, size, value, loadReg, address));
    };

    private static final Event.CustomPrinting CAS_PRINTING = e -> {
        if (!(e instanceof CAS cas)) {
            return Optional.empty();
        }
        final String acq = cas.hasTag(MO_ACQ) ? "A" : "";
        final String rel = cas.hasTag(MO_REL) ? "L" : "";
        final String size = getArmSizeSuffix(cas.getAccessType());
        final Expression value = cas.getStoreValue();
        final Register loadReg = cas.getResultRegister();
        final Expression address = cas.getAddress();
        return Optional.of("CAS%s%s%s %s, %s, [%s]".formatted(acq, rel, size, loadReg, value, address));
    };

    private static String opToArmOpCode(IntBinaryOp op) {
        return switch (op) {
            case ADD -> "ADD";
            case XOR -> "EOR";
            case OR -> "SET";
            case AND -> "CLR";
            case SMIN -> "SMIN";
            case SMAX -> "SMAX";
            case UMIN -> "UMIN";
            case UMAX -> "UMAX";
            default -> throw new RuntimeException("Invalid op: " + op);
        };
    }

    private static String getArmSizeSuffix(Type type) {
        return switch (((IntegerType) type).getBitWidth()) {
            case 16 -> "H";
            case 8 -> "B";
            default -> "";
        };
    }
}
