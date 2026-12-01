Adding another ROM (crDroid, Evolution X, PixelOS, AOSP...):
1. cp lineage_a14.mk <rom>_a14.mk
2. Replace the vendor/lineage inherit with the ROM's own common product makefile.
3. Rename PRODUCT_NAME and add it to AndroidProducts.mk.
4. Add the ROM's lunch name to COMMON_LUNCH_CHOICES.
Nothing else changes: BoardConfig.mk and device.mk stay ROM-agnostic.
