package com.dat3m.dartagnan.expression.memory;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.ExpressionKind;
import com.dat3m.dartagnan.expression.ExpressionVisitor;
import com.dat3m.dartagnan.expression.base.UnaryExpressionBase;
import com.dat3m.dartagnan.expression.type.MemoryType;
import com.dat3m.dartagnan.expression.type.TypeFactory;
import com.dat3m.dartagnan.expression.utils.ExpressionHelper;
import com.google.common.base.Preconditions;

import java.util.Objects;

public class MemoryExtract extends UnaryExpressionBase<MemoryType, ExpressionKind> {

    private final int lowBit;
    private final int highBit;

    public MemoryExtract(Expression operand, int lowBit, int highBit) {
        ExpressionHelper.checkExpectedType(operand, MemoryType.class);
        int originalWidth = ((MemoryType) operand.getType()).getBitWidth();
        Preconditions.checkArgument(0 <= lowBit && lowBit <= highBit && highBit < originalWidth);
        super(TypeFactory.getInstance().getMemoryType(highBit - lowBit + 1),
                () -> "MEM_EXTRACT",
                operand);
        this.lowBit = lowBit;
        this.highBit = highBit;
    }
    public boolean isNoop() {
        return isExtractingLowBits() && isExtractingHighBits();
    }

    public boolean isExtractingLowBits() {
        return lowBit == 0;
    }
    public boolean isExtractingHighBits() {
        return operand.getType() instanceof MemoryType t && highBit + 1 == t.getBitWidth();
    }

    public int getLowBit() { return lowBit; }
    public int getHighBit() { return highBit; }

    @Override
    public <T> T accept(ExpressionVisitor<T> visitor) {
        return visitor.visitMemoryExtractExpression(this);
    }

    @Override
    public int hashCode() {
        return Objects.hash(super.hashCode(), lowBit, highBit);
    }

    @Override
    public boolean equals(Object obj) {
        return super.equals(obj) && obj instanceof MemoryExtract other && lowBit == other.lowBit && highBit == other.highBit;
    }
}
