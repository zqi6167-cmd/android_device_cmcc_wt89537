#
# Copyright (C) 2026 The LineageOS Project
#
# CMCC M850 / wt89537 / M89537AA1  (Qualcomm SDM450 = msm8953)
# LineageOS 16.0 (Android 9) + full Treble — DRAFT (2026-12-20)
#
# 已定决策: D1 9+Treble(VNDK 28) / D2 vendor 1.0 GiB 从 system 尾划(system 3.0 GiB,
# data 不动) / D3 非 SAR 优先 / D4 userdebug+permissive+无 GApps+放宽 VINTF。
# 基线: 8.1 BoardConfig (los/device/cmcc/wt89537) + 16.0 msm8953-common 模板。
#

DEVICE_PATH := device/cmcc/wt89537

TARGET_SPECIFIC_HEADER_PATH := $(DEVICE_PATH)/include

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-a
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := cortex-a53

TARGET_BOARD_PLATFORM := msm8953
TARGET_BOARD_PLATFORM_GPU := qcom-adreno506
TARGET_BOARD_SUFFIX := _64
TARGET_USES_64_BIT_BINDER := true

# ---- Treble (D1/D4) ----
PRODUCT_FULL_TREBLE_OVERRIDE := true
# 9 -> VNDK 28；注意：行内注释会被 make 当成值的一部分（尾随空格），导致 envsetup 报
# "BOARD_VNDK_VERSION: Only current is implemented"，所以下面不带行内注释
BOARD_VNDK_VERSION := current
BOARD_USES_VENDORIMAGE := true
TARGET_COPY_OUT_VENDOR := vendor
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
# 1.0 GiB (p54)
BOARD_VENDORIMAGE_PARTITION_SIZE := 1073741824
# 2026-12-20 构建：设置 PRODUCT_ENFORCE_VINTF_MANIFEST_OVERRIDE := false 会让 config.mk 的
# requirement 判定把 PRODUCT_FULL_TREBLE 反扣成 false（实测 build.prop ro.treble.enabled=false
# 且不建 VNDK），所以这里不覆盖 VINTF 开关，保持 full Treble 为 true；VINTF 强制如需放宽
# 在 Phase 1 之后用 device manifest/matrix 处理。
# PRODUCT_ENFORCE_VINTF_MANIFEST_OVERRIDE := false

# ---- Boot: non-SAR (D3) ----
# 目标：init/fstab/ramdisk 仍在 boot；若 9 启动链强制 SAR 或 boot 几何塞不下再切
# (BOARD_BUILD_SYSTEM_ROOT_IMAGE := true + first-stage mount)。
BOARD_BUILD_SYSTEM_ROOT_IMAGE := false

# ---- Kernel: prebuilt 4.9.188 (M850 DT + wifi; 与 boot r21 同源) ----
# 来源: 8.1 树 kernel49-combo（TARGET_KERNEL_VERSION=4.9, M850_TEST_49+M850_WIFI_49）。
# TODO(16-P1): 对照 tissot 16.0 defconfig 补 eBPF/cgroup 等；必要时改为源码构建。
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/kernel
# vendor/lineage 的 soong 生成器 generated_kernel_includes 会无条件用 TARGET_KERNEL_SOURCE
# 跑 `make -C ... headers_install`（供生成内核头）；此处指向本机 4.9.188 内核源码树。
# （2026-12-20 构建：不设会被展开成 -C 空路径而失败）
TARGET_KERNEL_SOURCE := /home/ds/m850-test/kernel
# 4.9 内核：media-caf 的 vdec/venc/common 靠它加 -D_TARGET_KERNEL_VERSION_49_（用 V4L2_QCOM_CMD_*
# 与 H264_LEVEL_UNKNOWN），不加会在 omx_vdec_v4l2.cpp 报未声明标识符（2026-12-20 构建）
TARGET_KERNEL_VERSION := 4.9
BOARD_KERNEL_BASE := 0x80000000
BOARD_KERNEL_CMDLINE := console=ttyMSM0,115200,n8 androidboot.console=ttyMSM0 androidboot.hardware=qcom msm_rtb.filter=0x237 ehci-hcd.park=3 lpm_levels.sleep_disabled=1 androidboot.bootdevice=7824900.sdhci androidboot.selinux=enforcing
BOARD_KERNEL_IMAGE_NAME := Image.gz-dtb
BOARD_KERNEL_PAGESIZE := 2048
BOARD_MKBOOTIMG_ARGS := --ramdisk_offset 0x01000000 --tags_offset 0x00000100
TARGET_KERNEL_ARCH := arm64
TARGET_KERNEL_HEADER_ARCH := arm64

# boot 几何硬约束：镜像部分必须正好 24,725,504 B (0x1794800)，VB 块在 0x1794800，
# 之后补零到 64 MB。见 EXEC_PLAN 4.6 与 LineageOS_移植总报告 §3.1。

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := MSM8953
TARGET_NO_BOOTLOADER := true

# Audio (HAL 版本 2.0 -> 4.x 属 Phase 2；这里保留 8.1 特性开关，按 16.0 模板裁剪)
AUDIO_FEATURE_ENABLED_ACDB_LICENSE := true
AUDIO_FEATURE_ENABLED_ANC_HEADSET := true
AUDIO_FEATURE_ENABLED_ALAC_OFFLOAD := true
AUDIO_FEATURE_ENABLED_APE_OFFLOAD := true
AUDIO_FEATURE_ENABLED_COMPRESS_VOIP := true
AUDIO_FEATURE_ENABLED_DEV_ARBI := true
AUDIO_FEATURE_ENABLED_EXTN_FORMATS := true
AUDIO_FEATURE_ENABLED_FLAC_OFFLOAD := true
AUDIO_FEATURE_ENABLED_FLUENCE := true
AUDIO_FEATURE_ENABLED_HFP := true
AUDIO_FEATURE_ENABLED_HIFI_AUDIO := true
AUDIO_FEATURE_ENABLED_KPI_OPTIMIZE := true
AUDIO_FEATURE_ENABLED_MULTI_VOICE_SESSIONS := true
AUDIO_FEATURE_ENABLED_PCM_OFFLOAD := true
AUDIO_FEATURE_ENABLED_PCM_OFFLOAD_24 := true
AUDIO_FEATURE_ENABLED_PROXY_DEVICE := true
AUDIO_FEATURE_ENABLED_SPKR_PROTECTION := true
AUDIO_FEATURE_ENABLED_SSR := false
AUDIO_FEATURE_ENABLED_VBAT_MONITOR := true
#AUDIO_FEATURE_ENABLED_VOICE_CONCURRENCY := true
AUDIO_FEATURE_ENABLED_VORBIS_OFFLOAD := true
AUDIO_FEATURE_ENABLED_WMA_OFFLOAD := true
AUDIO_USE_LL_AS_PRIMARY_OUTPUT := true
BOARD_SUPPORTS_SOUND_TRIGGER := true
BOARD_USES_ALSA_AUDIO := true
USE_CUSTOM_AUDIO_POLICY := 1
USE_XML_AUDIO_POLICY_CONF := 1

# Bluetooth
BOARD_BLUETOOTH_BDROID_BUILDCFG_INCLUDE_DIR := $(DEVICE_PATH)/bluetooth
BOARD_HAVE_BLUETOOTH := true
BOARD_HAVE_BLUETOOTH_QCOM := true
BLUETOOTH_HCI_USE_MCT := true

# Camera
USE_DEVICE_SPECIFIC_CAMERA := true
BOARD_QTI_CAMERA_32BIT_ONLY := true

# Charger
BOARD_CHARGER_ENABLE_SUSPEND := true
BOARD_CHARGER_DISABLE_INIT_BLANK := true

# CNE / DPM
BOARD_USES_QCNE := true

# Crypto
TARGET_HW_DISK_ENCRYPTION := true

# Dexpreopt
ifeq ($(HOST_OS),linux)
  ifneq ($(TARGET_BUILD_VARIANT),eng)
    ifeq ($(WITH_DEXPREOPT),)
      WITH_DEXPREOPT := true
    endif
  endif
endif
WITH_DEXPREOPT_BOOT_IMG_ONLY ?= true

# Display (HWC2 + gralloc1; 沿用 8.1 r37+ 迁移结果)
TARGET_USES_HWC2 := true
TARGET_USES_GRALLOC1 := true
MAX_EGL_CACHE_KEY_SIZE := 12*1024
MAX_EGL_CACHE_SIZE := 2048*1024
NUM_FRAMEBUFFER_SURFACE_BUFFERS := 3
OVERRIDE_RS_DRIVER := libRSDriver_adreno.so
TARGET_CONTINUOUS_SPLASH_ENABLED := true
TARGET_USES_C2D_COMPOSITION := true
TARGET_USES_ION := true
USE_OPENGL_RENDERER := true

# Filesystem
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true

# GPS
USE_DEVICE_SPECIFIC_GPS := true
TARGET_NO_RPC := true

# Filesystem config
TARGET_ANDROID_FILESYSTEM_CONFIG_H := $(DEVICE_PATH)/android_filesystem_config.h

# Display panel / touch
TARGET_TAP_TO_WAKE_NODE := "/proc/touchpanel/enable_dt2w"

# Keymaster
TARGET_PROVIDES_KEYMASTER := true

# Media
TARGET_USES_MEDIA_EXTENSIONS := true

# Partitions (D2: GPT p52 system 3.0 GiB / p54 vendor 1.0 GiB / p53 data 24 GiB)
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 67108864
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 3221225472
BOARD_VENDORIMAGE_PARTITION_SIZE := 1073741824
BOARD_USERDATAIMAGE_PARTITION_SIZE := 25799147008
BOARD_CACHEIMAGE_PARTITION_SIZE := 536870912
BOARD_PERSISTIMAGE_PARTITION_SIZE := 33554432
# BOARD_FLASH_BLOCK_SIZE = BOARD_KERNEL_PAGESIZE * 64
BOARD_FLASH_BLOCK_SIZE := 131072
# 挂载点：Gate 1 保留 8.1 的 init.target.rc 手动挂载布局（/persist、/dsp、/firmware、/oem），
# fstab 只加 /vendor；不设 BOARD_ROOT_EXTRA_SYMLINKS（16.0 common 的 /mnt/vendor/persist 等
# Treble 标准路径留到 Phase 2 与 audio/相机一起迁，见 INIT_MIGRATION.md）。

# OTA assert
TARGET_OTA_ASSERT_DEVICE := wt89537,M850

# Peripheral manager
TARGET_PER_MGR_ENABLED := true

# Power
TARGET_POWERHAL_VARIANT := qcom

# Properties
TARGET_SYSTEM_PROP := $(DEVICE_PATH)/system.prop

# Qualcomm
BOARD_USES_QCOM_HARDWARE := true
BOARD_USES_QC_TIME_SERVICES := true
TARGET_USE_SDCLANG := true

# RIL (8.1: BOARD_RIL_CLASS 指向设备 ril/；16.0 模板用 ENABLE_VENDOR_RIL_SERVICE，
# 先保留旧写法，Phase 4 再改)
BOARD_RIL_CLASS := ../../../$(DEVICE_PATH)/ril
TARGET_RIL_VARIANT := caf
TARGET_PROVIDES_QTI_TELEPHONY_JAR := true

# Recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/rootdir/fstab.qcom

# SELinux (9 Treble: 平台 sepolicy 与 vendor sepolicy 分开；8.1 的 legacy-sepolicy.mk
# 在 16.0 不存在，不再 include)
# 2026-12-24: 设备 sepolicy 已按 LOS16 msm8953-common 基线重建并启用（enforcing 调试中）
include device/qcom/sepolicy/sepolicy.mk
BOARD_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy

# HIDL / VINTF
DEVICE_MANIFEST_FILE := $(DEVICE_PATH)/manifest.xml
DEVICE_MATRIX_FILE := $(DEVICE_PATH)/compatibility_matrix.xml

# Wi-Fi
BOARD_HAS_QCOM_WLAN := true
BOARD_HAS_QCOM_WLAN_SDK := true
BOARD_HOSTAPD_DRIVER := NL80211
BOARD_HOSTAPD_PRIVATE_LIB := lib_driver_cmd_qcwcn
BOARD_WLAN_DEVICE := qcwcn
BOARD_WPA_SUPPLICANT_DRIVER := NL80211
BOARD_WPA_SUPPLICANT_PRIVATE_LIB := lib_driver_cmd_qcwcn
WIFI_DRIVER_FW_PATH_AP := "ap"
WIFI_DRIVER_FW_PATH_STA := "sta"
WPA_SUPPLICANT_VERSION := VER_0_8_X
WIFI_DRIVER_MODULE_PATH := /vendor/lib/modules/wlan.ko
WIFI_DRIVER_MODULE_NAME := wlan
WIFI_DRIVER_MODULE_ARG := con_mode=0

# Inherit from the proprietary version
-include vendor/cmcc/wt89537/BoardConfigVendor.mk
