package com.dat3m.dartagnan.frontend.arch.ptx;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.frontend.arch.ptx.event.*;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.EventFactory;

import java.util.List;

// The PTX language: its tags and a factory for its events.
public final class PTX {
    private PTX() {}

    // ============================================ Tags ============================================

    // Scopes
    public static final String CTA = "CTA";
    public static final String GPU = "GPU";
    public static final String SYS = "SYS";
    // Memory orders
    public static final String WEAK = "WEAK";
    public static final String RLX = "RLX"; // RELAXED
    public static final String ACQ = "ACQ"; // ACQUIRE
    public static final String REL = "REL"; // RELEASE
    public static final String ACQ_REL = "ACQ_REL";
    public static final String SC = "SC";
    // Proxies
    public static final String GEN = "GEN"; // GENERIC
    public static final String TEX = "TEX"; // TEXTURE
    public static final String SUR = "SUR"; // SURFACE
    public static final String CON = "CON"; // CONSTANT
    // Virtual memory
    public static final String ALIAS = "ALIAS";
    // Barrier Mode
    public static final String ARRIVE = "__ARRIVE";

    public static String loadMO(String mo) {
        return switch (mo) {
            case ACQ, ACQ_REL -> ACQ;
            // REL -> RLX to preserve morally-strong in RMW
            case REL, RLX -> RLX;
            default -> "";
        };
    }

    public static String storeMO(String mo) {
        return switch (mo) {
            case REL, ACQ_REL -> REL;
            // ACQ -> RLX to preserve morally-strong in RMW
            case ACQ, RLX -> RLX;
            default -> "";
        };
    }

    public static List<String> getScopeTags() {
        return List.of(CTA, GPU, SYS);
    }

    // =========================================== Events ===========================================


    public static Event newLoad(Register value, Expression address, String mo) {
        return EventFactory.newLoadWithMo(value, address, mo);
    }

    public static Event newStore(Expression address, Expression value, String mo) {
        return EventFactory.newStoreWithMo(address, value, mo);
    }

    public static Event newAtomOp(Expression address, Register register, Expression value,
            IntBinaryOp op, String mo, String scope) {
        // PTX (currently) only generates memory orders ACQ_REL and RLX for atom.
        PTXAtomOp atom = new PTXAtomOp(register, address, op, value, mo);
        atom.addTags(scope);
        return atom;
    }

    public static Event newAtomCAS(Expression address, Register register, Expression expected,
            Expression value, String mo, String scope) {
        PTXAtomCAS atom = new PTXAtomCAS(register, address, expected, value, mo);
        atom.addTags(scope);
        return atom;
    }

    public static Event newAtomExch(Expression address, Register register,
            Expression value, String mo, String scope) {
        PTXAtomExch atom = new PTXAtomExch(register, address, value, mo);
        atom.addTags(scope);
        return atom;
    }

    public static Event newRedOp(Expression address, Expression value,
            IntBinaryOp op, String mo, String scope) {
        // PTX (currently) only generates memory orders ACQ_REL and RLX for red.
        PTXRedOp red = new PTXRedOp(address, value, op, mo);
        red.addTags(scope);
        return red;
    }

    public static Event newFence(String name) {
        return EventFactory.newFence(name);
    }
}
