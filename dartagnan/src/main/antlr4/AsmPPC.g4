grammar AsmPPC;

options {tokenVocab=AsmPPCLexer;}

lines : LineEnd* line (LineEnd+ line)* EOF;
line : label? directive?;
directive : mnemnonic=Name (WS operand (Comma operand)*)?;
operand
    : offset=Name WS? LPar base=Name RPar #operandAddress
    | name #operandName
    ;
label : name Colon;
name : ColonColon? Name (ColonColon Name)* (WS? LPar (name (Comma name)*)? RPar)*;
