// Wrapper for mm-qcamera-daemon: preload libsensor.so (Android 9 system lib
// copied to /vendor/lib) so libmmcamera2_stats_modules.so can resolve
// android::Sensor::getMaxValue(), then exec the real daemon.
#include <unistd.h>
#include <stdlib.h>

int main(int argc, char **argv) {
    (void)argc;
    setenv("LD_PRELOAD", "/vendor/lib/libsensor.so", 1);
    execv("/vendor/bin/mm-qcamera-daemon.real", argv);
    return 127;
}
