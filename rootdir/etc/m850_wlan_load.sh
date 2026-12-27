#!/system/bin/sh
# Load the 4.9 prima WLAN module once WCNSS has been brought up, then hand
# /sys/module/wlan/parameters/fwpath to the wifi user and mark the driver as
# loaded so Android 9's wifi HAL (user wifi) does not try to insmod it again.
LOG_TAG="qcom-wlan"
logi() { /system/bin/log -t "$LOG_TAG" -p i "$*"; }

# First attempt may return immediately if WCNSS is already ready.
/system/bin/insmod /vendor/lib/modules/wlan.ko 2>/dev/null
for i in $(seq 1 30); do
    [ -e /sys/module/wlan/parameters/fwpath ] && break
    sleep 1
    /system/bin/insmod /vendor/lib/modules/wlan.ko 2>/dev/null
done

if [ -e /sys/module/wlan/parameters/fwpath ]; then
    chown wifi wifi /sys/module/wlan/parameters/fwpath
    chmod 0660 /sys/module/wlan/parameters/fwpath
    setprop wlan.driver.status ok
    logi "wlan.ko loaded, fwpath handed to wifi"
else
    logi "wlan.ko not loaded (fwpath missing)"
fi
