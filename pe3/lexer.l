%{
#include "symbol_table.h"
#include <string.h>

char current_type[20];
%}

%%
int     { strcpy(current_type, "int"); }
float   { strcpy(current_type, "float"); }
char    { strcpy(current_type, "char"); }

[a-zA-Z_][a-zA-Z0-9_]* {
    insert(yytext, current_type, "variable");
}

";"     { }
","     { }
"("     { }
")"     { }
"{"     { }
"}"     { }

[ \t\n]+  ;
.         ;
%%

int yywrap() { return 1; }