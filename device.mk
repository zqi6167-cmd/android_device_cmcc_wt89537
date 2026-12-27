# M850 / wt89537 LineageOS 16.0 device.mk — DRAFT (2026-12-20)
#
# 基线: 8.1 device.mk (los/device/cmcc/wt89537) + 16.0 msm8953-common 模板。
# 目标: Treble 独立 /vendor (1 GiB) + system (3 GiB), 非 SAR, permissive, 无 GApps。
# 标 TODO(16-*) 的地方是 Phase 1/2 要逐项落实/验证的移植点，见 NOTES.md。
#
# 路径约定: 属于 vendor 的配置/库/firmware 一律用 $(TARGET_COPY_OUT_VENDOR)=vendor；
#           8.1 里的 "system/vendor/..." 目标在这里全部改写。

# ---- Vendor blobs ----
# TODO(16-P0/P1): 由 8.1 vendor/cmcc/wt89537 重生成 16.0 版：
#   - wt89537-vendor.mk 里 797 条 "system/vendor/..." 目标需改为 "vendor/..."
#   - LOCAL_PROPRIETARY_MODULE 预编译模块在 vendor image 模式下自动进 /vendor
#   - vendor/etc 下 manifest 片段(apps/hals) 合并进 DEVICE_MANIFEST_FILE
$(call inherit-product-if-exists, vendor/cmcc/wt89537/wt89537-vendor.mk)

# 4.9 kernel 的 wlan.ko：8.1 在 system/vendor/lib/modules，这里进 vendor 镜像
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/kernel49-wlan.ko:$(TARGET_COPY_OUT_VENDOR)/lib/modules/wlan.ko

# ---- Overlays ----
DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay
# TODO(16-P1): overlay/vendor/cmsdk 在 16.0 已无 vendor/cmsdk，构建时看是否告警/移除

# ---- Screen ----
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xxhdpi
TARGET_SCREEN_HEIGHT := 1920
TARGET_SCREEN_WIDTH := 1080

# ---- Permissions ----
# 9/Treble: 硬件特性 XML 放 /vendor/etc/permissions；Vulkan 从 8.1 的 1_0_3 改为 1_1
#（vendor 内 V7 driver + LOS16 loader 已支持 1.1，见 r41 工作）
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.audio.low_latency.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.audio.low_latency.xml \
    frameworks/native/data/etc/android.hardware.bluetooth.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth.xml \
    frameworks/native/data/etc/android.hardware.bluetooth_le.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth_le.xml \
    frameworks/native/data/etc/android.hardware.camera.flash-autofocus.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.flash-autofocus.xml \
    frameworks/native/data/etc/android.hardware.camera.front.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.front.xml \
    frameworks/native/data/etc/android.hardware.fingerprint.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.fingerprint.xml \
    frameworks/native/data/etc/android.hardware.location.gps.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.location.gps.xml \
    frameworks/native/data/etc/android.hardware.nfc.hce.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.nfc.hce.xml \
    frameworks/native/data/etc/android.hardware.nfc.hcef.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.nfc.hcef.xml \
    frameworks/native/data/etc/android.hardware.nfc.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.nfc.xml \
    frameworks/native/data/etc/com.android.nfc_extras.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/com.android.nfc_extras.xml \
    frameworks/native/data/etc/com.nxp.mifare.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/com.nxp.mifare.xml \
    frameworks/native/data/etc/android.hardware.opengles.aep.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.opengles.aep.xml \
    frameworks/native/data/etc/android.hardware.sensor.accelerometer.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.accelerometer.xml \
    frameworks/native/data/etc/android.hardware.sensor.compass.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.compass.xml \
    frameworks/native/data/etc/android.hardware.sensor.gyroscope.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.gyroscope.xml \
    frameworks/native/data/etc/android.hardware.sensor.light.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.light.xml \
    frameworks/native/data/etc/android.hardware.sensor.proximity.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.proximity.xml \
    frameworks/native/data/etc/android.hardware.sensor.stepcounter.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.stepcounter.xml \
    frameworks/native/data/etc/android.hardware.sensor.stepdetector.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.stepdetector.xml \
    frameworks/native/data/etc/android.hardware.telephony.cdma.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.telephony.cdma.xml \
    frameworks/native/data/etc/android.hardware.telephony.gsm.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.telephony.gsm.xml \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.jazzhand.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.touchscreen.multitouch.jazzhand.xml \
    frameworks/native/data/etc/android.hardware.usb.accessory.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.usb.accessory.xml \
    frameworks/native/data/etc/android.hardware.usb.host.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.usb.host.xml \
    frameworks/native/data/etc/android.hardware.vulkan.compute-0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.vulkan.compute-0.xml \
    frameworks/native/data/etc/android.hardware.vulkan.level-0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.vulkan.level-0.xml \
    frameworks/native/data/etc/android.hardware.vulkan.version-1_1.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.vulkan.version-1_1.xml \
    frameworks/native/data/etc/android.hardware.wifi.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.wifi.xml \
    frameworks/native/data/etc/android.hardware.wifi.direct.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.wifi.direct.xml \
    frameworks/native/data/etc/android.software.midi.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.software.midi.xml \
    frameworks/native/data/etc/android.software.print.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.software.print.xml \
    frameworks/native/data/etc/android.software.sip.voip.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.software.sip.voip.xml \
    frameworks/native/data/etc/handheld_core_hardware.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/handheld_core_hardware.xml \
    $(LOCAL_PATH)/rootdir/vendor_dirs/firmware_mnt/.keep:$(TARGET_COPY_OUT_VENDOR)/firmware_mnt/.keep \
    $(LOCAL_PATH)/rootdir/vendor_dirs/dsp/.keep:$(TARGET_COPY_OUT_VENDOR)/dsp/.keep \

# ---- Audio ----
# TODO(16-P2): 8.1 是 audio@2.0/effect@2.0；9 需升到 audio@4.x/effect@4.x。
# 下面按 msm8953-common 16.0 的包名先写（audio@4.0-impl + audio@2.0-service 组合
# 见 common），真正可用依赖 16.0 audio-caf（audio.primary.msm8953 源码）+ M850 校准。
PRODUCT_PACKAGES += \
    android.hardware.audio@4.0-impl \
    android.hardware.audio@2.0-service \
    android.hardware.audio.effect@4.0-impl \
    android.hardware.soundtrigger@2.1-impl \
    audio.a2dp.default \
    audio.primary.msm8953 \
    audio.r_submix.default \
    audio.usb.default \
    libaudio-resampler \
    libqcomvisualizer \
    libqcomvoiceprocessing \
    libqcompostprocbundle \
    libaacwrapper \
    tinymix

# 音频配置（16.0 统一放 /vendor/etc；8.1 的 system/etc + system/vendor/etc 双份已废弃）
# TODO(16-P2): 9 需要 audio_effects.xml（HAL2+）与 audio_policy_configuration.xml 配套；
# 8.1 的 mixer/平台 info 先原样带过去，音频移植时用 msm8953-common 16.0 校准合并。
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/audio/audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_configuration.xml \
    $(TOPDIR)frameworks/av/services/audiopolicy/config/a2dp_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/a2dp_audio_policy_configuration.xml \
    $(TOPDIR)frameworks/av/services/audiopolicy/config/audio_policy_volumes.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_volumes.xml \
    $(TOPDIR)frameworks/av/services/audiopolicy/config/default_volume_tables.xml:$(TARGET_COPY_OUT_VENDOR)/etc/default_volume_tables.xml \
    $(TOPDIR)frameworks/av/services/audiopolicy/config/r_submix_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/r_submix_audio_policy_configuration.xml \
    $(TOPDIR)frameworks/av/services/audiopolicy/config/usb_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/usb_audio_policy_configuration.xml \
    $(LOCAL_PATH)/audio/audio_output_policy.conf:$(TARGET_COPY_OUT_VENDOR)/etc/audio_output_policy.conf \
    $(LOCAL_PATH)/audio/audio_platform_info.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_platform_info.xml \
    $(LOCAL_PATH)/audio/audio_platform_info_extcodec.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_platform_info_extcodec.xml \
    $(LOCAL_PATH)/audio/mixer_paths.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths.xml \
    $(LOCAL_PATH)/audio/mixer_paths_mtp.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_mtp.xml \
    $(LOCAL_PATH)/audio/mixer_paths_wcd9335.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_wcd9335.xml \
    $(LOCAL_PATH)/audio/mixer_paths_wcd9330.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_wcd9330.xml \
    $(LOCAL_PATH)/audio/mixer_paths_wcd9326.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_wcd9326.xml \
    $(LOCAL_PATH)/audio/wt_cust_audio.xml:$(TARGET_COPY_OUT_VENDOR)/etc/wt_cust_audio.xml \
    $(LOCAL_PATH)/audio/aanc_tuning_mixer.txt:$(TARGET_COPY_OUT_VENDOR)/etc/aanc_tuning_mixer.txt \
    $(LOCAL_PATH)/audio/sound_trigger_mixer_paths.xml:$(TARGET_COPY_OUT_VENDOR)/etc/sound_trigger_mixer_paths.xml \
    $(LOCAL_PATH)/audio/sound_trigger_mixer_paths_wcd9335.xml:$(TARGET_COPY_OUT_VENDOR)/etc/sound_trigger_mixer_paths_wcd9335.xml

# ---- Camera ----
# 16.0 仍接受 camera.provider@2.4（legacy/0）；Phase 3 真机验证。
# 注意（2026-12-20 构建）：device/camera 的 7.1.2 QCamera2 源码在 16.0 下被 disable（Android.mk → .disabled），
# camera.msm8953.so / libmm-qcamera 不再从 device 树源码构建，改由 overlay16 的相机 r28e 包提供
# （vendor/lib/hw/camera.msm8953.so 等，见 overlay16/README.md #4）。Snap 与 HIDL 壳仍从 16 源码构建。
PRODUCT_PACKAGES += \
    Snap \
    android.hardware.camera.provider@2.4-impl \
    android.hardware.camera.provider@2.4-service \
    camera.device@1.0-impl \
    camera.device@3.2-impl \
    camera.device@3.3-impl \
    camera9-wrap-daemon

# 7.1 camera daemon / HAL compatibility system libs (32-bit, copied to /vendor/lib).
# Provider loads the DisplayEventReceiver shim internally since Android 9
# forbids hal domains from executing another binary (execute_no_trans).
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/camera9compat/prebuilt/libbinder.so:$(TARGET_COPY_OUT_VENDOR)/lib/libbinder.so \
    $(LOCAL_PATH)/camera9compat/prebuilt/libbufferhubqueue.so:$(TARGET_COPY_OUT_VENDOR)/lib/libbufferhubqueue.so \
    $(LOCAL_PATH)/camera9compat/prebuilt/libcamera_client.so:$(TARGET_COPY_OUT_VENDOR)/lib/libcamera_client.so \
    $(LOCAL_PATH)/camera9compat/prebuilt/libgui.so:$(TARGET_COPY_OUT_VENDOR)/lib/libgui.so \
    $(LOCAL_PATH)/camera9compat/prebuilt/libpdx_default_transport.so:$(TARGET_COPY_OUT_VENDOR)/lib/libpdx_default_transport.so \
    $(LOCAL_PATH)/camera9compat/prebuilt/libsensor.so:$(TARGET_COPY_OUT_VENDOR)/lib/libsensor.so \
    $(LOCAL_PATH)/camera9compat/prebuilt/libstdc++.so:$(TARGET_COPY_OUT_VENDOR)/lib/libstdc++.so \
    $(LOCAL_PATH)/camera9compat/prebuilt/libqomx_core.so:$(TARGET_COPY_OUT_VENDOR)/lib/libqomx_core.so

# ---- Display (HWC2 + gralloc1 + composer@2.1 + SDM/V7/Vulkan) ----
# 沿用 8.1 r41-r43 的软件栈；具体 overlay（V7/SDM/Vulkan/相机 r28e/VENC+libgpustats）
# 由 r43 的 overlay 脚本产物按 16.0 路径迁入 vendor（见 NOTES.md "overlay 迁移"）。
PRODUCT_PACKAGES += \
    gralloc.msm8953 \
    hwcomposer.msm8953 \
    android.hardware.graphics.composer@2.1 \
    android.hardware.graphics.composer@2.1-impl \
    android.hardware.graphics.composer@2.1-service \
    libhwc2on1adapter \
    libgrallocutils \
    libsdmcore \
    libsdmutils \
    libqdutils \
    libqservice \
    libgpu_tonemapper \
    libdrmutils \
    vendor.display.config@1.0_vendor \
    vendor.display.config@1.1_vendor \
    android.hardware.graphics.mapper@2.0-impl \
    android.hardware.graphics.allocator@2.0-impl \
    android.hardware.graphics.allocator@2.0-service \
    memtrack.msm8953 \
    liboverlay \
    libjni_livedisplay \
    libtinyxml

# ---- Ebtables ----
PRODUCT_PACKAGES += \
    ebtables \
    ethertypes \
    libebtc

# ---- Fingerprint ----
PRODUCT_PACKAGES += \
    android.hardware.biometrics.fingerprint@2.1-service.wt89537

PRODUCT_COPY_FILES += \
    vendor/cmcc/wt89537/proprietary/lib64/hw/fpsensor_fingerprint.default.so:$(TARGET_COPY_OUT_VENDOR)/lib64/hw/fpsensor_fingerprint.default.so \
    $(LOCAL_PATH)/fingerprint/prebuilt/libjnigraphics.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libjnigraphics.so \
    $(LOCAL_PATH)/fingerprint/prebuilt/libstdc++.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libstdc++.so

# ---- Keymaster 3.0 ----
PRODUCT_PACKAGES += \
    android.hardware.keymaster@3.0-impl \
    android.hardware.keymaster@3.0-service

# ---- GPS ----
# TODO(16-P4): 9 需要 android.hardware.gnss@1.0 服务（gps.msm8953 / libgnss）。
# 2026-12-20 构建：device/gps 的 7.1.2 GPS 源码在 16.0 下被 disable（gps/Android.mk → .disabled，
# 其 libloc_core 用 LOCAL_COPY_HEADERS 被 9 的 VNDK 规则拒绝）；Gate 1 先不带 gps.msm8953/libgnsspps，
# Phase 4 用 msm8953-common 16.0 的 gnss 方案重做（gnss@1.0-impl-qti + libgnss 等）。
PRODUCT_PACKAGES += \
    libcurl

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/gps/flp.conf:$(TARGET_COPY_OUT_VENDOR)/etc/flp.conf \
    $(LOCAL_PATH)/gps/gps.conf:$(TARGET_COPY_OUT_VENDOR)/etc/gps.conf \
    $(LOCAL_PATH)/gps/izat.conf:$(TARGET_COPY_OUT_VENDOR)/etc/izat.conf \
    $(LOCAL_PATH)/gps/lowi.conf:$(TARGET_COPY_OUT_VENDOR)/etc/lowi.conf \
    $(LOCAL_PATH)/gps/sap.conf:$(TARGET_COPY_OUT_VENDOR)/etc/sap.conf \
    $(LOCAL_PATH)/gps/xtwifi.conf:$(TARGET_COPY_OUT_VENDOR)/etc/xtwifi.conf

# ---- Input (9/Treble: 设备配置优先从 /vendor/usr 读) ----
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/keylayout/msg2856a.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/msg2856a.kl \
    $(LOCAL_PATH)/keylayout/gpio-keys.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/gpio-keys.kl \
    $(LOCAL_PATH)/keylayout/uinput-fpsensor.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/uinput-fpsensor.kl \
    $(LOCAL_PATH)/keylayout/radio_frequence.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/radio_frequence.kl \
    $(LOCAL_PATH)/keylayout/qwerty.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/qwerty.kl \
    $(LOCAL_PATH)/keychars/qwerty.kcm:$(TARGET_COPY_OUT_VENDOR)/usr/keychars/qwerty.kcm \
    $(LOCAL_PATH)/idc/qwerty.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/qwerty.idc

# ---- IRQ / IRSC ----
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/msm_irqbalance.conf:$(TARGET_COPY_OUT_VENDOR)/etc/msm_irqbalance.conf \
    $(LOCAL_PATH)/configs/sec_config:$(TARGET_COPY_OUT_VENDOR)/etc/sec_config

# ---- Lights ----
PRODUCT_PACKAGES += \
    lights.msm8953 \
    android.hardware.light@2.0-impl \
    android.hardware.light@2.0-service

# ---- Media ----
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/media_codecs.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs.xml \
    $(LOCAL_PATH)/configs/media_codecs_8953_v1.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_8953_v1.xml \
    $(LOCAL_PATH)/configs/media_codecs_performance.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_performance.xml \
    $(LOCAL_PATH)/configs/media_codecs_performance_8953_v1.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_performance_8953_v1.xml \
    $(LOCAL_PATH)/configs/media_profiles.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles.xml \
    $(LOCAL_PATH)/configs/media_profiles.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles_V1_0.xml \
    $(LOCAL_PATH)/configs/media_profiles_8953_v1.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles_8953_v1.xml \
    frameworks/av/media/libstagefright/data/media_codecs_google_audio.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_google_audio.xml \
    frameworks/av/media/libstagefright/data/media_codecs_google_telephony.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_google_telephony.xml \
    frameworks/av/media/libstagefright/data/media_codecs_google_video.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_google_video.xml

# 9 的 mediacodec minijail seccomp：需要 r43 的六项扩展（sysinfo/sendto/recvfrom/
# getcwd/inotify_init1/inotify_add_watch），否则 libgpustats/PQ 路径 SIGABRT
# TODO(16-P2): 从 r43 staging 的 /vendor/etc/seccomp_policy/mediacodec.policy 取来放到
# $(LOCAL_PATH)/configs/seccomp_policy/mediacodec.policy 并在此 COPY（当前先不写死路径）。

# ---- OMX ----
PRODUCT_PACKAGES += \
    libc2dcolorconvert \
    libOmxAacEnc \
    libOmxAmrEnc \
    libOmxCore \
    libOmxEvrcEnc \
    libOmxQcelp13Enc \
    libOmxSwVencHevc \
    libOmxVdec \
    libOmxVenc \
    libstagefrighthw

# ---- Power / Memtrack HIDL ----
# Gate 1 (2026-12-21): vendor manifest declares power@1.1 / memtrack@1.0 as hwbinder but
# 8.1 vendor tree had no HIDL service binaries -> system_server blocks forever in libhidl
# Waiter (AMS.<init> -> Debug.getDirtyPagesPid -> memtrack_proc_get; batterystats -> IPower).
# AOSP default services load power.default.so / memtrack.msm8953.so from vendor/lib64/hw.
PRODUCT_PACKAGES += \
    power.msm8953 \
    android.hardware.power@1.1-service-qti \
    android.hardware.memtrack@1.0-impl \
    android.hardware.memtrack@1.0-service \
    android.hardware.vibrator@1.0-impl \
    android.hardware.vibrator@1.0-service \
    android.hardware.gatekeeper@1.0-impl \
    android.hardware.gatekeeper@1.0-service \
    vendor.lineage.trust@1.0-service \
    vendor.lineage.power@1.0 \
    vendor.lineage.trust@1.0 \
    android.hardware.usb@1.0-service

# ---- DRM (clearkey HIDL 1.1) ----
# 2026-12-26: 9 的 mediadrmserver 在 DrmHal::makeDrmFactories 找不到任何已注册工厂时，
# 回退 IDrmFactory::getService("default") 会永久阻塞，使 MediaDrm.native_setup 卡死
# （DevCheck 系统页一直转圈）。这里补齐 AOSP clearkey HIDL 1.1 服务（实例 clearkey），
# 与 device manifest 中 android.hardware.drm 1.1 声明对应。
PRODUCT_PACKAGES += \
    android.hardware.drm@1.1-service.clearkey

# ---- QMI ----
PRODUCT_PACKAGES += \
    libjson

# ---- Ramdisk (非 SAR: init/fstab/rc 都进 boot ramdisk 的 root/) ----
# TODO(16-P1): 9 的 init 语法/导入规则变化需逐项核对（import 路径、vendor init 位置、
# service 定义），若走不通再按 16.0 common 的 rootdir/Android.mk 模块化方式。
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/fstab.qcom:root/fstab.qcom \
    $(LOCAL_PATH)/rootdir/m850_zram.sh:root/m850_zram.sh \
    $(LOCAL_PATH)/rootdir/init.qcom.rc:root/init.qcom.rc \
    $(LOCAL_PATH)/rootdir/init.target.rc:root/init.target.rc \
    $(LOCAL_PATH)/rootdir/ueventd.qcom.rc:root/ueventd.qcom.rc \
    $(LOCAL_PATH)/rootdir/init.qcom.usb.rc:root/init.qcom.usb.rc \
    $(LOCAL_PATH)/rootdir/init.msm.usb.configfs.rc:root/init.msm.usb.configfs.rc \
    $(LOCAL_PATH)/rootdir/init.carrier.rc:root/init.carrier.rc \
    $(LOCAL_PATH)/rootdir/init.qcom.factory.rc:root/init.qcom.factory.rc \
    $(LOCAL_PATH)/rootdir/init.qcom.sh:root/init.qcom.sh \
    $(LOCAL_PATH)/rootdir/init.qcom.usb.sh:root/init.qcom.usb.sh \
    $(LOCAL_PATH)/rootdir/init.qcom.class_core.sh:root/init.qcom.class_core.sh \
    $(LOCAL_PATH)/rootdir/init.qcom.early_boot.sh:root/init.qcom.early_boot.sh \
    $(LOCAL_PATH)/rootdir/init.qcom.sensors.sh:root/init.qcom.sensors.sh \
    $(LOCAL_PATH)/rootdir/init.qcom.syspart_fixup.sh:root/init.qcom.syspart_fixup.sh \
    $(LOCAL_PATH)/rootdir/init.class_main.sh:root/init.class_main.sh \
    $(LOCAL_PATH)/rootdir/init.mdm.sh:root/init.mdm.sh

# ---- RIL / Telephony ----
PRODUCT_PACKAGES += \
    librmnetctl \
    libcnefeatureconfig \
    libxml2

PRODUCT_PACKAGES += \
    qti-telephony-common

PRODUCT_BOOT_JARS += \
    telephony-ext

# ---- Sensors ----
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/sensors/hals.conf:$(TARGET_COPY_OUT_VENDOR)/etc/sensors/hals.conf \
    $(LOCAL_PATH)/configs/sensors/sensor_def_qcomdev.conf:$(TARGET_COPY_OUT_VENDOR)/etc/sensors/sensor_def_qcomdev.conf

PRODUCT_PACKAGES += \
    android.hardware.sensors@1.0-impl \
    android.hardware.sensors@1.0-service \
    libsensorndkbridge

# ---- CPU governor / init hooks ----
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/init.m850.rc:system/etc/init/init.m850.rc

# ---- Thermal ----
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/thermal-engine.conf:$(TARGET_COPY_OUT_VENDOR)/etc/thermal-engine.conf

# ---- Touch firmware (MStar msg2856a) ----
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/firmware/hbtp/hbtpcfg.dat:$(TARGET_COPY_OUT_VENDOR)/etc/firmware/hbtp/hbtpcfg.dat \
    $(LOCAL_PATH)/configs/firmware/hbtp/qtc800s_dsp.bin:$(TARGET_COPY_OUT_VENDOR)/etc/firmware/hbtp/qtc800s_dsp.bin

# ---- WiFi ----
PRODUCT_PACKAGES += \
    android.hardware.wifi@1.0-service \
    libcld80211 \
    libqsap_sdk \
    libQWiFiSoftApCfg \
    libwpa_client \
    hostapd \
    dhcpcd.conf \
    wificond \
    wpa_supplicant \
    wpa_supplicant.conf

# WCNSS/prima 固件统一放 /vendor/firmware/wlan/prima（init.target.rc 建 /lib/firmware -> /vendor/firmware）
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/wifi/hostapd.accept:$(TARGET_COPY_OUT_VENDOR)/etc/hostapd/hostapd.accept \
    $(LOCAL_PATH)/wifi/hostapd.deny:$(TARGET_COPY_OUT_VENDOR)/etc/hostapd/hostapd.deny \
    $(LOCAL_PATH)/wifi/hostapd_default.conf:$(TARGET_COPY_OUT_VENDOR)/etc/hostapd/hostapd_default.conf \
    $(LOCAL_PATH)/wifi/p2p_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/p2p_supplicant_overlay.conf \
    $(LOCAL_PATH)/wifi/wpa_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/wpa_supplicant_overlay.conf \
    $(LOCAL_PATH)/wifi/fstman.ini:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/fstman.ini \
    $(LOCAL_PATH)/wifi/WCNSS_qcom_cfg.ini:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/WCNSS_qcom_cfg.ini \
    $(LOCAL_PATH)/wifi/prima/WCNSS_cfg.dat:$(TARGET_COPY_OUT_VENDOR)/firmware/wlan/prima/WCNSS_cfg.dat \
    $(LOCAL_PATH)/wifi/prima/WCNSS_qcom_wlan_nv.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/wlan/prima/WCNSS_qcom_wlan_nv.bin \
    $(LOCAL_PATH)/wifi/prima/WCNSS_wlan_dictionary.dat:$(TARGET_COPY_OUT_VENDOR)/firmware/wlan/prima/WCNSS_wlan_dictionary.dat \
    $(LOCAL_PATH)/wifi/WCNSS_qcom_cfg.ini:$(TARGET_COPY_OUT_VENDOR)/firmware/wlan/prima/WCNSS_qcom_cfg.ini

# ---- Public libraries ----
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/public.libraries.txt:$(TARGET_COPY_OUT_VENDOR)/etc/public.libraries.txt

# ---- Phase 4 baseband (2026-12-22): pm-proxy disabled ----
# 8.1 pm-proxy lacks DT_NEEDED liblog.so and exits under user system on 9.
# It is optional for modem/RIL bring-up; per_mgr alone is sufficient.

# ---- Bluetooth (8.1 已修复: bt.sh + HIDL bluetooth@1.0 + libbt-vendor) ----
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/etc/init.qcom.bt.sh:$(TARGET_COPY_OUT_VENDOR)/bin/init.qcom.bt.sh \
    $(LOCAL_PATH)/rootdir/etc/btnvtool-conf.sh:$(TARGET_COPY_OUT_VENDOR)/bin/btnvtool-conf.sh \
    $(LOCAL_PATH)/rootdir/etc/m850_net_defaults.sh:$(TARGET_COPY_OUT_VENDOR)/bin/m850_net_defaults.sh

PRODUCT_PACKAGES += \
    android.hardware.bluetooth@1.0-impl \
    android.hardware.bluetooth@1.0-service \
    libbt-vendor

# ---- NFC (8.1 已修复: 源码 NfcNci + HIDL nfc@1.0 + PN553 HAL) ----
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/libnfc-brcm.conf:system/etc/libnfc-brcm.conf

# Android 9 AOSP system/nfc (NfcNci) reads libnfc-nci.conf from /odm/etc,
# /vendor/etc, /product/etc or /etc (system/nfc/src/adaptation/nfc_config.cc).
# Strict KEY=VALUE parser; if the file is missing NfcConfig::loadConfig()
# CHECK-aborts -> com.android.nfc crash loop.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/libnfc-nci.conf:$(TARGET_COPY_OUT_VENDOR)/etc/libnfc-nci.conf

PRODUCT_PACKAGES += \
    NfcNci \
    android.hardware.nfc@1.0-impl \
    android.hardware.nfc@1.0-service

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/nfc/nfc_nci.default.so:$(TARGET_COPY_OUT_VENDOR)/lib64/hw/nfc_nci.default.so

# ---- VNDK ----
PRODUCT_PACKAGES += \
    vndk-sp

# ---- Phase 4 baseband: IRadioConfig@1.0 (declared in manifest.xml) ----
# Without this service UiccController blocks in IRadioConfig.getService() on
# EVENT_RADIO_AVAILABLE and com.android.phone ANRs every 20 seconds.
PRODUCT_PACKAGES += \
    android.hardware.radio.config@1.0-service

# Legacy property override for WMS/SystemUI (ensures nav bar before framework overlay update)
PRODUCT_PROPERTY_OVERRIDES += qemu.hw.mainkeys=0
