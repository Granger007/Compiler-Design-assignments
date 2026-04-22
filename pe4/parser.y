%{
#include <stdio.h>
#include <string.h>
#include "symbol_table.h"

void yyerror(char *s);
int yylex();
%}

%union {
    int num;
    char id[50];
}

%token <num> NUM
%token <id> ID
%type <num> expr

%left '+'
%left '*'

%%

input:
    input stmt '\n'
    | stmt '\n'
;

stmt:
    ID '=' expr {
        insert($1, $3);
    }
;

expr:
      expr '+' expr { $$ = $1 + $3; }
    | expr '*' expr { $$ = $1 * $3; }
    | NUM           { $$ = $1; }
    | ID            { $$ = lookup($1); }
;

%%

void yyerror(char *s) {
    printf("Error: %s\n", s);
}

int main() {
    printf("Enter expressions:\n");
    yyparse();
    display();
    return 0;
}