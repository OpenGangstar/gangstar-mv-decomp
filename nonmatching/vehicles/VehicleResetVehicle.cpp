// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp (Vehicle::resetVehicle).
// See src/game/world/WCH-LICENSE.txt.
// Partial Miami view. Field names follow WCH where the stored value matches;
// the remaining Miami fields are named by offset. Store order follows retail.

namespace glitch { namespace core {
template<class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
} }

class Vehicle;

// Slot 27 (+108) of the Miami level-object table is SetPosition.
struct VehicleMethods {
    void (*unknown[27])();
    void (*SetPosition)(Vehicle*, const glitch::core::vector3d<float>&);
};

class Vehicle {
public:
    void resetVehicle();

private:
    void resetPreviousPos();

    const VehicleMethods* methods;
    unsigned char unobserved004[0x30 - 4];
    float unknown30;            // +0x30
    float unknown34;            // +0x34
    float unknown38;            // +0x38
    float basis[9];             // +0x3c .. +0x5c
    unsigned char unobserved060[0x78 - 0x60];
    float rotationZ;            // +0x78
    float rotationX;            // +0x7c
    float rotationY;            // +0x80
    unsigned char unobserved084[0x21c - 0x84];
    bool hasBeenStolen;         // +0x21c
    unsigned char unobserved21d[0x268 - 0x21d];
    float unknown268;           // +0x268
    unsigned char unobserved26c[0x284 - 0x26c];
    float unknown284;           // +0x284
    float unknown288;           // +0x288
};

void Vehicle::resetVehicle()
{
    methods->SetPosition(this, glitch::core::vector3d<float>(-42205.0f, -27279.0f, 678.0f));
    basis[3] = 1.0f;
    basis[1] = 1.0f;
    basis[8] = 1.0f;
    rotationY = 0.0f;
    unknown284 = 0.0f;
    unknown288 = 0.0f;
    unknown268 = 0.0f;
    basis[4] = 0.0f;
    basis[5] = 0.0f;
    basis[0] = 0.0f;
    basis[2] = 0.0f;
    basis[6] = 0.0f;
    basis[7] = 0.0f;
    rotationZ = 0.0f;
    rotationX = 0.0f;
    unknown30 = 0.0f;
    unknown34 = 1.5f;
    unknown38 = 0.0f;
    resetPreviousPos();
    hasBeenStolen = false;
}
