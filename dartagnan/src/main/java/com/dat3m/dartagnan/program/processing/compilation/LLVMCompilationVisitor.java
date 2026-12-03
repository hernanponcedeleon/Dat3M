package com.dat3m.dartagnan.program.processing.compilation;

import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.expression.ExpressionFactory;
import com.dat3m.dartagnan.expression.Type;
import com.dat3m.dartagnan.expression.type.AggregateType;
import com.dat3m.dartagnan.expression.type.TypeFactory;
import com.dat3m.dartagnan.program.Function;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;
import com.dat3m.dartagnan.program.event.EventFactory;
import com.dat3m.dartagnan.program.event.lang.llvm.LLVMEventVisitor;
import com.dat3m.dartagnan.program.event.lang.llvm.LlvmCmpXchg;

import java.util.List;

import static com.google.common.base.Verify.verify;

// We have this extra interface for LLVM to provide some utility methods.
// TODO: In the future we will want to move this class into the LLVM package, however,
//  the current code structure does not allow this due to package visibility restrictions.
interface LLVMCompilationVisitor extends LLVMEventVisitor<List<Event>> {

    @Override
    default List<Event> visitLlvmCmpXchg(LlvmCmpXchg e) {
        return compileLlvmCmpXchg(e, (Compiler.Visitor)this);
    }

    // Splits the aggregate result of the compare-exchange for newLlvmCmpXchg.
    private List<Event> compileLlvmCmpXchg(LlvmCmpXchg e, Compiler.Visitor visitor) {
        final Function funcToBeCompiled = visitor.funcToBeCompiled;
        final ExpressionFactory expressions = visitor.expressions;
        final TypeFactory types = visitor.types;

        final Type resultType = e.getResultRegister().getType();
        verify(resultType instanceof AggregateType t && t.getFields().size() == 2, "Invalid result type of '%s'", e);
        final AggregateType type = (AggregateType) resultType;
        final Register oldValue = funcToBeCompiled.newUniqueRegister("LlvmCmpXchg.oldValue", e.getExpectedValue().getType());
        final Register success = funcToBeCompiled.newUniqueRegister("LlvmCmpXchg.success", types.getBooleanType());
        final Expression r0 = expressions.makeCast(oldValue, type.getFields().get(0).type());
        final Expression r1 = expressions.makeCast(success, type.getFields().get(1).type());
        final Expression expected = e.getExpectedValue();
        final Expression newValue = e.getStoreValue();
        return EventFactory.eventSequence(
                newLlvmCmpXchg(oldValue, success, e.getAddress(), expected, newValue, e.getMo(), e.isStrong()),
                EventFactory.newLocal(e.getResultRegister(), expressions.makeConstruct(type, List.of(r0, r1)))
        );
    }

    default List<Event> newLlvmCmpXchg(Register oldValue, Register success, Expression address, Expression expected,
                                         Expression newValue, String mo, boolean strong) {
        throw new UnsupportedOperationException("Compilation of LlvmCmpXchg by %s.".formatted(getClass()));
    }

}
