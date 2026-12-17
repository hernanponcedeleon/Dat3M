lexer grammar AsmRISCVLexer;

Colon : WS? ':' WS?;
ColonColon : '::';
LPar : '(' WS?;
RPar : WS? ')';
Comment : WS? ';' ~[\n]*;
LineEnd : '\n' WS?;
Comma : WS? ',' WS?;
Name : ('::' | ~[ \t\r:;,()])+;
WS : [ \t\r]+;
