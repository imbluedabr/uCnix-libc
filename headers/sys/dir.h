#pragma once
#include <armv8-m/sys/dir.h>
int readdir(int fd, struct dirent* buf, int count);

