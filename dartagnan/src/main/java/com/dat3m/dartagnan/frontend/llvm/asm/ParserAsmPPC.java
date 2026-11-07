package com.dat3m.dartagnan.frontend.llvm.asm;

import java.math.BigInteger;
import java.util.List;

import com.dat3m.dartagnan.expression.integers.IntBinaryOp;
import com.dat3m.dartagnan.expression.integers.IntLiteral;
import com.dat3m.dartagnan.parsers.AsmPPCParser.*;
import com.dat3m.dartagnan.program.event.EventFactory;
import com.dat3m.dartagnan.program.event.core.Label;
import org.antlr.v4.runtime.CharStream;
import org.antlr.v4.runtime.CommonTokenStream;

import com.dat3m.dartagnan.exception.ParsingException;
import com.dat3m.dartagnan.exception.UnrecognizedTokenListener;
import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.parsers.AsmPPCLexer;
import com.dat3m.dartagnan.parsers.AsmPPCParser;
import com.dat3m.dartagnan.program.Function;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;

import static com.dat3m.dartagnan.program.event.EventFactory.*;

public class ParserAsmPPC extends ParserAsm {

    private volatile DirectiveContext instruction;

    public ParserAsmPPC(Function function) {
        super(function);
    }

    @Override
    public List<Event> parse(CharStream charStream) throws ParsingException, UnsupportedOperationException{
        final var lexer = new AsmPPCLexer(charStream);
        lexer.removeErrorListeners(); // Remove default listeners
        lexer.addErrorListener(new UnrecognizedTokenListener());
        final var tokenStream = new CommonTokenStream(lexer);
        final var parser = new AsmPPCParser(tokenStream);
        parser.removeErrorListeners(); // Remove default listeners
        parser.addErrorListener(new UnrecognizedTokenListener());
        parseLines(parser.lines());
        validate();
        return events;
    }

    @Override
    public Register formatLlvmRegister(int index, char constraintCode) {
        return function.getOrNewRegister("R%d".formatted(index), i64);
    }

    @Override
    public String formatArgument(int index, char constraintCode, String specifier) {
        return switch (specifier) {
            case "U", "X" -> "";
            default -> "R%d".formatted(index);
        };
    }

    private void parseLines(LinesContext lines) {
        for (LineContext line : lines.line()) {
            appendLabel(line.label());
            handleInstruction(line.directive());
        }
    }

    private void appendLabel(LabelContext ctx) {
        if (ctx == null) {
            return;
        }
        final String text = ctx.getText();
        appendLabel(text.substring(0, text.length() - 1));
    }

    private void handleInstruction(DirectiveContext ctx) {
        if (ctx == null) {
            return;
        }
        instruction = ctx;
        final String mnemonic = ctx.mnemnonic.getText().toLowerCase();
        switch (mnemonic) {
            case "li" -> visitLi();
            case "mr" -> visitMr();
            case "lwz", "ld" -> visitLwz();
            case "lwarx", "ldarx" -> visitLwarx();
            case "std", "stw" -> visitStw();
            case "stwcx.", "stdcx." -> visitStwcx();
            case "cmpw", "cmpd" -> visitCmpw();
            case "beq", "beq+", "beq-" -> visitBranchEqual(false);
            case "bne", "bne+", "bne-" -> visitBranchEqual(true);
            case "or" -> visitBinary(IntBinaryOp.OR);
            case "add" -> visitBinary(IntBinaryOp.ADD);
            case "subf" -> visitBinary(IntBinaryOp.SUB);
            case "xor" -> visitBinary(IntBinaryOp.XOR);
            case "addi" -> visitAddi();
            case "addic" -> visitAddic();
            case "sync", "lwsync", "isync" -> visitBarrier(mnemonic);
            default -> throw new UnsupportedOperationException("Mnemonic %s".formatted(mnemonic));
        }
        instruction = null;
    }

    private void visitLi() {
        checkOperands(2, 2);
        append(newLocal(parseRegister(0), parseImmediate(1)));
    }

    private void visitMr() {
        checkOperands(2, 2);
        append(EventFactory.newLocal(parseRegister(0), parseRegister(1)));
    }

    private void visitLwz() {
        checkOperands(2, 2);
        append(Power.newLoad(parseRegister(0), parseAddress(1)));
    }

    private void visitLwarx() {
        checkOperands(3, 3);
        append(Power.newLoadReserve(parseRegister(0), expressions.makeAdd(parseOptionalRegister(1), parseRegister(2))));
    }

    private void visitStw() {
        checkOperands(2, 2);
        append(EventFactory.Power.newStore(parseAddress(1), parseRegister(0)));
    }

    private void visitStwcx() {
        checkOperands(3, 3);
        // Sets CR0 to {EQ} if the store is successful, or {} otherwise.
        //TODO Update other flags in CR0.
        final Expression address = expressions.makeAdd(parseOptionalRegister(1), parseRegister(2));
        append(EventFactory.Power.newStoreConditional(cr0neq(), address, parseRegister(0)));
    }

    private void visitBinary(IntBinaryOp op) {
        checkOperands(3, 3);
        append(newLocal(parseRegister(0), expressions.makeIntBinary(parseRegister(1), op, parseRegister(2))));
    }

    private void visitAddi() {
        checkOperands(3, 3);
        append(newLocal(parseRegister(0), expressions.makeAdd(parseRegister(1), parseImmediate(2))));
    }

    // see https://www.ibm.com/docs/en/aix/7.3.0?topic=mnemonics-extended-fixed-point-compare-instructions
    // and https://www.ibm.com/docs/en/aix/7.3.0?topic=set-cmp-compare-instruction
    private void visitCmpw() {
        checkOperands(2, 4);
        final int operandCount = instruction.operand().size();
        //TODO check if operand 0 (L) is 0 or 1.
        //TODO Update other flags in CR0.
        append(newLocal(cr0neq(), expressions.makeNEQ(parseRegister(operandCount - 2), parseRegister(operandCount - 1))));
    }

    private void visitBranchEqual(boolean invert) {
        checkOperands(1, 1);
        append(EventFactory.newJump(invert ? cr0neq() : expressions.makeNot(cr0neq()), parseLabel(0)));
    }

    private void visitAddic() {
        checkOperands(3, 3);
        // TODO Update the CA bit in the XER register.
        // https://www.ibm.com/docs/sv/aix/7.2?topic=set-addic-ai-add-immediate-carrying-instruction
        append(newLocal(parseRegister(0), expressions.makeAdd(parseRegister(1), parseImmediate(2))));
    }

    private void visitBarrier(String type) {
        checkOperands(0, 0);
        append(Power.newBarrier(type));
    }

    private Expression parseAddress(int index) {
        final var operand = instruction.operand(index);
        final var operandAddress = operand instanceof OperandAddressContext c ? c : null;
        final var operandName = operand instanceof OperandNameContext c ? c : null;
        check(operandAddress != null || operandName != null, "Non-address operand");
        final IntLiteral offset = operandAddress == null ? null : parseConstant(operandAddress.offset.getText());
        final String baseName = operandAddress == null ? operandName.name().getText() : operandAddress.base.getText();
        final Register base = function.getOrNewRegister(baseName.toUpperCase(), i64);
        return offset == null ? base : expressions.makeAdd(base, offset);
    }

    private Register parseRegister(int index) {
        final OperandContext operand = instruction.operand(index);
        check(operand instanceof OperandNameContext, "Non-register operand");
        final String text = operand.getText();
        return parseRegister(text);
    }

    private Expression parseOptionalRegister(int index) {
        final OperandContext operand = instruction.operand(index);
        check(operand instanceof OperandNameContext, "Non-register operand");
        final String text = operand.getText();
        return text.equals("0") ? expressions.makeZero(i64) : parseRegister(text);
    }

    private IntLiteral parseImmediate(int index) {
        final OperandContext operand = instruction.operand(index);
        check(operand instanceof OperandNameContext, "Non-immediate operand");
        return parseConstant(operand.getText());
    }

    private Label parseLabel(int index) {
        final OperandContext operand = instruction.operand(index);
        check(operand instanceof OperandNameContext, "Non-label operand");
        final String text = operand.getText();
        if (text.matches("[0-9]+[bf]")) {
            final int i = text.length() - 1;
            return declareLabel(text.substring(0, i), text.charAt(i) == 'f');
        }
        return declareLabel(operand.getText());
    }

    private Register parseRegister(String text) {
        final String name = text.toUpperCase();
        final String fullName = name.charAt(0) == 'R' ? name : "R" + name;
        check(fullName.matches("R[0-9]+"), "Invalid register %s", name);
        return function.getOrNewRegister(fullName, i64);
    }

    private IntLiteral parseConstant(String text) {
        return expressions.makeValue(new BigInteger(text), i64);
    }

    private Register cr0neq() {
        return function.getOrNewRegister("CR0NEQ", types.getBooleanType());
    }

    private void append(Event event) {
        events.add(event);
    }

    private void checkOperands(int minCount, int maxCount) {
        final int actualCount = instruction.operand().size();
        check(minCount <= actualCount, "Missing arguments.");
        check(actualCount <= maxCount, "Extra arguments.");
    }
}