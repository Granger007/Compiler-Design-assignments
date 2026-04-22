#include <stdio.h>
#include <string.h>
#include "symbol_table.h"

Symbol table[100];
int count = 0;

int getSize(char* type) {
    if(strcmp(type, "int") == 0) return 4;
    if(strcmp(type, "float") == 0) return 4;
    if(strcmp(type, "char") == 0) return 1;
    return 0;
}

int exists(char* name) {
    for(int i = 0; i < count; i++) {
        if(strcmp(table[i].name, name) == 0)
            return 1;
    }
    return 0;
}

void insert(char* name, char* type, char* kind) {
    if(exists(name)) {
        printf("Error: %s already declared\n", name);
        return;
    }

    strcpy(table[count].name, name);
    strcpy(table[count].type, type);
    strcpy(table[count].kind, kind);
    table[count].size = getSize(type);
    count++;
}

void display() {
    printf("\nSymbol Table:\n\n");

    printf("+-----------------+-----------------+-----------------+--------+\n");
    printf("| %-15s | %-15s | %-15s | %-6s |\n", "Name", "Type", "Kind", "Size");
    printf("+-----------------+-----------------+-----------------+--------+\n");

    for(int i = 0; i < count; i++) {
        printf("| %-15s | %-15s | %-15s | %-6d |\n",
            table[i].name,
            table[i].type,
            table[i].kind,
            table[i].size);
    }

    printf("+-----------------+-----------------+-----------------+--------+\n");
}