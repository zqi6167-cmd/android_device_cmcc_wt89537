LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_SRC_FILES := wrap_daemon.c
LOCAL_MODULE := camera9-wrap-daemon
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR_EXECUTABLES)
LOCAL_MULTILIB := 32
LOCAL_CFLAGS := -Wall -Werror
LOCAL_LDFLAGS := -fPIE -pie
include $(BUILD_EXECUTABLE)

# camera9-wrap-provider removed: DisplayEventReceiver shim is now compiled into
# android.hardware.camera.provider@2.4-service (see service.cpp) so the HAL
# domain never execs another binary (hal neverallow).
