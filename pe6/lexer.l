%{
#include "parser.tab.h"
#include <stdlib.h>
#include <string.h>
%}

%%
[0-9]+      { yylval.str = strdup(yytext); return NUM; }
[a-zA-Z]+   { yylval.str = strdup(yytext); return ID; }

"="         { return '='; }
"+"         { return '+'; }
"*"         { return '*'; }
"\n"        { return '\n'; }

[ \t]+      ;
.           ;
%%

int yywrap() { return 1; }