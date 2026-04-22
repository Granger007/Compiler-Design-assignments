%{
#include <stdio.h>
#include <stdlib.h>

extern int yylex();
extern int line;
extern char *yytext;
extern FILE *yyin;

void yyerror(const char *s);
%}

%token INT FLOAT CHAR DOUBLE
%token IF ELSE DO WHILE FOR
%token SWITCH CASE DEFAULT BREAK
%token ID NUM
%token EQ NE LE GE AND

%left '+' '-'
%left '*' '/'
%left '<' '>' LE GE EQ NE
%left AND
%right '='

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
    | while_stmt
    | for_stmt
    | do_while_stmt
    | switch_stmt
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
    | ID '=' expression
    | ID array_dims
    ;

array_dims
    : '[' NUM ']'
    | array_dims '[' NUM ']'
    ;

assignment
    : ID '=' expression
    ;

if_stmt
    : IF '(' expression ')' statement %prec LOWER_THAN_ELSE
    | IF '(' expression ')' statement ELSE statement
    ;

while_stmt
    : WHILE '(' expression ')' statement
    ;

for_stmt
    : FOR '(' expr_list ';' expression ';' expr_list ')' statement
    ;

expr_list
    : assignment
    | expr_list ',' assignment
    ;

do_while_stmt
    : DO statement WHILE '(' expression ')' ';'
    ;

switch_stmt
    : SWITCH '(' expression ')' '{' case_list '}'
    ;

case_list
    : case_list case_stmt
    | case_stmt
    ;

case_stmt
    : CASE NUM ':' program BREAK ';'
    | DEFAULT ':' program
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
    | expression AND expression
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