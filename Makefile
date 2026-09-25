
ARCH ?= armv8-m
TOOLCHAIN ?= arm-none-eabi

SYSROOT ?= ./sysroot
KERNEL_HEADERS ?= $(SYSROOT)/usr/include/$(ARCH)
LIB_INSTALL_DIR ?= $(SYSROOT)/usr/lib
HDR_INSTALL_DIR ?= $(SYSROOT)/usr/include

include ./libc.mk

CFLAGS += -Os
LDFLAGS += -Os

CSRCS = $(wildcard *.c)
ASRCS = $(wildcard *.S)
HDR = ./headers/*
OBJS = $(CSRCS:%.c=%.o) $(ASRCS:%.S=%.o)

%.o: %.c
	$(TOOLCHAIN)-gcc $(CFLAGS) -c $<

%.o: %.S
	$(TOOLCHAIN)-gcc $(CFLAGS) -c $<

.PHONY: install_hdr install all clean

install_hdr:
	mkdir -p $(HDR_INSTALL_DIR)
	cp -r $(HDR) $(HDR_INSTALL_DIR)

libc.a: install_hdr $(OBJS)
	$(TOOLCHAIN)-ar -rv $@ $(OBJS)


install: libc.a
	mkdir -p $(LIB_INSTALL_DIR)
	cp libc.a $(LIB_INSTALL_DIR)
	cp ./libc.ld $(LIB_INSTALL_DIR)
	cp ./libc.mk $(LIB_INSTALL_DIR)

all: clean install

clean:
	rm *.o

