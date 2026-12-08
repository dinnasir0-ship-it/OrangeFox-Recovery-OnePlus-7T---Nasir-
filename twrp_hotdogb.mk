#
# Copyright (C) 2024 The OrangeFox Recovery Project
#
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit common OrangeFox / TWRP product config
$(call inherit-product-if-exists, vendor/twrp/config/common.mk)
$(call inherit-product-if-exists, vendor/recovery/config/common.mk)

# Inherit device configuration
$(call inherit-product, device/oneplus/hotdogb/device.mk)

# Product properties
PRODUCT_DEVICE := hotdogb
PRODUCT_NAME := twrp_hotdogb
PRODUCT_BRAND := OnePlus
PRODUCT_MODEL := OnePlus 7T
PRODUCT_MANUFACTURER := OnePlus
PRODUCT_RELEASE_NAME := OnePlus7T

PRODUCT_GMS_CLIENTID_BASE := android-oneplus

PRODUCT_SYSTEM_PROPERTY_OVERRIDES += \
    ro.display.series=OnePlus 7T \
    ro.product.board=msmnile \
    ro.board.platform=msmnile \
    vendor.gatekeeper.disable_spu=true \
    ro.adb.secure=0 \
    ro.boot.dynamic_partitions=true \
    ro.build.ab_update=true
