package com.dat3m.dartagnan.frontend.llvm.asm;

import com.dat3m.dartagnan.exception.ParsingException;
import com.dat3m.dartagnan.expression.Expression;
import com.dat3m.dartagnan.program.Function;
import com.dat3m.dartagnan.program.Register;
import com.dat3m.dartagnan.program.event.Event;
import org.antlr.v4.runtime.CharStream;

import java.util.List;
import java.util.Optional;

/**
 * Parsers for inline assembly of the supported architectures.
 */
public enum ParserAsm {
    ARM, RISCV, PPC, X86;

    public Optional<List<Event>> tryParse(CharStream asmCode, Function llvmFunction, Register resultRegister, List<Expression> arguments) {
        try {
            List<Event> events = this.parse(asmCode, llvmFunction, resultRegister, arguments);
            return (events != null) ? Optional.of(events) : Optional.empty();
        } catch (ParsingException _) {
            return Optional.empty();
        }
    }

    private List<Event> parse(CharStream asmCode, Function llvmFunction, Register returnRegister,
                              List<Expression> llvmArguments) {
        return switch (this) {
            case ARM -> VisitorAsmArm.parse(asmCode, llvmFunction, returnRegister, llvmArguments);
            case RISCV -> VisitorAsmRISCV.parse(asmCode, llvmFunction, returnRegister, llvmArguments);
            case PPC -> VisitorAsmPPC.parse(asmCode, llvmFunction, returnRegister, llvmArguments);
            case X86 -> VisitorAsmX86.parse(asmCode, llvmFunction, returnRegister, llvmArguments);
        };
    }
}
