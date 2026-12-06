#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Keep MALBEC_BRINGUP parity with lineage_malbec.mk (must sit above common_*.mk).
ifneq (,$(filter 0 1 true,$(MALBEC_BRINGUP)))
WITH_ADB_INSECURE := true
endif

# crDroid 13 face unlock opt-in (must sit above common_*.mk).
TARGET_FACE_UNLOCK_SUPPORTED := true

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

# Inherit some common LineageOS / crDroid tablet (Wi-Fi only) stuff.
$(call inherit-product, vendor/lineage/config/common_full_tablet_wifionly.mk)

# Inherit from shared malbec hardware configuration (vanilla; no MindTheGapps).
$(call inherit-product, device/lenovo/malbec/device.mk)

PRODUCT_NAME := lineage_malbecc
PRODUCT_DEVICE := malbecc
PRODUCT_MANUFACTURER := Lenovo
PRODUCT_BRAND := Lenovo
PRODUCT_MODEL := TB376FC

# Keep TB390FU_EEA's Google-certified BuildFingerprint for Play Protect
# certification (TB376FC_PRC is not on Google's certified device list), while
# reporting DeviceName=TB376FC so recovery's `ro.product.device` check enforces
# strict ROW/PRC OTA separation via TARGET_OTA_ASSERT_DEVICE.
PRODUCT_SYSTEM_NAME := TB390FU_EEA
PRODUCT_SYSTEM_DEVICE := TB376FC

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="TB390FU-user 16 BQ2A.250610.001-BP2A.250605.031.A3 18.0.10.335_260618 release-keys" \
    BuildFingerprint=Lenovo/TB390FU_EEA/TB390FU:16/BQ2A.250610.001-BP2A.250605.031.A3/ZUI_18.0.10.335_260618_ROW:user/release-keys \
    DeviceName=$(PRODUCT_SYSTEM_DEVICE) \
    DeviceProduct=$(PRODUCT_SYSTEM_NAME) \
    BuildFlavor=TB390FU-user

PRODUCT_GMS_CLIENTID_BASE := android-lenovo
