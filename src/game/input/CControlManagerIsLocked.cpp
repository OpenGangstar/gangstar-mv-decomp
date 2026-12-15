// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/CControlManager.cpp:161. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Miami's isLocked also requires the byte at +24;
// its name is inferred.
class CControlManager {
public:
    bool isLocked() const;

private:
    unsigned char unknown0[24];
    bool active;   // +24, inferred
    bool unlocked; // +25, inferred: retail returns its negation
};

bool CControlManager::isLocked() const
{
    return active && !unlocked;
}
