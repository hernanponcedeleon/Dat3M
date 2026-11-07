lexer grammar AsmPPCLexer;

LPar : '(' WS?;
RPar : WS? ')';
LineEnd : WS? [\n;] WS?;
Comma : WS? ',' WS?;
Colon : WS? ':' WS?;
ColonColon : '::';
Comment : '#' ~[\n]* ->skip;
Name : ~[ \t\r\n:,();]+;
WS : [ \t\r]+;
