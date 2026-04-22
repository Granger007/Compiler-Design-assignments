#ifndef SYMBOL_TABLE_H
#define SYMBOL_TABLE_H

typedef struct {
    char name[50];
    char type[20];
    char kind[20];
    int size; 
} Symbol;

void insert(char* name, char* type, char* kind);
void display();
int getSize(char* type);


#endif