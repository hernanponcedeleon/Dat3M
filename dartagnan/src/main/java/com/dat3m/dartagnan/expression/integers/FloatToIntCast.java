package com.dat3m.dartagnan.expression.integers;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.ExpressionVisitor;
import com.dat3m.dartagnan.expression.base.CastExpressionBase;
import com.dat3m.dartagnan.expression.type.FloatType;
import com.dat3m.dartagnan.expression.type.IntegerType;
import com.dat3m.dartagnan.expression.utils.ExpressionHelper;

import java.util.Objects;

public final class FloatToIntCast extends CastExpressionBase<IntegerType, FloatType> {

    private final boolean isSigned;

    public FloatToIntCast(IntegerType targetType, Expression operand, boolean isSigned) {
        ExpressionHelper.checkExpectedType(operand, FloatType.class);
        super(targetType, operand);
        this.isSigned = isSigned;
    }

    public boolean isSigned() { return isSigned; }

    @Override
    public <T> T accept(ExpressionVisitor<T> visitor) {
        return visitor.visitFloatToIntCastExpression(this);
    }

    @Override
    public int hashCode() {
        return Objects.hash(super.hashCode(), isSigned);
    }

    @Override
    public boolean equals(Object obj) {
        return super.equals(obj) && obj instanceof FloatToIntCast other && isSigned == other.isSigned;
    }
}
