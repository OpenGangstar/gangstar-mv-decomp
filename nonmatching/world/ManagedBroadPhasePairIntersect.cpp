// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: two boxes at +8 and +32.

namespace glitch {
namespace core {
template<class T> struct vector3d {
    T X, Y, Z;
};
template<class T> struct aabbox3d {
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
} // namespace core
} // namespace glitch

class ManagedBroadPhasePair {
public:
    bool isIntersecting2D();

private:
    int unknown0;
    int unknown4;
    glitch::core::aabbox3d<float> boxA; // +8
    glitch::core::aabbox3d<float> boxB; // +32
};

static inline bool intersects2D(float aMinX, float aMinY, float aMaxX, float aMaxY,
                                float bMinX, float bMinY, float bMaxX, float bMaxY)
{
    return aMinX <= bMaxX && aMinY <= bMaxY && aMaxX >= bMinX && aMaxY >= bMinY;
}

bool ManagedBroadPhasePair::isIntersecting2D()
{
    return intersects2D(boxA.MinEdge.X, boxA.MinEdge.Y, boxA.MaxEdge.X, boxA.MaxEdge.Y,
                        boxB.MinEdge.X, boxB.MinEdge.Y, boxB.MaxEdge.X, boxB.MaxEdge.Y);
}
