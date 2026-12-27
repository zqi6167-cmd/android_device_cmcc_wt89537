#!/system/bin/sh
# Default connectivity check + NTP servers reachable from mainland China.
# Only fills in values that are not set yet so user/runtime settings win.
if [ "$(settings get global captive_portal_http_url)" = "null" ]; then
    settings put global captive_portal_http_url http://connect.rom.miui.com/generate_204
fi
if [ "$(settings get global captive_portal_https_url)" = "null" ]; then
    settings put global captive_portal_https_url https://connect.rom.miui.com/generate_204
fi
if [ "$(settings get global captive_portal_fallback_url)" = "null" ]; then
    settings put global captive_portal_fallback_url http://connect.rom.miui.com/generate_204
fi
if [ "$(settings get global ntp_server)" = "null" ]; then
    settings put global ntp_server ntp.aliyun.com
fi
TZ="$(getprop persist.sys.timezone)"
if [ -z "$TZ" ] || [ "$TZ" = "GMT" ]; then
    setprop persist.sys.timezone Asia/Shanghai
fi
