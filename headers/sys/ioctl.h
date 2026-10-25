#ifndef _IOCTL_H
#define _IOCTL_H

#ifdef __cplusplus
extern "C" {
#endif

int ioctl(int fd, int op, void* arg);

#ifdef __cplusplus
}
#endif

#endif
