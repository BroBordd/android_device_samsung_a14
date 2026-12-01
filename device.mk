# ROM-agnostic device makefile. Nothing in here should mention a specific ROM.
LOCAL_PATH := $(call my-dir)

PRODUCT_SHIPPING_API_LEVEL := 33
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Stock dalvik heap values (4 GB class: heapsize 512m / growthlimit 256m) match this makefile; verified in dump/getprop.txt
$(call inherit-product, frameworks/native/build/phone-xhdpi-4096-dalvik-heap.mk)

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += $(LOCAL_PATH)

# Overlays: runtime resource overlays only (rro_overlays/). Static DEVICE_PACKAGE_OVERLAYS
# are not allowed together with PRODUCT_ENFORCE_RRO_TARGETS := *.
PRODUCT_ENFORCE_RRO_TARGETS := *
PRODUCT_PACKAGES += \
    FrameworkResOverlay \
    LineageSDKOverlay \
    SystemUIOverlay \
    TelephonyOverlay \
    WifiOverlay

# Display: 1080x2408
TARGET_SCREEN_HEIGHT := 2408
TARGET_SCREEN_WIDTH := 1080

# fstab / init (the real vendor partition is stock, these are for build-time checks and recovery)
PRODUCT_PACKAGES += fstab.s5e3830
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/etc/fstab.s5e3830:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/first_stage_ramdisk/fstab.s5e3830 \
    $(LOCAL_PATH)/rootdir/etc/fstab.s5e3830:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/fstab.s5e3830 \
    $(LOCAL_PATH)/rootdir/etc/fstab.s5e3830:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.s5e3830

# Vendor/odm text configs copied verbatim from the stock device (see configs/).
# Covers init rc, audio/media/sensor configs, permissions, sysconfig, ueventd.rc.
# Excluded on purpose: selinux/ (built from sepolicy), vintf/ for vendor (DEVICE_MANIFEST_FILE),
# fstab.s5e3830 (above), build.prop (generated), fs_config_*, passwd/group.
# Binary configs and wifi firmware config come from proprietary-files.txt.
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(LOCAL_PATH)/configs/vendor/etc,$(TARGET_COPY_OUT_VENDOR)/etc) \
    $(call find-copy-subdir-files,*,$(LOCAL_PATH)/configs/odm/etc,$(TARGET_COPY_OUT_ODM)/etc)

# Treble / VNDK
PRODUCT_FULL_TREBLE_OVERRIDE := true

# Display: 1080x2408, stock ro.sf.lcd_density=450
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

# Vendor properties taken from stock vendor/build.prop (values the stock vendor expects)
PRODUCT_VENDOR_PROPERTIES += \
    ro.soc.manufacturer=Samsung \
    ro.soc.model=Exynos\ 850 \
    ro.sf.lcd_density=450 \
    wifi.interface=wlan0 \
    aaudio.mmap_policy=2 \
    aaudio.mmap_exclusive_policy=2 \
    aaudio.hw_burst_min_usec=2000 \
    ro.vendor.sec.radio.def_network=9 \
    ro.vendor.epdg.support=true \
    ro.camera.disableJpegR=true \
    persist.sys.sf.color_saturation=1.0 \
    ro.surface_flinger.vsync_event_phase_offset_ns=0 \
    ro.surface_flinger.vsync_sf_event_phase_offset_ns=0 \
    ro.surface_flinger.max_frame_buffer_acquired_buffers=3 \
    ro.surface_flinger.running_without_sync_framework=false \
    ro.surface_flinger.use_content_detection_for_refresh_rate=false \
    ro.telephony.default_cdma_sub=0

# Vendor blobs (optional until extract-files.sh has been run)
$(call inherit-product-if-exists, vendor/samsung/a14/a14-vendor.mk)
