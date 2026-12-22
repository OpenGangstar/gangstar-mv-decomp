// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: shapes +0/+4, boxes +8/+32, flags +56..+58.

class b2Shape;

namespace glitch {
namespace core {
// The user copy constructor makes by-value boxes travel by reference.
template<class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    T X, Y, Z;
};
template<class T> struct aabbox3d {
    aabbox3d() : MinEdge(-1, -1, -1), MaxEdge(1, 1, 1) {}
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
} // namespace core
} // namespace glitch

class ManagedBroadPhasePair {
public:
    ManagedBroadPhasePair(b2Shape* shapeA, glitch::core::aabbox3d<float> boxA, b2Shape* shapeB,
                          glitch::core::aabbox3d<float> boxB, bool flagA, bool flagB, bool flagC);

private:
    b2Shape* shapeA;                     // +0
    b2Shape* shapeB;                     // +4
    glitch::core::aabbox3d<float> boxA; // +8
    glitch::core::aabbox3d<float> boxB; // +32
    bool flagA;                          // +56
    bool flagC;                          // +57
    bool flagB;                          // +58
};

ManagedBroadPhasePair::ManagedBroadPhasePair(b2Shape* a, glitch::core::aabbox3d<float> aBox,
                                             b2Shape* b, glitch::core::aabbox3d<float> bBox,
                                             bool first, bool second, bool third)
{
    shapeA = a;
    boxA = aBox;
    shapeB = b;
    boxB = bBox;
    flagA = first;
    flagB = second;
    flagC = third;
}
