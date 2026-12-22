// BulletTraceManager::getBoundingBox: function-local empty box.
// Reconstructed from Miami retail assembly.
// The TU also carries glitch::ps::vHalf from the particle headers, which
// precedes the box guard in the TU's .bss.

namespace glitch {
namespace core {
template <typename T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X;
    T Y;
    T Z;
};

template <typename T>
class aabbox3d {
public:
    aabbox3d(T minX, T minY, T minZ, T maxX, T maxY, T maxZ)
        : MinEdge(minX, minY, minZ), MaxEdge(maxX, maxY, maxZ) {}

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

class BulletTraceManager {
public:
    const glitch::core::aabbox3d<float>& getBoundingBox() const;
};

const glitch::core::aabbox3d<float>& BulletTraceManager::getBoundingBox() const
{
    static glitch::core::aabbox3d<float> EmptyBox(0, 0, 0, 0, 0, 0);
    return EmptyBox;
}
