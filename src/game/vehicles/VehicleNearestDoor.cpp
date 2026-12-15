// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp (Vehicle::getNearestDoorDummy).
// See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Miami returns null when either door dummy is
// missing. The by-value vector arrives through a hidden pointer, so the
// partial vector type declares a copy constructor.

namespace glitch { namespace core {
template<class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }

    T X;
    T Y;
    T Z;
};
} }

namespace glitch { namespace scene {
class ISceneNode {
public:
    core::vector3d<float> getAbsolutePosition() const;
};
} }

class Vehicle {
public:
    glitch::scene::ISceneNode* getNearestDoorDummy(glitch::core::vector3d<float> point);

private:
    unsigned char unknown0[0x150];
    glitch::scene::ISceneNode* leftDoor;  // +0x150
    glitch::scene::ISceneNode* rightDoor; // +0x154
};

glitch::scene::ISceneNode* Vehicle::getNearestDoorDummy(glitch::core::vector3d<float> point)
{
    point.Z = 0.0f;
    if (!leftDoor)
        return 0;
    glitch::core::vector3d<float> left = leftDoor->getAbsolutePosition();
    left.Z = 0.0f;
    if (!rightDoor)
        return 0;
    glitch::core::vector3d<float> right = rightDoor->getAbsolutePosition();
    right.Z = 0.0f;
    if (point.getDistanceFromSQ(left) < point.getDistanceFromSQ(right))
        return leftDoor;
    return rightDoor;
}
