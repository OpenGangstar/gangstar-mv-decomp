// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp:237-262 and 632-663. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Basis offsets 0x3c/0x48/0x54 are observed in the
// retail stores of _setYaw, _setRoll and _setPitch.

namespace glitch { namespace core {
template<class T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}

    void rotateXYBy(double degrees, const vector3d<T>& center);
    void rotateXZBy(double degrees, const vector3d<T>& center);
    void rotateYZBy(double degrees, const vector3d<T>& center);

    T X;
    T Y;
    T Z;
};
} }

class Vehicle {
public:
    void _yaw(float radians);
    void _roll(float radians);
    void _pitch(float radians);
    void _setYaw(float radians);
    void _setRoll(float radians);
    void _setPitch(float radians);

private:
    unsigned char unknown[0x3c];
    glitch::core::vector3d<float> basisY; // +0x3c
    glitch::core::vector3d<float> basisX; // +0x48
    glitch::core::vector3d<float> basisZ; // +0x54
};

void Vehicle::_yaw(float radians)
{
    glitch::core::vector3d<float>* first = &basisY;
    const double degrees = radians * 57.2957763671875f;
    first->rotateXYBy(degrees, glitch::core::vector3d<float>());
    basisX.rotateXYBy(degrees, glitch::core::vector3d<float>());
}

void Vehicle::_setYaw(float radians)
{
    basisY.Y = -1.0f;
    basisX.X = -1.0f;
    basisY.X = 0.0f;
    basisY.Z = 0.0f;
    basisX.Y = 0.0f;
    basisX.Z = 0.0f;
    glitch::core::vector3d<float>* first = &basisY;
    const double degrees = radians * -57.2957763671875f;
    first->rotateXYBy(degrees, glitch::core::vector3d<float>());
    basisX.rotateXYBy(degrees, glitch::core::vector3d<float>());
}

void Vehicle::_roll(float radians)
{
    glitch::core::vector3d<float>* first = &basisX;
    const double degrees = radians * 57.2957763671875f;
    first->rotateXZBy(degrees, glitch::core::vector3d<float>());
    basisZ.rotateXZBy(degrees, glitch::core::vector3d<float>());
}

void Vehicle::_setRoll(float radians)
{
    basisX.X = 1.0f;
    basisZ.Z = 1.0f;
    basisX.Y = 0.0f;
    basisX.Z = 0.0f;
    basisZ.X = 0.0f;
    basisZ.Y = 0.0f;
    glitch::core::vector3d<float>* first = &basisX;
    const double degrees = radians * 57.2957763671875f;
    first->rotateXZBy(degrees, glitch::core::vector3d<float>());
    basisZ.rotateXZBy(degrees, glitch::core::vector3d<float>());
}

void Vehicle::_pitch(float radians)
{
    glitch::core::vector3d<float>* first = &basisY;
    const double degrees = radians * 57.2957763671875f;
    first->rotateYZBy(degrees, glitch::core::vector3d<float>());
    basisZ.rotateYZBy(degrees, glitch::core::vector3d<float>());
}

void Vehicle::_setPitch(float radians)
{
    basisY.Y = 1.0f;
    basisZ.Z = 1.0f;
    basisY.X = 0.0f;
    basisY.Z = 0.0f;
    basisZ.X = 0.0f;
    basisZ.Y = 0.0f;
    glitch::core::vector3d<float>* first = &basisY;
    const double degrees = radians * 57.2957763671875f;
    first->rotateYZBy(degrees, glitch::core::vector3d<float>());
    basisZ.rotateYZBy(degrees, glitch::core::vector3d<float>());
}
