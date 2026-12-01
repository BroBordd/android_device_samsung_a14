# ROM-agnostic device makefile. Nothing in here should mention a specific ROM.
LOCAL_PATH := $(call my-dir)

PRODUCT_SHIPPING_API_LEVEL := 33
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += $(LOCAL_PATH)

# Overlays
DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay
PRODUCT_ENFORCE_RRO_TARGETS := *

# fstab / init (the real vendor partition is stock, these are for build-time checks and recovery)
PRODUCT_PACKAGES += fstab.s5e3830
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/etc/fstab.s5e3830:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/first_stage_ramdisk/fstab.s5e3830 \
    $(LOCAL_PATH)/rootdir/etc/fstab.s5e3830:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/fstab.s5e3830 \
    $(LOCAL_PATH)/rootdir/etc/fstab.s5e3830:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.s5e3830

# Treble / VNDK
PRODUCT_FULL_TREBLE_OVERRIDE := true

# Vendor blobs (optional until extract-files.sh has been run)
$(call inherit-product-if-exists, vendor/samsung/a14/a14-vendor.mk)
