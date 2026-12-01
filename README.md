device/samsung/a14 - Galaxy A14 4G (SM-A145F, Exynos 850)
Layout:
  BoardConfig.mk / device.mk   hardware truth, ROM-agnostic
  lineage_a14.mk               thin ROM layer (copy for other ROMs, see rom/README.md)
  rootdir/ vintf/ sepolicy/ overlay/ prebuilt/   copy files in per their README
Kernel: not built here; flash boot/vendor_boot from BroBordd/forksdorff build.sh.
Flash model: dd system/product images into /dev/block/mapper/* (no recovery OTA yet).
