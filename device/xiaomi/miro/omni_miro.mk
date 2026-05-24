#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common Omni stuff.
# change to twrp since OrangeFox uses twrp instead of omni.
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from miro device
$(call inherit-product, device/xiaomi/miro/device.mk)

PRODUCT_DEVICE := miro
PRODUCT_NAME := omni_miro
PRODUCT_BRAND := POCO
PRODUCT_MODEL := 24122RKC7G
PRODUCT_MANUFACTURER := xiaomi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="miodm_miro-user 15 AQ3A.240829.003 OS2.0.109.0.VOMMIXM release-keys"

BUILD_FINGERPRINT := POCO/miro_global/miro:15/AQ3A.240829.003/OS2.0.109.0.VOMMIXM:user/release-keys
