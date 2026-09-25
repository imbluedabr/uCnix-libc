#pragma once
#include <armv8-m/sys/fcntl.h>
int open(const char* pathname, int flags);
int openat(int dirfd, const char* pathname, int flags);
int fcntl(int fd, int op, void* arg);

