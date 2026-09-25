#pragma once
#include "types.h"
#include <armv8-m/sys/statfs.h>

int statfs(const char* path, struct statfs* buf);
int fstatfs(int fd, struct statfs* buf);

