// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/WorldDescriptor.cpp. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view: four owned character arrays at +4/+8/+12/+20,
// released in retail order and cleared.

template <class T> inline void SafeDeleteArray(T*& pointer)
{
    delete[] pointer;
    pointer = 0;
}

class WorldDescriptor {
public:
    ~WorldDescriptor();

private:
    unsigned char unknown0[4];
    char* name;       // +4
    char* path;       // +8
    char* scene;      // +12
    unsigned char unknown16[4];
    char* collision;  // +20
};

WorldDescriptor::~WorldDescriptor()
{
    SafeDeleteArray(path);
    SafeDeleteArray(name);
    SafeDeleteArray(scene);
    SafeDeleteArray(collision);
}
