grammar AsmX86;

options {tokenVocab=AsmX86Lexer;}

lines : LineEnd* line (LineEnd+ line)* EOF;
line : (label Colon)? directive?;
directive : mnemnonic=Name (operand (Comma operand)*)?;
operand
    : Type? LBracket base (opDisplacement=op displacement)? (opIndex=op index (Ast align)? )? RBracket #addressIntel
    | displacement? LPar base (Comma index (Comma align)?)? RPar #addressAtt
    | register #operandRegister
    | Immediate #operandImmediate
    | number #operandNumber
    | label #operandLabel
    ;
base : register | label;
displacement : number | Name op number | Name;
index : register;
align : Number;
number : Minus? Number;
register : Register;
label : Name par?;
op : Plus | Minus;
par : LPar (term (Comma term)*)? RPar;
term : par | ColonColon? Name par? term?;
