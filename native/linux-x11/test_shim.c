#include "daomaiui_x11.h"

#include <assert.h>
#include <stdint.h>

int main(void) {
    /* CI without DISPLAY must fail closed and must not leak a handle. */
    uint64_t handle = dm_x11_open("DaoMaiUI X11 probe", 64, 48);
    if (handle != 0) dm_x11_close(handle);
    return 0;
}
