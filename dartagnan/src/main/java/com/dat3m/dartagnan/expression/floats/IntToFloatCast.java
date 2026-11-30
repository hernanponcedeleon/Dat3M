package com.dat3m.dartagnan.expression.floats;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.ExpressionVisitor;
import com.dat3m.dartagnan.expression.base.CastExpressionBase;
import com.dat3m.dartagnan.expression.type.FloatType;
import com.dat3m.dartagnan.expression.type.IntegerType;
import com.dat3m.dartagnan.expression.utils.ExpressionHelper;

import java.util.Objects;

public final class IntToFloatCast extends CastExpressionBase<FloatType, IntegerType> {

    private final boolean isSigned;

    public IntToFloatCast(FloatType targetType, Expression operand, boolean isSigned) {
        ExpressionHelper.checkExpectedType(operand, IntegerType.class);
        super(targetType, operand);
        this.isSigned = isSigned;
    }

    public boolean isSigned() { return isSigned; }

    @Override
    public <T> T accept(ExpressionVisitor<T> visitor) {
        return visitor.visitIntToFloatCastExpression(this);
    }

    @Override
    public int hashCode() {
        return Objects.hash(super.hashCode(), isSigned);
    }

    @Override
    public boolean equals(Object obj) {
        return super.equals(obj) && obj instanceof IntToFloatCast other && isSigned == other.isSigned;
    }
}
