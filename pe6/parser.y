%{
#include <stdio.h>
#include <string.h>
#include "ic.h"

void yyerror(char *s);
int yylex();
%}

%union {
    char* str;
}

%token <str> NUM ID
%type <str> expr

%left '+'
%left '*'

%%

input:
    stmt '\n'
;

stmt:
    ID '=' expr {
        gen("=", $3, "-", $1);
    }
;

expr:
      expr '+' expr {
          char* temp = newTemp();
          gen("+", $1, $3, temp);
          $$ = temp;
      }
    | expr '*' expr {
          char* temp = newTemp();
          gen("*", $1, $3, temp);
          $$ = temp;
      }
    | NUM {
          $$ = $1;
      }
    | ID {
          $$ = $1;
      }
;

%%

void yyerror(char *s) {
    printf("Error: %s\n", s);
}

int main() {
    printf("Enter expression:\n");
    yyparse();
    return 0;
}