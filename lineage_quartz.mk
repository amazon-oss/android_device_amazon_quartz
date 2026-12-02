#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

# Inherit from device makefile.
$(call inherit-product, device/amazon/quartz/device.mk)

# Inherit some common LineageOS stuff.
$(call inherit-product, vendor/lineage/config/common_full_tablet_wifionly.mk)

PRODUCT_NAME := lineage_quartz
PRODUCT_DEVICE := quartz
PRODUCT_MANUFACTURER := Amazon
PRODUCT_BRAND := Amazon
PRODUCT_MODEL := KFQUWI
PRODUCT_CHARACTERISTICS := tablet

PRODUCT_GMS_CLIENTID_BASE := android-amazon

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="quartz-user 11 RS8338.3358N 0030132739584 amz-p,release-keys" \
    BuildFingerprint=Amazon/quartz/quartz:11/RS8338.3358N/0030132739716:user/amz-p,release-keys \
    DeviceProduct=quartz
