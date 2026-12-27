# M850 / wt89537 — LineageOS 16.0 product (DRAFT 2026-12-20)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

$(call inherit-product, device/cmcc/wt89537/device.mk)

# Inherit some common LineageOS stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_wt89537
PRODUCT_DEVICE := wt89537
PRODUCT_BRAND := CMCC
PRODUCT_MODEL := M850
PRODUCT_MANUFACTURER := CMDC
TARGET_VENDOR := CMCC
BOARD_VENDOR := CMCC
PRODUCT_GMS_CLIENTID_BASE := android-cmcc

# Do NOT override BUILD_FINGERPRINT with the stock 7.1.2 value: system 与 vendor
# 由同一 16.0 树构建，ro.build.fingerprint 与 ro.vendor.build.fingerprint 必须一致，
# 否则 Build.isBuildConsistent() 失败（vendor image mismatch 弹窗）。
