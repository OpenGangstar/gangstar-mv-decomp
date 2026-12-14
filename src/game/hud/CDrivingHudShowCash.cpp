// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/CDrivingHud.cpp:58. See src/game/world/WCH-LICENSE.txt.
// Miami uses visibility bit 0x2000 where WCH used 0x8000.

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;

protected:
    bool visible;                      // +4
    unsigned long long visibilityBits; // +8
};

class CDrivingHud : public IHud {
public:
    virtual void hide();
    virtual void show();
    void showCash(bool show);
};

void CDrivingHud::showCash(bool show)
{
    if (show)
        visibilityBits |= 0x2000ULL;
    else
        visibilityBits &= ~0x2000ULL;
}
