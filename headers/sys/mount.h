#ifndef _MOUNT_H
#define _MOUNT_H

#ifdef __cplusplus
extern "C" {
#endif

int mount(const char* source, const char* target, const char* filesystemtype, int mountflags);
int umount(const char* target);

#ifdef __cplusplus
}
#endif

#endif
