// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/SpyGauge.cpp.
// See src/game/world/WCH-LICENSE.txt. Virtual dispatch is outside these bodies, so the classes
// are declared without vtables.

class Gauge {
public:
    void draw2d() const;

protected:
    unsigned char unobserved0[12];
    unsigned int flags; // +12, bit 0 visible
};

class SpyGauge : public Gauge {
public:
    void update(double elapsed);
};

void SpyGauge::update(double)
{
}
