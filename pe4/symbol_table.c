#include <stdio.h>
#include <string.h>
#include "symbol_table.h"

Symbol table[100];
int count = 0;

void insert(char* name, int value) {
    for(int i = 0; i < count; i++) {
        if(strcmp(table[i].name, name) == 0) {
            table[i].value = value;
            return;
        }
    }
    strcpy(table[count].name, name);
    table[count].value = value;
    count++;
}

int lookup(char* name) {
    for(int i = 0; i < count; i++) {
        if(strcmp(table[i].name, name) == 0)
            return table[i].value;
    }
    printf("Error: %s not declared\n", name);
    return 0;
}

void display() {
    printf("\nSymbol Table:\n");
    for(int i = 0; i < count; i++) {
        printf("%s = %d\n", table[i].name, table[i].value);
    }
}