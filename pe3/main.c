#include <stdio.h>
#include "symbol_table.h"

int yylex();

int main() {
    printf("Enter C declarations:\n");
    yylex();
    display();
    return 0;
}