// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/CControlManager.cpp:161. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. lock/unlock write the byte at +24.
class CControlManager {
public:
    void lock();
    void unlock();

private:
    unsigned char unknown0[24];
    bool locked; // +24
};

void CControlManager::lock()
{
    locked = true;
}

void CControlManager::unlock()
{
    locked = false;
}
