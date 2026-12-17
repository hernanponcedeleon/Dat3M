lexer grammar AsmX86Lexer;

Comma : ',';
LBracket : '[';
RBracket : ']';
LPar : '(';
RPar : ')';
ColonColon : '::';
Colon : ':';
Plus : '+';
Minus : '-';
Ast : '*';
AttRegister : '%' [A-Za-z]+;
Immediate : '$' Minus? Number;
Number : [0-9]+ | '0' [Xx] [0-9A-Fa-f]+;
LineEnd : (';' .*?)? '\n';
Type : ([Bb] [Yy] [Tt] [Ee] | [DQdq]? [Ww] [Oo] [Rr] [Dd]) [ ] [Pp] [Tt] [Rr];
Register
    : [ERer]? ([A-Da-d] [Xx] | [BSbs] [Pp] | [DSds] [Ii]) // 32-bit general purpose, prefix E -> 32 bits, R -> 64 bits.
    | [A-Da-d] [HLhl] // high and low byte-sized views.
    | [Rr] [0-9]+ [Dd]? // 64-bit general purpose registers, suffix D -> 32 bits.
    ;
Name : [._A-Za-z] [._0-9A-Za-z]*;
WS : [ \t\r]+ ->skip;
