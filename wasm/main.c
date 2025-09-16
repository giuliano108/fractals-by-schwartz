#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <time.h>
#include <emscripten/emscripten.h>

#define WIDTH 320
#define HEIGHT 200
#define EXTRA_HEIGHT 1
#define FPS_MAX 60L

uint8_t framebuffer[WIDTH*(HEIGHT+EXTRA_HEIGHT)];
uint8_t palette[256*3];

EMSCRIPTEN_KEEPALIVE
uint8_t* get_framebuffer(){ return framebuffer; }

EMSCRIPTEN_KEEPALIVE
uint8_t* get_palette(){ return palette; }

uint8_t sintab(double t) {
    return (uint8_t)ceil(sin(t*2*M_PI/255.0 + M_PI/2.0)*31.0 + 32.0);
}

void stone_line(int y) {
    for (int i=y*WIDTH;i<(y+1)*WIDTH;i++) {
        int16_t r = (rand() % 65536) - 32768;
        int value = (r / (1<<12)) + 1;
        int carryover = (framebuffer[i - WIDTH] + framebuffer[i - WIDTH + 1]) / 2;
        framebuffer[i] = (uint8_t)((value + carryover) & 0xFF);
    }
}

struct timespec last_frametime;

EMSCRIPTEN_KEEPALIVE
void init() {
    srand(time(NULL));

    for (int i=0;i<256;i++){
        palette[i*3 + 0] = sintab(i);
        palette[i*3 + 1] = sintab(i + 63*3 + 32);
        palette[i*3 + 2] = sintab(i + 63*3);
    }

    for (int y=2;y<HEIGHT+1;y++) {
        stone_line(y);
    }

    clock_gettime(CLOCK_MONOTONIC, &last_frametime);
}

EMSCRIPTEN_KEEPALIVE
void tick() {
    struct timespec current_frametime;
    long elapsed;

    clock_gettime(CLOCK_MONOTONIC, &current_frametime);

    elapsed = (current_frametime.tv_sec - last_frametime.tv_sec) * 1000000000L +
              (current_frametime.tv_nsec - last_frametime.tv_nsec);

    if (elapsed < (1000000000L / FPS_MAX)) {
        return;
    }

    for (int y=0;y<HEIGHT;y++) {
        memcpy(framebuffer+(y*320), framebuffer+((y+1)*320), 320);
    }
    stone_line(HEIGHT);

    clock_gettime(CLOCK_MONOTONIC, &last_frametime);
}
