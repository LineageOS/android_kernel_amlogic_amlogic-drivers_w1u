load("//build/kernel/kleaf:kernel.bzl", "kernel_module")

def aml_w1u_module(name, kernel_build, deps = None):
    kernel_module(
        name = name,
        srcs = ["//vendor/amlogic/amlogic-drivers/w1u:w1u_srcs"],
        makefile = ["//vendor/amlogic/amlogic-drivers/w1u:Makefile"],
        deps = deps,
        outs = [
            "w1u.ko",
            "w1u_comm.ko",
        ],
        kernel_build = kernel_build,
    )
