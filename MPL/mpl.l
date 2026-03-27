%{
#include <stdio.h>
%}

%x COMMENT

%%

"program"       { return PRG_BEGIN; }

"-b-"           { return BLK_START; }
"-s-"           { return BLK_END; }

"tsayi"         { return TYPE_INT; }
"ksayi"         { return TYPE_FLOAT; }
"harf"          { return TYPE_CHAR; }

"??"            { return OP_IF; }
"!?"            { return OP_ELIF; }
"!!"            { return OP_ELSE; }

"->"            { return ARROW; }
"dondur"        { return LOOP_KW; }

"VE"            { return LOGIC_AND; }
"VEYA"          { return LOGIC_OR; }

"=="            { return EQ; }
"!="            { return NEQ; }
"<"             { return LT; }
">"             { return GT; }

[a-zA-Z][a-zA-Z0-9]* { return ID; }
[0-9]+          { return NUM_INT; }
[0-9]+"."[0-9]+ { return NUM_FLOAT; }
\'[a-zA-Z]\'    { return LIT_CHAR; }

"+"             { return PLUS; }
"-"             { return MINUS; }
"*"             { return MULT; }
"/"             { return DIV; }
"^"             { return POWER; }
"'"             { return QUOTE; }
"["             { return LBRACKET; }
"]"             { return RBRACKET; }

"="             { return ASSIGN; }
";"             { return SEMICOLON; }
"("             { return LP; }
")"             { return RP; }

"/*"            { BEGIN(COMMENT); }
<COMMENT>"*/"   { BEGIN(INITIAL); }
<COMMENT>(.|\n) { ; }

[ \t\n]         ;
.               { return yytext[0]; }

%%

int yywrap() { return 1; }