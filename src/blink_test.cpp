#include "Particle.h"

SYSTEM_MODE(MANUAL);

void setup() {
    RGB.control(true);
}

void loop() {
    RGB.color(255, 0, 255);
    delay(500);

    RGB.color(0, 0, 0);
    delay(500);
}