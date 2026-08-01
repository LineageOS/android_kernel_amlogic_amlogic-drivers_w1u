KERNEL_SRC ?= /lib/modules/$(shell uname -r)/build
M ?= $(shell pwd)

ifeq ($(O),)
out_dir := .
else
out_dir := $(O)
endif

# The driver is built out of a subdirectory, the same way the Amlogic wifi
# build framework does it: w1u_build_path = project_w1u/vmac, w1u_args empty.
# That Makefile already provides "modules", "modules_install" and "clean", so
# the goal is forwarded unchanged.
DRIVER_DIR := project_w1u/vmac
DRIVER_KO_DIR := project_w1u/vmac
DRIVER_KOS := w1u.ko w1u_comm.ko
DRIVER_ARGS := 

modules modules_install clean:
	$(MAKE) -C $(KERNEL_SRC)/$(M)/$(DRIVER_DIR) M=$(M)/$(DRIVER_DIR) KERNEL_SRC=$(KERNEL_SRC) \
		$(DRIVER_ARGS) $(@)
	if [ -e $(out_dir)/$(M)/$(DRIVER_DIR)/Module.symvers ]; then \
		ln -sf $(out_dir)/$(M)/$(DRIVER_DIR)/Module.symvers $(out_dir)/$(M)/Module.symvers; \
	fi
	for ko in $(DRIVER_KOS); do \
		if [ -e $(out_dir)/$(M)/$(DRIVER_KO_DIR)/$$ko ]; then \
			ln -sf $(out_dir)/$(M)/$(DRIVER_KO_DIR)/$$ko $(out_dir)/$(M)/$$ko; \
		fi; \
	done
