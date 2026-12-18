#include <io/pad.h>
#include <stdio.h>

int main(int argc, const char* argv[]) {
    padInfo padinfo;
    padData paddata;

    ioPadInit(7);

    while (1) {
        ioPadGetInfo(&padinfo);
        if (padinfo.status[0]) {
            ioPadGetData(0, &paddata);
            if (paddata.BTN_START) {
                break;
            }
        }
    }

    ioPadEnd();
    return 0;
}
