def register_modules(registry):
    registry.register(
        name = "drivers/soc/qcom/tmecom/tmecom-intf",
        out = "tmecom-intf.ko",
        config = "CONFIG_MSM_TMECOM_QMP",
        srcs = [
            # do not sort
            "drivers/soc/qcom/tmecom/tmecom.c",
            "drivers/soc/qcom/tmecom/tmelog.c",
            "drivers/soc/qcom/tmecom/tmecom.h",
            "include/linux/tmelog.h",
        ],
        deps = [
            # do not sort
            "drivers/mailbox/msm_qmp",
        ],
    )
