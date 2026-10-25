#ifndef _STDLIB_H
#define _STDLIB_H

#ifdef __cplusplus
extern "C" {
#endif

void reverse(char s[], int length);
int atoi(char *p);
char* itoa(int num, char* str, int base);
int itona(int num, char* str, int size, int base);

#ifdef __cplusplus
}
#endif

#endif

