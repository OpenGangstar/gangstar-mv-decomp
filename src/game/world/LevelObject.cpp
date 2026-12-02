// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/LevelObject.cpp and LevelObject.h.
// License retained in ../rendering/WCH-LICENSE.txt.

// Layout-independent declarations for base defaults. Return types follow
// the reference; full hierarchy, virtual slots and source types are provisional.
class LevelObject {
public:
    int getMaxHealth() const;
    int getHealth() const;
    void* getSkinMesh();
};

int __attribute__((weak)) LevelObject::getMaxHealth() const
{
    return 0;
}

int __attribute__((weak)) LevelObject::getHealth() const
{
    return 0;
}

void* __attribute__((weak)) LevelObject::getSkinMesh()
{
    return 0;
}
