
ARCH ?= armv8-m
TOOLCHAIN ?= arm-none-eabi

SYSROOT ?= ./sysroot
KERNEL_HEADERS ?= $(SYSROOT)/include/$(ARCH)
LIB_INSTALL_DIR ?= $(SYSROOT)/lib
HDR_INSTALL_DIR ?= $(SYSROOT)/include

include ./libc.mk

CFLAGS += -Os
LDFLAGS += -Os

CSRCS = $(wildcard *.c)
HDR = ./headers/*
OBJS = $(CSRCS:%.c=%.o)

%.o: %.c
	$(TOOLCHAIN)-gcc $(CFLAGS) -c $<

crt0.o: crt0.S
	$(TOOLCHAIN)-gcc $(ASFLAGS) -c crt0.S

.PHONY: install_hdr install all clean

install_hdr:
	mkdir -p $(HDR_INSTALL_DIR)
	cp -r $(HDR) $(HDR_INSTALL_DIR)

libc.a: install_hdr $(OBJS)
	$(TOOLCHAIN)-ar -rv $@ $(OBJS)

install: libc.a crt0.o
	mkdir -p $(LIB_INSTALL_DIR)
	cp libc.a $(LIB_INSTALL_DIR)
	cp crt0.o $(LIB_INSTALL_DIR)
	cp ./libc.ld $(LIB_INSTALL_DIR)
	cp ./libc.mk $(LIB_INSTALL_DIR)

all: clean install

clean:
	rm -f $(OBJS) libc.a

