#pragma once
#include <armv8-m/sys/select.h>
#include "time.h"

int select(int nfds, fd_set* readfds, fd_set* writefds, fd_set* exceptfds, struct timeval* timeout);

