%{
#include "parser.tab.h"
#include <stdlib.h>
#include <string.h>
%}

%%
[0-9]+      { yylval.num = atoi(yytext); return NUM; }
[a-zA-Z]+   { strcpy(yylval.id, yytext); return ID; }

"="         { return '='; }
"+"         { return '+'; }
"*"         { return '*'; }
"\n"        { return '\n'; }

[ \t]+      ;
.           ;
%%

int yywrap() { return 1; }