#include "libgen.h"

char* basename(char* path) {
	char* word = path;
    while(*path) {
        if (*path == '/') {
            word = path + 1;
        }
        path++;
    }
    return word;
}


