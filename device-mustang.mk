#
# SPDX-FileCopyrightText: 2021 The Android Open-Source Project
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-FileCopyrightText: The Calyx Institute
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_BUILD_IGNORE_APEX_CONTRIBUTION_CONTENTS := true

ALCH3MY_MAINTAINER := Libra420T
ALCH3MY_BUILD_TYPE := OFFICIAL

TARGET_PIXEL_BOOT_ANIMATION_RES := 1080

# Disable Artifact Requirements
DISABLE_ARTIFACT_PATH_REQUIREMENTS := true

# Pixel Device
IS_PIXEL := true

# GMS
WITH_GMS := true
TARGET_DEVICE_HAS_AICORE := true
TARGET_DEVICE_HAS_DEVICE_PERSONALIZATION := true

# Face Unlock
TARGET_FACE_UNLOCK_SUPPORTED := true
TARGET_SUPPORTS_GFU := true

# Supports Blur
TARGET_ENABLE_BLUR := true

# Supports Under Display FingerPrint Sensor
TARGET_HAS_UDFPS := true

# Always use scudo for memory allocator
PRODUCT_USE_SCUDO := true

# Kernel
TARGET_LINUX_KERNEL_VERSION := 6.6
TARGET_KERNEL_DEVICE := muzel
TARGET_KERNEL_PATH := device/google/muzel-kernels
TARGET_KERNEL_DIR := $(TARGET_KERNEL_PATH)/6.6
TARGET_BOARD_KERNEL_HEADERS := $(TARGET_KERNEL_DIR)/kernel-headers
TARGET_PREBUILT_KERNEL := $(TARGET_KERNEL_DIR)/Image.lz4
LOCAL_KERNEL := $(TARGET_KERNEL_DIR)/Image.lz4

LOCAL_PATH := device/google/muzel

ifneq ($(TARGET_BOOTS_16K),true)
PRODUCT_16K_DEVELOPER_OPTION := true
endif

# Inherit from laguna
include device/google/laguna/common.mk

# Audio
PRODUCT_COPY_FILES += \
    frameworks/av/services/audiopolicy/config/default_volume_tables.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/config/default_volume_tables.xml

# Overlays
PRODUCT_PACKAGES += \
    FrameworkResOverlayProductMuzel \
    FrameworkResOverlayVendorMuzel \
    PixelNfcOverlayMuzel \
    SafetyRegulatoryInfoOverlayProductMuzel \
    SystemUIGoogleOverlayVendorMuzel

PRODUCT_PACKAGES += \
    ConnectivityResourcesOverlayMuzelOverride \
    DMServiceOverlayVendorMustang \
    FrameworkResOverlayProductMustang \
    FrameworkResOverlayVendorMustang \
    PixelDisplayServiceOverlayProductMustang \
    PixelNfcOverlayMustang \
    PixelUwbOverlayMT5Muzel \
    PixelUwbOverlayRG5Laguna \
    PixelWifiOverlay2025Mustang \
    SettingsMustangOverlay \
    SystemUIGoogleOverlayVendorMustang \
    Alch3mySettingsMustang

PRODUCT_PACKAGES += \
    ApertureOverlayMustang

# PowerShare
include hardware/google/pixel/powershare/device.mk

# Properties
TARGET_PRODUCT_PROP += $(DEVICE_PATH)/$(DEVICE_CODENAME)/product.prop
TARGET_SYSTEM_EXT_PROP += $(DEVICE_PATH)/$(DEVICE_CODENAME)/system_ext.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/$(DEVICE_CODENAME)/vendor.prop

# Recovery
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/recovery/init.recovery.device.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.mustang.rc

PRODUCT_PACKAGES += \
    init.recovery.muzel.touch.rc

# Satellite
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/conf/allowlist_satellite.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/allowlist_satellite.xml \
    frameworks/native/data/etc/android.hardware.telephony.satellite.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/android.hardware.telephony.satellite.xml

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(DEVICE_PATH)

# Thread HAL
PRODUCT_PACKAGES += \
    com.android.hardware.threadnetwork

$(call soong_config_set,threadnetwork_apex,init_rc_namespace,device/google/muzel)

# VINTF
DEVICE_PRODUCT_COMPATIBILITY_MATRIX_FILE += \
    $(DEVICE_PATH)/vintf/device_framework_matrix_product.xml

# Window extensions
$(call inherit-product, $(SRC_TARGET_DIR)/product/window_extensions.mk)
