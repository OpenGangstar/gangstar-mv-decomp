// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/CWalkingHud.cpp and CWalkingHud.h.
// License retained in ../rendering/WCH-LICENSE.txt.

// Layout-independent partial declaration. Inheritance and virtual slots
// are outside this isolated body verification.
class CWalkingHud {
public:
    bool isWalkingHud() const;
};

bool __attribute__((weak)) CWalkingHud::isWalkingHud() const
{
    return true;
}
