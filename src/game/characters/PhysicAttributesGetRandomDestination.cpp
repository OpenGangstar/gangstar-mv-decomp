// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/PhysicAttributes.cpp:1418. See src/game/world/WCH-LICENSE.txt.
// PhysicAttributes::GetRandomDestination: walks the triangles of one navigation material from a
// random start and returns the first triangle centre whose squared distance from the origin lies
// in [minimum^2, maximum^2], otherwise the centre closest to the middle of that band.
// Partial ABI views only.

extern "C" long lrand48();

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
};
}
}

static inline float absoluteValue(float value) { return __builtin_fabsf(value); }

class PhysicAttributes {
public:
    static unsigned short* s_neighborsCnt;

    static glitch::core::vector3d<float> GetTriCenter(unsigned short material, unsigned short triangle);
    static glitch::core::vector3d<float> GetRandomDestination(unsigned short material, unsigned short& surface,
                                                              const glitch::core::vector3d<float>& origin,
                                                              float minimum, float maximum);
};

glitch::core::vector3d<float> PhysicAttributes::GetRandomDestination(unsigned short material, unsigned short& surface,
    const glitch::core::vector3d<float>& origin, float minimum, float maximum)
{
    const int start = static_cast<int>(lrand48() % s_neighborsCnt[material]) / 3;
    minimum *= minimum;
    maximum *= maximum;
    const float middle = (minimum + maximum) * 0.5f;
    glitch::core::vector3d<float> best(0.0f, 0.0f, 0.0f);
    glitch::core::vector3d<float> center;
    float bestDistance = 1.0e9f;
    if (start > 1) {
        for (int i = start; i != start - 1; ++i) {
            if (i >= static_cast<unsigned short>(s_neighborsCnt[material] / 3))
                i = 0;
            const unsigned short triangle = i * 3;
            center = GetTriCenter(material, triangle);
            const float distance = center.getDistanceFromSQ(origin);
            if (minimum <= distance && maximum >= distance) {
                surface = triangle;
                return center;
            }
            if (absoluteValue(distance - middle) < bestDistance) {
                surface = triangle;
                bestDistance = absoluteValue(distance - middle);
                best = center;
            }
        }
    } else {
        for (int i = 0; i < static_cast<unsigned short>(s_neighborsCnt[material] / 3); ++i) {
            const unsigned short triangle = i * 3;
            center = GetTriCenter(material, triangle);
            const float distance = center.getDistanceFromSQ(origin);
            if (minimum <= distance && maximum >= distance) {
                surface = triangle;
                return center;
            }
            if (absoluteValue(distance - middle) < bestDistance) {
                surface = triangle;
                bestDistance = absoluteValue(distance - middle);
                best = center;
            }
        }
    }
    return best;
}
