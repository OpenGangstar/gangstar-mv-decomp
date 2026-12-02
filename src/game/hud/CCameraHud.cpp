// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/CCameraHud.cpp and IHud.h.
// License retained in ../rendering/WCH-LICENSE.txt.

// Partial storage view. Miami constructors store the vtable at offset 0
// and initialize visibility at byte offset 4. Full class layout is unresolved.
class IHud {
    const void* vtable;
    bool visible;
public:
    bool isVisible() const;
    bool isWalkingHud() const;
};

bool __attribute__((weak)) IHud::isVisible() const
{
    return visible;
}

bool __attribute__((weak)) IHud::isWalkingHud() const
{
    return false;
}
