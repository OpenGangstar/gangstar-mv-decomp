// Reconstructed from Miami retail assembly (Boat, Helicopter and Moto
// collision responses). No WCH counterpart exists for these bodies.
// Partial Miami ABI view; offsets follow the retail loads and stores.

namespace glitch { namespace core {
template<class T>
inline const T& min_(const T& a, const T& b)
{
    return a < b ? a : b;
}

template<class T>
inline const T& max_(const T& a, const T& b)
{
    return a < b ? b : a;
}

template<class T>
inline const T clamp(const T& value, const T& low, const T& high)
{
    return min_(max_(value, low), high);
}

template<class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> operator/(const T v) const
    {
        T i = (T)1.0 / v;
        return vector3d<T>(X * i, Y * i, Z * i);
    }
    T dotProduct(const vector3d<T>& other) const
    {
        return X * other.X + Y * other.Y + Z * other.Z;
    }
    T X;
    T Y;
    T Z;
};
} }

struct VehicleWheel {
    unsigned char unknown0[0x30];
    float spin;                      // +0x30
    bool unknown34;                  // +0x34
    unsigned char unknown35[0x48 - 0x35];
};

class Vehicle {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual glitch::core::vector3d<float> getSideVector() const;    // +0x64
    virtual glitch::core::vector3d<float> getForwardVector() const; // +0x68

    unsigned char unknown4[0x88 - 4];
    VehicleWheel* wheels;            // +0x88
};

class Boat : public Vehicle {
public:
    // Declared first so this file does not own Boat's vtable.
    virtual ~Boat();
    void respondToCollision(const glitch::core::vector3d<float>& normal, float force);
};

class Helicopter : public Vehicle {
public:
    // Declared first so this file does not own Helicopter's vtable.
    virtual ~Helicopter();
    void respondToCollision(const glitch::core::vector3d<float>& normal, float force);
};

class Moto : public Vehicle {
public:
    // Declared first so this file does not own Moto's vtable.
    virtual ~Moto();
    void respondToCollision(const glitch::core::vector3d<float>& normal, float force);
};

void Boat::respondToCollision(const glitch::core::vector3d<float>& normal, float force)
{
    const glitch::core::vector3d<float> forwardVector = getForwardVector();
    const float forward = (normal / force).dotProduct(forwardVector);
    const glitch::core::vector3d<float> sideVector = getSideVector();
    const float side = (normal / force).dotProduct(sideVector);
    {
        VehicleWheel& wheel = wheels[0];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp((side - forward) * force * 15.0f, 0.0f, 700.0f);
    }
    {
        VehicleWheel& wheel = wheels[1];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp((-forward - side) * force * 15.0f, 0.0f, 700.0f);
    }
    {
        VehicleWheel& wheel = wheels[2];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp((forward + side) * force * 15.0f, 0.0f, 700.0f);
    }
    {
        VehicleWheel& wheel = wheels[3];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp((forward - side) * force * 15.0f, 0.0f, 700.0f);
    }
    wheels[0].unknown34 = false;
    wheels[1].unknown34 = false;
    wheels[2].unknown34 = false;
    wheels[3].unknown34 = false;
}

void Helicopter::respondToCollision(const glitch::core::vector3d<float>& normal, float force)
{
    const glitch::core::vector3d<float> forwardVector = getForwardVector();
    const float forward = (normal / force).dotProduct(forwardVector);
    {
        VehicleWheel& wheel = wheels[0];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp(-forward * force * 15.0f, 0.0f, 700.0f);
    }
    {
        VehicleWheel& wheel = wheels[1];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp(-forward * force * 15.0f, 0.0f, 700.0f);
    }
    {
        VehicleWheel& wheel = wheels[2];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp(force * forward * 15.0f, 0.0f, 700.0f);
    }
    {
        VehicleWheel& wheel = wheels[3];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp(force * forward * 15.0f, 0.0f, 700.0f);
    }
    wheels[0].unknown34 = false;
    wheels[1].unknown34 = false;
    wheels[2].unknown34 = false;
    wheels[3].unknown34 = false;
}

void Moto::respondToCollision(const glitch::core::vector3d<float>& normal, float force)
{
    const glitch::core::vector3d<float> forwardVector = getForwardVector();
    const float forward = (normal / force).dotProduct(forwardVector);
    {
        VehicleWheel& wheel = wheels[0];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp(-forward * force * 15.0f, 0.0f, 500.0f);
    }
    {
        VehicleWheel& wheel = wheels[1];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp(force * forward * 15.0f, 0.0f, 500.0f);
    }
    wheels[0].unknown34 = false;
    wheels[1].unknown34 = false;
}
