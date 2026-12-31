def register_modules(registry):
    registry.register(
        name = "drivers/soc/qcom/tmecom/tmecom-intf",
        out = "tmecom-intf.ko",
        config = "CONFIG_MSM_TMECOM_QMP",
        srcs = [
            # do not sort
            "drivers/soc/qcom/tmecom/tmecom.c",
            "drivers/soc/qcom/tmecom/tmelog.c",
            "drivers/soc/qcom/tmecom/tme_hwkm_master.c",
            "drivers/soc/qcom/tmecom/tmecom.h",
            "drivers/soc/qcom/tmecom/tme_hwkm_master_intf.h",
            "include/linux/tmelog.h",
            "include/linux/tme_hwkm_master.h",
            "include/linux/tme_hwkm_master_defs.h",
        ],
        deps = [
            # do not sort
            "drivers/mailbox/msm_qmp",
        ],
    )
