// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/IHud.h, CDrivingHud.h. See src/game/world/WCH-LICENSE.txt.
// Miami adds the flying HUD. These inline virtuals are weak in retail; the
// IHud defaults are in CCameraHud.cpp.
// CFlyingHud::isFlyingHud is in CFlyingHud.cpp.

class IHud {
public:
    bool isDrivingHud() const;
    bool isFlyingHud() const;
};

{
    return true;
}
