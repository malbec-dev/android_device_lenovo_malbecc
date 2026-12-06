#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit all shared hardware, partition, sepolicy, Wi-Fi and AVB config from
# malbec (TB390FU). device/lenovo/malbec/BoardConfig.mk pins
# DEVICE_PATH := device/lenovo/malbec explicitly, so all shared paths resolve
# without modifying malbec.
include device/lenovo/malbec/BoardConfig.mk

# Strict OTA assertion for the PRC variant (TB376FC).
# Stock ABL verifies the selected DTB's root `region,country` property against
# the device region latched in TrustZone RPMB (`PRC` vs `ROW`) and shuts down
# on mismatch, so recovery must refuse cross-region OTAs.
TARGET_OTA_ASSERT_DEVICE := malbecc,TB376FC

# Original stock PRC device trees extracted verbatim from TB376FC
# (TB376FC_CN_OPEN_USER_Q00012.1_A16_ZUXOS_2.0.10.288_ST_260521), carrying
# `region,country = "PRC"` on the Tuna / Tuna 7 / TunaP DTBs (17-19).
BOARD_PREBUILT_DTBIMAGE_DIR := device/lenovo/malbecc/dtbs/
