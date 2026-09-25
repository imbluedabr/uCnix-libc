#pragma once
#include "types.h"
#include <armv8-m/sys/wait.h>

pid_t wait(int* wstatus);
pid_t waitpid(pid_t pid, int* wstatus, int options);


