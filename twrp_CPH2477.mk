# Release name
PRODUCT_RELEASE_NAME := CPH2477

# Inherit from core and base products
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

# Enable Virtual A/B OTA
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota.mk)

# Inherit device configuration
$(call inherit-product, device/oppo/CPH2477/device.mk)

# Inherit common TWRP/OrangeFox configurations
$(call inherit-product, vendor/twrp/config/common.mk)

# Device identifier
PRODUCT_DEVICE := CPH2477
PRODUCT_NAME := twrp_CPH2477
PRODUCT_BRAND := OPPO
PRODUCT_MODEL := OPPO A17
PRODUCT_MANUFACTURER := OPPO
