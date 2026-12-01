# One entry per ROM. Adding a new ROM = add a <rom>_a14.mk here (see rom/README.md).
# Everything hardware-related lives in device.mk + BoardConfig.mk and never changes per ROM.
PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/lineage_a14.mk

COMMON_LUNCH_CHOICES := \
    lineage_a14-user \
    lineage_a14-userdebug \
    lineage_a14-eng
