package com.dat3m.dartagnan.expression.aggregates;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.ExpressionKind;
import com.dat3m.dartagnan.expression.ExpressionVisitor;
import com.dat3m.dartagnan.expression.Type;
import com.dat3m.dartagnan.expression.base.BinaryExpressionBase;
import com.dat3m.dartagnan.expression.utils.ExpressionHelper;
import com.google.common.collect.ImmutableList;

import java.util.Objects;

public final class InsertExpr extends BinaryExpressionBase<Type, ExpressionKind.Other> {

    private final ImmutableList<Integer> indices;

    public InsertExpr(Expression aggregate, Iterable<Integer> indices, Expression value) {
        ExpressionHelper.checkSameType(ExpressionHelper.extractType(aggregate.getType(), indices), value.getType());
        super(aggregate.getType(), ExpressionKind.Other.INSERT, aggregate, value);
        this.indices = ImmutableList.copyOf(indices);
    }

    public ImmutableList<Integer> getIndices() { return indices; }

    public Expression getAggregate() { return left; }
    public Expression getInsertedValue() { return right; }

    @Override
    public <T> T accept(ExpressionVisitor<T> visitor) {
        return visitor.visitInsertExpression(this);
    }

    @Override
    public int hashCode() {
        return Objects.hash(super.hashCode(), indices);
    }

    @Override
    public boolean equals(Object obj) {
        return super.equals(obj) && obj instanceof InsertExpr other && indices.equals(other.indices);
    }
}
