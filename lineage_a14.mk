# ROM layer for LineageOS. Keep this file THIN: only ROM-specific inherits and naming.
# For another ROM, copy this file to <rom>_a14.mk, swap the two inherits below, and list it
# in AndroidProducts.mk.

# ROM-specific base (swap this per ROM)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/non_ab_device.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Device (ROM-agnostic)
$(call inherit-product, device/samsung/a14/device.mk)

PRODUCT_NAME := lineage_a14
PRODUCT_DEVICE := a14
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-A145F
PRODUCT_MANUFACTURER := samsung

PRODUCT_SYSTEM_DEVICE := a14
PRODUCT_SYSTEM_NAME := a14nsxx
PRODUCT_SYSTEM_BRAND := samsung
PRODUCT_SYSTEM_MANUFACTURER := samsung
PRODUCT_SYSTEM_MODEL := SM-A145F

PRODUCT_GMS_CLIENTID_BASE := android-samsung-ss

# Identify as the stock A145F build (taken from ro.vendor.build.fingerprint in dump/getprop.txt).
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="a14nsxx-user 14 UP1A.231005.007 A145FXXU4BWK8 release-keys" \
    BuildFingerprint=samsung/a14nsxx/a14:14/UP1A.231005.007/A145FXXU4BWK8:user/release-keys \
    DeviceProduct=a14nsxx \
    SystemName=a14nsxx
