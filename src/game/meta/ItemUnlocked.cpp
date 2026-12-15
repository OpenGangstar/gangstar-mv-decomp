// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/meta/Item.cpp:86. See src/game/world/WCH-LICENSE.txt.
//
// Miami additionally requires a nonzero unlock threshold (+0x54) and keeps
// the counters 4 bytes earlier than WCH (+0x54/+0x58).

class Item {
public:
    bool unlocked() const;

    unsigned char unknown0[0x54];
    unsigned int unlockThreshold;   // +0x54
    unsigned int unlockProgress;    // +0x58
};

bool Item::unlocked() const
{
    return unlockProgress >= unlockThreshold && unlockThreshold != 0;
}
