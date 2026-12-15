// Miami Moto::CreateWheels, reconstructed from the pinned Miami listing
// (no WCH counterpart). Observed offsets: wheel count +0x84, wheel array
// +0x88 (72-byte entries, attachment at +0, position at +24), wheel centre
// +0x238. Names describe observed use only.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    T X, Y, Z;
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
    vector3d operator+(const vector3d& other) const
    {
        return vector3d(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d operator/(T v) const
    {
        T i = (T)1.0 / v;
        return vector3d(X * i, Y * i, Z * i);
    }
};
}
}

#define VSLOT(n) virtual void slot##n();
#define VSLOT10(n) VSLOT(n##0) VSLOT(n##1) VSLOT(n##2) VSLOT(n##3) VSLOT(n##4) \
    VSLOT(n##5) VSLOT(n##6) VSLOT(n##7) VSLOT(n##8) VSLOT(n##9)

class WheelAttachment {
public:
    VSLOT10(0) VSLOT10(1) VSLOT10(2) VSLOT10(3)
    virtual const glitch::core::vector3d<float>& getPosition() const; // vtable +0xa0
};

struct MotoWheel {
    void setPosition(glitch::core::vector3d<float> newPosition) { position = newPosition; }

    WheelAttachment* attachment;
    unsigned char pad0[24 - 4];
    glitch::core::vector3d<float> position;
    unsigned char pad1[72 - 36];
};

struct Box2DUserInfo;

class Moto {
public:
    void CreateWheels(Box2DUserInfo* info);

    unsigned char pad0[0x84];
    int m_wheelCount;
    MotoWheel* m_wheels;
    unsigned char pad1[0x238 - 0x8c];
    glitch::core::vector3d<float> m_wheelCentre;
};

void Moto::CreateWheels(Box2DUserInfo*)
{
    if (!m_wheels[0].attachment)
        return;
    m_wheels[0].setPosition(m_wheels[0].attachment->getPosition());
    m_wheels[0].position.Z = 0.0f;
    m_wheels[1].setPosition(m_wheels[1].attachment->getPosition());
    m_wheels[1].position.Z = 0.0f;
    const glitch::core::vector3d<float> centre =
        (m_wheels[0].position + m_wheels[1].position) / (float)m_wheelCount;
    m_wheelCentre = centre;
}
