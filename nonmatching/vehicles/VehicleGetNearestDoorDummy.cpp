// Adapted from WCH Vehicle.cpp and Vector3.h at 69988911f45f44aa0abe5305ed57be7161e1d984.
// WCH MIT notice retained at src/game/world/WCH-LICENSE.txt.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpt of Irrlicht 1.4.2 vector3d.h for the observed vehicle distance operations.
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgement in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be clearly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;

    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T getLengthSQ() const
    {
        return (X * X + Y * Y) + Z * Z;
    }

    T getDistanceFromSQ(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
};
}

namespace scene {
class ISceneNode {
public:
    core::vector3d<float> getAbsolutePosition() const;
};
}
}

namespace {
struct VehicleDoorNodes {
    unsigned char unobservedPrefix[336];
    glitch::scene::ISceneNode* left;
    glitch::scene::ISceneNode* right;
};

typedef char VerifyVehicleDoorNodes[
    sizeof(glitch::scene::ISceneNode*) == 4
    && sizeof(glitch::core::vector3d<float>) == 12
    && __builtin_offsetof(VehicleDoorNodes, left) == 336
    && __builtin_offsetof(VehicleDoorNodes, right) == 340 ? 1 : -1];
}

class Vehicle {
public:
    glitch::scene::ISceneNode* getNearestDoorDummy(glitch::core::vector3d<float> point);
};

glitch::scene::ISceneNode* Vehicle::getNearestDoorDummy(glitch::core::vector3d<float> point)
{
    using glitch::core::vector3d;

    const VehicleDoorNodes& doors = *reinterpret_cast<const VehicleDoorNodes*>(this);
    point.Z = 0.0f;
    if (!doors.left)
        return 0;

    vector3d<float> left = doors.left->getAbsolutePosition();
    left.Z = 0.0f;
    if (!doors.right)
        return 0;

    const vector3d<float> right = doors.right->getAbsolutePosition();
    const vector3d<float> rightPlanar(right.X, right.Y, 0.0f);
    if (point.getDistanceFromSQ(left) < point.getDistanceFromSQ(rightPlanar))
        return doors.left;
    return doors.right;
}
