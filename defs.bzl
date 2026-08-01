load("//build/kernel/kleaf:kernel.bzl", "kernel_module")

def aml_w2l_module(name, kernel_build, deps = None):
    kernel_module(
        name = name,
        srcs = ["//vendor/amlogic/amlogic-drivers/w2l:w2l_srcs"],
        makefile = ["//vendor/amlogic/amlogic-drivers/w2l:Makefile"],
        deps = deps,
        outs = [
            "w2l.ko",
            "w2l_comm.ko",
        ],
        kernel_build = kernel_build,
    )
