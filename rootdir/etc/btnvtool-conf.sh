#!/system/bin/sh
# Program the BT controller BD address from the factory /persist/bluetooth/.bdaddr
# (btnvtool -O would generate a random NV on userdebug builds, and the modem QMI
# BD_ADDR read is unavailable until radio works).
BD="$(cat /persist/bluetooth/.bdaddr 2>/dev/null | tr -d '\r\n')"
if [ -n "$BD" ]; then
    /vendor/bin/btnvtool -b "$(echo "$BD" | tr ':' '.')"
else
    /vendor/bin/btnvtool -O
fi
