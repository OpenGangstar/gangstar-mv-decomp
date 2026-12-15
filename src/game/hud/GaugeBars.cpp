// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/ArmorBar.cpp, HealthBar.cpp and SpyGauge.cpp.
// See src/game/world/WCH-LICENSE.txt. ThrowBar is a Miami addition with the
// same draw path. Virtual dispatch is outside these bodies, so the classes
// are declared without vtables.

class Gauge {
public:
    void draw2d() const;

protected:
    unsigned char unobserved0[12];
    unsigned int flags; // +12, bit 0 visible
};

class ArmorBar : public Gauge {
public:
    void show();
    void draw2d() const;
};

class HealthBar : public Gauge {
public:
    void draw2d() const;
};

class ThrowBar : public Gauge {
public:
    void draw2d() const;
};

class SpyGauge : public Gauge {
public:
    void update(double elapsed);
};

void __attribute__((weak)) ArmorBar::show()
{
}

void ArmorBar::draw2d() const
{
    if (flags & 1)
        Gauge::draw2d();
}

void HealthBar::draw2d() const
{
    if (flags & 1)
        Gauge::draw2d();
}

void SpyGauge::update(double)
{
}

void ThrowBar::draw2d() const
{
    if (flags & 1)
        Gauge::draw2d();
}
