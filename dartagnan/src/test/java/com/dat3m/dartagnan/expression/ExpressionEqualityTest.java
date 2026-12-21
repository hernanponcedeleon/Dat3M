package com.dat3m.dartagnan.expression;

import com.dat3m.dartagnan.expression.type.FloatType;
import com.dat3m.dartagnan.expression.type.IntegerType;
import com.dat3m.dartagnan.expression.type.TypeFactory;
import com.dat3m.dartagnan.program.misc.NonDetValue;
import org.junit.Test;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertNotEquals;

public class ExpressionEqualityTest {

    private static final TypeFactory types = TypeFactory.getInstance();
    private static final ExpressionFactory expressions = ExpressionFactory.getInstance();

    private final IntegerType i8 = types.getIntegerType(8);
    private final IntegerType i32 = types.getIntegerType(32);
    private final FloatType f32 = types.getFloatType(24, 8);
    private final Expression x = new NonDetValue(i8, 0);
    private final Expression f = new NonDetValue(f32, 1);

    @Test
    public void signednessOfIntegerCasts() {
        assertDistinct(expressions.makeIntegerCast(x, i32, true), expressions.makeIntegerCast(x, i32, false));
        assertDistinct(expressions.makeIntegerCast(f, i32, true), expressions.makeIntegerCast(f, i32, false));
    }

    @Test
    public void signednessOfFloatCasts() {
        assertDistinct(expressions.makeFloatCast(x, f32, true), expressions.makeFloatCast(x, f32, false));
    }

    @Test
    public void rangeOfIntegerExtracts() {
        final Expression y = new NonDetValue(i32, 2);
        assertDistinct(expressions.makeIntExtract(y, 0, 7), expressions.makeIntExtract(y, 8, 15));
    }

    @Test
    public void signOfInfinities() {
        assertDistinct(expressions.makePlusInf(f32), expressions.makeMinusInf(f32));
        assertEquals(expressions.makePlusInf(f32), expressions.makePlusInf(f32));
    }

    private static void assertDistinct(Expression e1, Expression e2) {
        assertEquals(e1.getType(), e2.getType());
        assertNotEquals(e1, e2);
    }
}
