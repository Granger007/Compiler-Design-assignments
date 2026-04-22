#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "ic.h"

int tempCount = 1;

char* newTemp() {
    char* temp = (char*)malloc(10);
    sprintf(temp, "t%d", tempCount++);
    return temp;
}

void gen(char* op, char* arg1, char* arg2, char* result) {
    printf("(%s, %s, %s, %s)\n", op, arg1, arg2, result);
}