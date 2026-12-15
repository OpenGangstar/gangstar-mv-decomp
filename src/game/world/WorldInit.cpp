// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/World.cpp. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view: World +16 copies the descriptor's first word.

class WorldDescriptor {
public:
    int type; // +0
};

class World {
public:
    void Init(const WorldDescriptor& descriptor);
    void AddFromDescriptor(const WorldDescriptor& descriptor, bool append);

private:
    unsigned char unknown0[16];
    int type; // +16
};

void World::Init(const WorldDescriptor& descriptor)
{
    AddFromDescriptor(descriptor, false);
    type = descriptor.type;
}
