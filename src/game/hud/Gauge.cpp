// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/Gauge.cpp. See src/game/world/WCH-LICENSE.txt.
// Miami adds timed flashing (triggerFlash/update/flash), a clip rectangle
// for the fill and an optional overlay frame.

#include "GaugeLayout.h"

// Timer reached through Application+0x179bc, then +32; slot +16 returns
// the current time in milliseconds.
class ITimer {
public:
    virtual void unobservedSlot0();
    virtual void unobservedSlot4();
    virtual void unobservedSlot8();
    virtual void unobservedSlot12();
    virtual unsigned int getTime();
};

struct ApplicationDevice {
    unsigned char unobserved0[32];
    ITimer* timer; // +32
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unobserved0[0x179bc];
    ApplicationDevice* device; // +0x179bc
};

void Gauge::setPercentage(float percentage)
{
    const float width = fillWidth;
    fillRight = static_cast<int>(width - width * percentage);
}

void Gauge::triggerFlash(int period, int duration)
{
    flashDuration = duration;
    flashPeriod = period;
    flashing = period != 0;
    flashStart = Application::GetInstance()->device->timer->getTime();
}

void Gauge::update(double elapsed)
{
    if (!flashing) {
        flashOn = false;
        return;
    }
    const unsigned int now = Application::GetInstance()->device->timer->getTime();
    if (flashDuration != -1 && now >= flashDuration + flashStart)
        flashOn = false;
    else
        flash(elapsed);
}

void Gauge::draw2d() const
{
    HudElement::draw2d();
    setAlpha();
    if (!flashOn) {
        sprite->setClip(fillLeft, fillTop, fillRight, fillBottom);
        sprite->PaintFrame(fillFrame, 0, 0, 0);
        sprite->setClip(0, 0, -1, -1);
    }
    if (overlayFrame >= 0)
        sprite->PaintFrame(overlayFrame, 0, 0, 0);
    resetAlpha();
}
