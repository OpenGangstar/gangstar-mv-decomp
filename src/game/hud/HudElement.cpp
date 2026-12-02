// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/HudElement.cpp. License in ../rendering/WCH-LICENSE.txt.

// Partial storage view. Constructor stores establish three vtable pointers
// at 0/4/8 and a 32-bit flags field at 12. Virtual slots and the remaining
// object storage are outside this isolated body verification.
class HudElement {
    const void* updatableVtable;
    const void* drawableVtable;
    const void* touchableVtable;
    unsigned int flags;
public:
    bool isVisible() const;
    bool isBlinking() const;
    bool isUsed() const;
};

bool HudElement::isVisible() const
{
    return flags & 1;
}

bool HudElement::isBlinking() const
{
    return (flags >> 4) & 1;
}

bool HudElement::isUsed() const
{
    return (flags >> 1) & 1;
}
