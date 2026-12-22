// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; field names are provisional.

class WantedLevelManager {
public:
    void clean();
    void setWantedLevelMin(int level);
    void storeWantedLevel();
    void unlock();
    void forceWantedLevel(int level);
    void lock(int level);
    void setWantedLevel(int level);

private:
    const void* vtable;
    int wantedLevel;       // +4
    int lockedLevel;       // +8
    int wantedPoints;      // +12
    unsigned char unknown16[0x18 - 0x10];
    int storedPoints;      // +24
    int minimumLevel;      // +28
    unsigned char unknown32[0x62 - 0x20];
    bool locked;           // +98
};

void WantedLevelManager::clean()
{
}

void WantedLevelManager::setWantedLevelMin(int level)
{
    minimumLevel = level;
}

void WantedLevelManager::storeWantedLevel()
{
    storedPoints = wantedPoints;
}

void WantedLevelManager::unlock()
{
    locked = false;
}

void WantedLevelManager::forceWantedLevel(int level)
{
    wantedPoints = level * 100;
    wantedLevel = level;
}

void WantedLevelManager::lock(int level)
{
    if (level != -1)
        lockedLevel = level;
    locked = true;
}

void WantedLevelManager::setWantedLevel(int level)
{
    if (wantedLevel < level) {
        wantedLevel = level;
        wantedPoints = level * 100;
    }
}
