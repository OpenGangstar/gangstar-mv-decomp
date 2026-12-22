// Reconstructed from Miami retail assembly.
// Loads an environment zone from its exported record: bounds, three ambient
// colours (opaque black is replaced by white), the day and night sound ids
// (night falls back to day) and the optional reverb preset.

struct SColor {
    SColor() {}
    SColor(unsigned int a, unsigned int r, unsigned int g, unsigned int b)
    {
        bytes.b = b;
        bytes.g = g;
        bytes.r = r;
        bytes.a = a;
    }
    void set(unsigned int a, unsigned int r, unsigned int g, unsigned int b)
    {
        bytes.a = a;
        bytes.b = b;
        bytes.g = g;
        bytes.r = r;
    }
    bool operator==(const SColor& other) const
    {
        return *reinterpret_cast<const unsigned int*>(this) ==
            *reinterpret_cast<const unsigned int*>(&other);
    }

    struct {
        unsigned char b, g, r, a;
    } bytes;
};

struct Vector3 {
    Vector3(float x, float y, float z) : X(x), Y(y), Z(z) {}
    float X, Y, Z;
};

struct Box {
    Box(float minX, float minY, float minZ, float maxX, float maxY, float maxZ)
        : MinEdge(minX, minY, minZ), MaxEdge(maxX, maxY, maxZ)
    {
    }
    Vector3 MinEdge;
    Vector3 MaxEdge;
};

namespace Structs {
struct EnvZone {
    char unknown0[64];
    int colorC[4];   // +64 a, r, g, b
    int reverb;      // +80
    int colorB[4];   // +84 a, r, g, b
    int maxX;        // +100
    int maxY;
    int maxZ;
    int minX;        // +112
    int minY;
    int minZ;
    const char* daySound;   // +124
    const char* nightSound; // +128
    int colorA[4];   // +132 a, r, g, b
};
} // namespace Structs

class FileManager {
public:
    static FileManager* s_mgr;
    int _GetIdFromDvdName(const char* name);
};

class EnvZone {
public:
    void Load(const Structs::EnvZone& data);

private:
    char unknown0[44];
    Box bounds; // +44
    SColor colors[3]; // +68
    int daySound;     // +80
    int nightSound;   // +84
    int unknown88;
    int unknown92;
    int reverb; // +96
};

void EnvZone::Load(const Structs::EnvZone& data)
{
    bounds = Box(data.minX, data.minY, data.minZ, data.maxX, data.maxY, data.maxZ);
    colors[0] = SColor(data.colorA[0], data.colorA[1], data.colorA[2], data.colorA[3]);
    colors[1].set(data.colorB[0], data.colorB[1], data.colorB[2], data.colorB[3]);
    colors[2].set(data.colorC[0], data.colorC[1], data.colorC[2], data.colorC[3]);
    SColor black(255, 0, 0, 0);
    for (int i = 0; i < 3; i++) {
        if (colors[i] == black)
            colors[i].set(255, 255, 255, 255);
    }
    daySound = FileManager::s_mgr->_GetIdFromDvdName(data.daySound);
    nightSound = FileManager::s_mgr->_GetIdFromDvdName(data.nightSound);
    if (nightSound < 0)
        nightSound = daySound;
    if (data.reverb)
        reverb = data.reverb;
}
