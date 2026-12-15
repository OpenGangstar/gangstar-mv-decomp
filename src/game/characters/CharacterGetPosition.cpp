// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; slot and field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T X, Y, Z;
};
}
namespace scene {
class ISceneNode {
public:
    core::vector3d<float> getAbsolutePosition() const;
};
}
}

class Vehicle;
struct VehicleDispatch {
    void* unknown0[23];
    glitch::core::vector3d<float> (*GetPosition)(const Vehicle*); // +92
};
class Vehicle {
public:
    const VehicleDispatch* dispatch;
};

class LevelObject {
public:
    glitch::core::vector3d<float> GetPosition() const;
};

class Character : public LevelObject {
public:
    glitch::core::vector3d<float> GetPosition() const;
    bool isInAVehicle() const;

private:
    const void* dispatch;
    unsigned char unknown4[0x2e8 - 0x4];
    glitch::scene::ISceneNode* attachNode; // +744
    unsigned char unknown748[0x328 - 0x2ec];
    int state;                             // +808
    unsigned char unknown812[0x558 - 0x32c];
    Vehicle* vehicle;                      // +1368
};

glitch::core::vector3d<float> Character::GetPosition() const
{
    if (isInAVehicle())
        return vehicle->dispatch->GetPosition(vehicle);
    glitch::core::vector3d<float> position;
    if (state == 8) {
        glitch::core::vector3d<float> absolute = attachNode->getAbsolutePosition();
        position.X = absolute.X;
        position.Y = absolute.Y;
        position.Z = LevelObject::GetPosition().Z;
    } else {
        position = LevelObject::GetPosition();
    }
    return position;
}
