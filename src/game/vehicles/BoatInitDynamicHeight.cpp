// Miami Boat::initDynamicHeight, reconstructed from the pinned Miami listing
// (no WCH counterpart). Observed offsets: physics attributes +0x18, wheel
// count +0x84, wheel array +0x88 (72-byte entries, position at +12, water
// height at +20).
namespace glitch {
namespace core {
template <class T> struct vector3d {
    T X, Y, Z;
};
}
}

class PhysicAttributes {
public:
    float GetWaterHeight(const glitch::core::vector3d<float>& position);
};

struct BoatWheel {
    unsigned char pad0[12];
    glitch::core::vector3d<float> position;
    unsigned char pad1[72 - 24];
};

#define VSLOT(n) virtual void slot##n();
#define VSLOT10(n) VSLOT(n##0) VSLOT(n##1) VSLOT(n##2) VSLOT(n##3) VSLOT(n##4) \
    VSLOT(n##5) VSLOT(n##6) VSLOT(n##7) VSLOT(n##8) VSLOT(n##9)

class Boat {
public:
    VSLOT10(0) VSLOT10(1) VSLOT(20) VSLOT(21) VSLOT(22)
    virtual glitch::core::vector3d<float> getPosition() const; // vtable +0x5c
    VSLOT(24) VSLOT(25) VSLOT(26)
    virtual void setPosition(const glitch::core::vector3d<float>& position); // vtable +0x6c

    void initDynamicHeight();

    unsigned char pad0[0x18 - 4];
    PhysicAttributes* m_physics;
    unsigned char pad1[0x84 - 0x1c];
    int m_wheelCount;
    BoatWheel* m_wheels;
};

void Boat::initDynamicHeight()
{
    float total = 0.0f;
    for (int i = 0; i < m_wheelCount; ++i) {
        m_wheels[i].position.Z = m_physics->GetWaterHeight(m_wheels[i].position);
        total += m_wheels[i].position.Z;
    }
    glitch::core::vector3d<float> position = getPosition();
    position.Z = total / m_wheelCount;
    setPosition(position);
}
