%{
#include <stdio.h>
#include <stdlib.h>

extern int yylex();
extern int line;
extern char *yytext;
extern FILE *yyin;

void yyerror(const char *s);
%}

/* Tokens */

%token INT FLOAT CHAR DOUBLE
%token IF ELSE DO WHILE
%token ID NUM
%token EQ NE LE GE

/* Operator precedence */

%left '+' '-'
%left '*' '/'
%left '<' '>' LE GE EQ NE
%right '='

/* Resolve dangling else */

%nonassoc LOWER_THAN_ELSE
%nonassoc ELSE

%%

program
    : program statement
    | statement
    ;

statement
    : declaration
    | assignment ';'
    | if_stmt
    | do_while_stmt
    | block
    ;

block
    : '{' program '}'
    ;

declaration
    : type declarator_list ';'
    ;

type
    : INT
    | FLOAT
    | CHAR
    | DOUBLE
    ;

declarator_list
    : declarator
    | declarator_list ',' declarator
    ;

declarator
    : ID
    ;

assignment
    : ID '=' expression
    ;

/* FIXED IF-ELSE RULE */

if_stmt
    : IF '(' expression ')' statement %prec LOWER_THAN_ELSE
    | IF '(' expression ')' statement ELSE statement
    ;

do_while_stmt
    : DO statement WHILE '(' expression ')' ';'
    ;

expression
    : expression '+' expression
    | expression '-' expression
    | expression '*' expression
    | expression '/' expression
    | expression '<' expression
    | expression '>' expression
    | expression LE expression
    | expression GE expression
    | expression EQ expression
    | expression NE expression
    | '(' expression ')'
    | ID
    | NUM
    ;

%%

void yyerror(const char *s)
{
    printf("Syntax error at line %d near token '%s'\n", line, yytext);
}

int main(int argc, char **argv)
{
    if(argc > 1)
    {
        FILE *fp = fopen(argv[1], "r");
        if(!fp)
        {
            printf("Error: Cannot open file %s\n", argv[1]);
            return 1;
        }
        yyin = fp;
    }

    if(!yyparse())
        printf("Syntax valid.\n");

    return 0;
}