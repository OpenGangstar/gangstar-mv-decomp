// Miami Vehicle::_processBrake, reconstructed from the pinned Miami listing
// (no WCH counterpart). Field names describe observed use only.
class b2Body {
public:
    enum { e_sleepFlag = 0x0008 };
    void WakeUp()
    {
        m_flags &= ~e_sleepFlag;
        m_sleepTime = 0.0f;
    }

    unsigned short m_flags;
    unsigned char pad[140 - 2];
    float m_sleepTime;
};

class Character {
public:
    bool isCurrentPlayer() const;
};

#define VSLOT(n) virtual void slot##n();
#define VSLOT10(n) VSLOT(n##0) VSLOT(n##1) VSLOT(n##2) VSLOT(n##3) VSLOT(n##4) \
    VSLOT(n##5) VSLOT(n##6) VSLOT(n##7) VSLOT(n##8) VSLOT(n##9)

class Vehicle {
public:
    VSLOT10(0) VSLOT10(1) VSLOT10(2) VSLOT10(3)
    VSLOT(40)
    virtual void stopEngine(); // vtable +0xa4

    void _processBrake(int time);

    unsigned char pad0[0x64 - 4];
    int m_controlMode;
    unsigned char pad1[0x90 - 0x68];
    float m_brakeForwardForce;
    float m_brakeReverseForce;
    unsigned char pad2[0x180 - 0x98];
    unsigned int m_flags;
    unsigned char pad3[0x190 - 0x184];
    float m_brakeScale;
    unsigned char pad4[0x1ac - 0x194];
    float m_brakeForce;
    float m_minBrakeSpeed;
    unsigned char pad5[0x225 - 0x1b4];
    unsigned char m_keepEngine : 1;
    unsigned char pad5b[0x250 - 0x226];
    b2Body* m_body;
    unsigned char pad6[0x280 - 0x254];
    Character* m_driver;
};

void Vehicle::_processBrake(int)
{
    if (m_minBrakeSpeed < 80.0f)
        m_minBrakeSpeed = 80.0f;
    if (m_controlMode == 1) {
        m_brakeForce = -m_brakeReverseForce * m_brakeScale;
        return;
    }
    if (m_driver && m_driver->isCurrentPlayer()) {
        if (!(m_flags & 0x40)) {
            m_brakeForce = -m_brakeForwardForce * m_brakeScale;
            m_body->WakeUp();
        }
        return;
    }
    if (!m_keepEngine)
        stopEngine();
    m_flags |= 2;
}
