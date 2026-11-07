grammar AsmRISCV;

options {tokenVocab=AsmRISCVLexer;}

lines : (Comment? LineEnd)* line ((Comment? LineEnd)+ line)* (Comment? LineEnd)* Comment? EOF;
line : label? directive?;
directive : mnemonic=Name (WS operand (Comma operand)*)?;
operand
    : offset=Name? WS? LPar base=Name RPar #operandAddress
    | name #operandName
    ;
label : name Colon;
name : Name (WS? LPar (name (Comma name)*)? RPar)*;
