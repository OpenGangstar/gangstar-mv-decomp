// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/WorldDescriptor.cpp. See src/game/world/WCH-LICENSE.txt.
// Miami's constructor leaves every member uninitialised; members are opaque.

class WorldDescriptor {
public:
    WorldDescriptor();

private:
    unsigned char unknown0[4];
};

WorldDescriptor::WorldDescriptor() {}
