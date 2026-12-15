// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/IHud.h, CDrivingHud.h. See src/game/world/WCH-LICENSE.txt.
// Miami adds the flying HUD. These inline virtuals are weak in retail.

class IHud {
public:
    bool isDrivingHud() const;
    bool isFlyingHud() const;
};

class CDrivingHud : public IHud {
public:
    bool isDrivingHud() const;
};

class CFlyingHud : public IHud {
public:
    bool isFlyingHud() const;
};

class ThrowBar {
public:
    void show();
};

bool __attribute__((weak)) IHud::isDrivingHud() const
{
    return false;
}

bool __attribute__((weak)) IHud::isFlyingHud() const
{
    return false;
}

bool __attribute__((weak)) CDrivingHud::isDrivingHud() const
{
    return true;
}

bool __attribute__((weak)) CFlyingHud::isFlyingHud() const
{
    return true;
}

// Reconstructed from Miami retail assembly: the throw bar ignores show().
void __attribute__((weak)) ThrowBar::show()
{
}
