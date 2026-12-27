// Wrapper for android.hardware.camera.provider@2.4-service: preload
// libder_compat.so (7.1 DisplayEventReceiver default ctor shim), then exec the
// real service.
#include <unistd.h>
#include <stdlib.h>

int main(int argc, char **argv) {
    (void)argc;
    setenv("LD_PRELOAD", "/vendor/lib/libder_compat.so", 1);
    execv("/vendor/bin/hw/android.hardware.camera.provider@2.4-service.real", argv);
    return 127;
}
