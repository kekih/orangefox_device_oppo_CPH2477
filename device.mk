LOCAL_PATH := device/oppo/CPH2477

# Dynamic partitions & A/B
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Update engine & boot control tools for recovery
PRODUCT_PACKAGES += \
	update_engine_sideload \
	android.hardware.boot@1.2-impl \
	android.hardware.boot@1.2-impl.recovery \
	android.hardware.boot@1.2-service \
	bootctrl

# Recovery fstab & twrp.flags & init.rc
PRODUCT_COPY_FILES += \
	$(LOCAL_PATH)/recovery/root/system/etc/recovery.fstab:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/recovery.fstab \
	$(LOCAL_PATH)/recovery/root/system/etc/twrp.flags:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/twrp.flags \
	$(LOCAL_PATH)/recovery/root/init.recovery.mt6765.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.mt6765.rc
