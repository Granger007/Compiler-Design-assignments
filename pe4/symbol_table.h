#ifndef SYMBOL_TABLE_H
#define SYMBOL_TABLE_H

typedef struct {
    char name[50];
    int value;
} Symbol;

void insert(char* name, int value);
int lookup(char* name);
void display();

#endif