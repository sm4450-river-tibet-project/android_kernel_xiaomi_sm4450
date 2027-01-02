"""Inline SoC techpack kernel modules into the msm kernel image bundle.

CLO's kernel_platform wires the techpack repos in through the full platform
build. A standalone soc-repo checkout has no such wiring, so the vendor .ko
files never reach vendor_boot/vendor_dlkm and the kernel boots without a
display, GPU or touch driver.

Provenance: authored glue (L3). The techpack labels below are the ones the
techpack BUILD files already export for the ravelin/parrot target family, the
same labels `./tools/bazel build` produces standalone.
"""

load("//build/kernel/kleaf:kernel.bzl", "kernel_module_group", "kernel_modules_install")

# Kernel target -> techpack target. The 6.12 kernel renamed the SoC build target
# to ravelin while the techpack repos still call it parrot.
_TECHPACK_TARGET = {
    "ravelin": "parrot",
}

# Techpack module targets per repo. M1 needs display, GPU and touch; camera,
# video and wlan are not wired yet. audio-kernel provides the CLO AudioReach
# stack (parrot_<variant>_modules group) imported from audio-kernel-ar
# audio-kernel-handset.lnx.12.1.r1-rel.
_TECHPACK_MODULES = [
    ("display-drivers", "{tp}_{variant}_msm_drm"),
    ("graphics-kernel", "{tp}_{variant}_msm_kgsl"),
    ("touch-drivers", "{tp}_{variant}_touch_modules"),
    # hdmi_dlkm (audio) links against msm_ext_display exported symbols, so the
    # module has to be part of the merged install (built, depmod'd, shipped).
    ("mm-drivers/msm_ext_display", "{tp}_{variant}_msm_ext_display"),
    ("audio-kernel", "{tp}_{variant}_modules"),
    ("securemsm-kernel", "ravelin_{variant}_smcinvoke_dlkm"),
    ("securemsm-kernel", "ravelin_{variant}_qseecom_dlkm"),
    ("securemsm-kernel", "ravelin_{variant}_tz_log_dlkm"),
    ("securemsm-kernel", "ravelin_{variant}_hdcp_qseecom_dlkm"),
    ("securemsm-kernel", "ravelin_{variant}_qce50_dlkm"),
    ("securemsm-kernel", "ravelin_{variant}_qcedev-mod_dlkm"),
    ("securemsm-kernel", "ravelin_{variant}_qrng_dlkm"),
    ("securemsm-kernel", "ravelin_{variant}_qcrypto-msm_dlkm"),
    ("securemsm-kernel", "ravelin_{variant}_smmu_proxy_dlkm"),
    ("securemsm-kernel", "ravelin_{variant}_tmecom-intf_dlkm"),
]


def has_techpack_modules(msm_target):
    """Whether this SoC target has techpack modules wired in."""
    return msm_target in _TECHPACK_TARGET


def define_techpack_modules(target, msm_target, variant):
    """Emit the merged kernel+techpack module installer for one target variant.

    Args:
        target: the build stem, e.g. "ravelin_perf".
        msm_target: the SoC target name, e.g. "ravelin".
        variant: the build variant, e.g. "perf".
    """
    stem = target
    tp = _TECHPACK_TARGET.get(msm_target)
    if not tp:
        return

    techpack_modules = [
        "//vendor/qcom/opensource/{}:{}".format(repo, tmpl.format(tp=tp, variant=variant))
        for repo, tmpl in _TECHPACK_MODULES
    ]

    kernel_module_group(
        name = "{}_techpack_modules".format(stem),
        srcs = techpack_modules,
    )

    kernel_modules_install(
        name = "{}_merged_modules_install".format(stem),
        kernel_modules = [
            ":{}_all_modules".format(stem),
            ":{}_techpack_modules".format(stem),
        ],
        outs = ["modules.dep"],
    )
