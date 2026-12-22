// Reconstructed from Miami retail assembly.
// gSpawnInfos holds 16-byte records indexed by the zone type at +72.

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    T X, Y, Z;
};
template <class T> class aabbox3d {
public:
    vector3d<T> MinEdge, MaxEdge;
};
} // namespace core
} // namespace glitch

struct SpawnInfo {
    int unknown0;
    float radius; // +4
    int unknown8;
    const glitch::core::vector3d<float>* center; // +12
};

extern SpawnInfo gSpawnInfos[];

bool Intersect(const glitch::core::vector3d<float>& center, float radius,
               const glitch::core::aabbox3d<float>& box);

class SpawnZone {
public:
    bool IsVisible() const;

private:
    char unknown0[48];
    glitch::core::aabbox3d<float> box; // +48
    int type;                          // +72
};

bool SpawnZone::IsVisible() const
{
    return Intersect(*gSpawnInfos[type].center, gSpawnInfos[type].radius, box);
}
