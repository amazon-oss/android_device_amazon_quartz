#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/amazon/quartz

# Inherit from the common tree
include device/amazon/mt8168-common/BoardConfigCommon.mk

# Partitions
BOARD_BOOTIMAGE_PARTITION_SIZE := 33554432
BOARD_CACHEIMAGE_PARTITION_SIZE := 566231040
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 41943040

# Inherit the proprietary files
include vendor/amazon/quartz/BoardConfigVendor.mk
