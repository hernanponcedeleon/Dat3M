grammar AsmArm;

options {tokenVocab=AsmArmLexer;}

lines : LineEnd* line (LineEnd+ line)* EOF;
line : Label? directive? Comment?;
directive : mnemonic=Name (operand (Comma operand)*)?;
operand
    : Immediate shift? #immediate
    | Register shift? #register
    | RegisterHalf shift? #registerHalf
    | RegisterHalf Comma (Sxtw | Uxtw) #conversion
    | LBracket Register (Comma offset)? RBracket #address
    | Equals? Name #label
    | String #string
    | Number #number
    ;
offset
    : Immediate #offsetImmediate
    | Register #offsetRegister
    | RegisterHalf Comma (Sxtw | Uxtw) #offsetConversion
    ;
shift : Comma (Lsl | Lsr | Asr) Immediate;
