#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/amazon/quartz

# Inherit from the common tree
include device/amazon/mt8168-common/BoardConfigCommon.mk

# Partitions
BOARD_PRODUCTIMAGE_MINIMAL_PARTITION_RESERVED_SIZE := true
-include vendor/lineage/config/BoardConfigReservedSize.mk

BOARD_BOOTIMAGE_PARTITION_SIZE := 33554432
BOARD_CACHEIMAGE_PARTITION_SIZE := 566231040
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 41943040
BOARD_SUPER_PARTITION_SIZE := 3865600000

# Partitions (Dynamic)
BOARD_MAIN_PARTITION_LIST := product system system_ext vendor
BOARD_MAIN_SIZE := 3863502848
BOARD_SUPER_PARTITION_GROUPS := main

BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := ext4

TARGET_COPY_OUT_PRODUCT := product
TARGET_COPY_OUT_SYSTEM_EXT := system_ext

# Inherit the proprietary files
include vendor/amazon/quartz/BoardConfigVendor.mk
