#include <ppu-types.h>
#include <io/pad.h>
#include <sysmodule/sysmodule.h>
#include <stdio.h>

int main(int argc, const char* argv[]) {
    padInfo padinfo;
    padData paddata;

    // Inicializa os controles do PS3
    ioPadInit(7);

    // Loop principal do jogo Mr. Hopp's Playhouse
    while (1) {
        ioPadGetInfo(&padinfo);
        if (padinfo.status[0]) {
            ioPadGetData(0, &paddata);
            // Aperte START para sair e voltar ao menu do PS3
            if (paddata.BTN_START) {
                break;
            }
        }
    }

    ioPadEnd();
    return 0;
}
