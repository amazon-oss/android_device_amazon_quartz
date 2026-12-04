#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/amazon/quartz

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := quartz

# Partitions
BOARD_BOOTIMAGE_PARTITION_SIZE := 33554432
BOARD_CACHEIMAGE_PARTITION_SIZE := 566231040
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 41943040

# Partitions (Dynamic)
BOARD_SUPER_PARTITION_GROUPS := main
BOARD_SUPER_PARTITION_SIZE := 3865600000

BOARD_MAIN_PARTITION_LIST := system vendor
BOARD_MAIN_SIZE := 3865600000

ifeq (,$(filter true, $(WITHOUT_RESERVED_SIZE) $(WITH_GMS)))
    BOARD_SYSTEMIMAGE_EXTFS_INODE_COUNT := -1
    BOARD_SYSTEMIMAGE_PARTITION_RESERVED_SIZE := 1073741824
endif

# Inherit from mt8168-common
include device/amazon/mt8168-common/BoardConfigCommon.mk

# Inherit the proprietary files
include vendor/amazon/quartz/BoardConfigVendor.mk
