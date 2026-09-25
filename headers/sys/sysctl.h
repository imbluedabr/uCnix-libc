#pragma once
#include "types.h"
#include <armv8-m/sys/sysctl.h>

int sysctl(int cmd, void* buffer, ssize_t count);

