%{
#include <stdio.h>
%}

%%
"int"|"float"|"char"|"double"|"void"|"if"|"else"|"for"|"while"|"do"|"break"|"continue"|"return"|"switch"|"case"|"default"|"struct"|"typedef"|"union"|"const"|"static"|"sizeof" { printf("KEYWORD        : %s\n", yytext); }

[0-9]+"."[0-9]+ { printf("FLOAT_CONST    : %s\n", yytext); }

[0-9]+ { printf("INT_CONST      : %s\n", yytext); }

\"[^\"]*\" { printf("STRING_LITERAL : %s\n", yytext); }

\'[^\']\' { printf("CHAR_LITERAL   : %s\n", yytext); }

"=="|"!="|"<="|">="|"<"|">" { printf("REL_OP         : %s\n", yytext); }

"=" { printf("ASSIGN_OP      : %s\n", yytext); }

"+"|"-"|"*"|"/"|"%" { printf("ARITH_OP       : %s\n", yytext); }

"&&"|"||"|"!" { printf("LOGICAL_OP     : %s\n", yytext); }

"++"|"--" { printf("INC_DEC_OP     : %s\n", yytext); }

";"|","|"("|")"|"{"|"}"|"["|"]" { printf("PUNCTUATOR     : %s\n", yytext); }

[a-zA-Z_][a-zA-Z0-9_]* { printf("IDENTIFIER     : %s\n", yytext); }

"//".* { }

[ \t\n\r]+ { }

. { printf("UNKNOWN        : %s\n", yytext); }
%%
int main(int argc,char**argv){
if(argc>1) yyin=fopen(argv[1],"r");
yylex();
return 0;
}
int yywrap(){ return 1; }
