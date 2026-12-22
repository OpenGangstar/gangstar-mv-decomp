// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: SpawnZone type +40 and a vector of 44-byte spawn
// entries at +112 (id +2, linked id +4, link +40); SpawnPointInfo rotation +20.

namespace glitch {
namespace core {
template<class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
class quaternion {
public:
    vector3d<float> operator*(const vector3d<float>& v) const;

    float X, Y, Z, W;
};
} // namespace core
} // namespace glitch

struct SpawnPointInfo {
    unsigned char unknown0[20];
    glitch::core::quaternion rotation; // +20
};

struct SpawnEntry {
    unsigned short unknown0;
    unsigned short id;       // +2
    unsigned short linkedId; // +4
    unsigned char unknown6[34];
    SpawnEntry* link;        // +40
};

class SpawnZone {
public:
    glitch::core::vector3d<float> GetFront(const SpawnPointInfo& info) const;
    void PostLoad2();

private:
    unsigned char unknown0[40];
    int type; // +40
    unsigned char unknown44[68];
    SpawnEntry* entriesBegin; // +112
    SpawnEntry* entriesEnd;   // +116
};

glitch::core::vector3d<float> SpawnZone::GetFront(const SpawnPointInfo& info) const
{
    return info.rotation * glitch::core::vector3d<float>(0.0f, -1.0f, 0.0f);
}

void SpawnZone::PostLoad2()
{
    if (type != 3)
        return;
    for (SpawnEntry* entry = entriesBegin; entry != entriesEnd; ++entry) {
        entry->link = 0;
        for (SpawnEntry* other = entriesBegin; other != entriesEnd; ++other) {
            if (other->id == entry->linkedId) {
                entry->link = other;
                break;
            }
        }
    }
}
