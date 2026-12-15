// Reconstructed from Miami retail assembly.
// Gauge::flash toggles the fill every flash period; a full on/off cycle
// resets the accumulated time.

#include "GaugeLayout.h"

void Gauge::flash(double elapsed)
{
    poke();
    blinkElapsed = elapsed + blinkElapsed;
    if (blinkElapsed >= flashPeriod * 2) {
        flashOn = false;
        blinkElapsed = 0.0;
    } else if (blinkElapsed >= flashPeriod) {
        flashOn = true;
    }
}
