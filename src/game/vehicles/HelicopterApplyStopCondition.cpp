// Miami Helicopter::_applyStopCondition, reconstructed from the pinned Miami
// listing (no WCH counterpart). Observed offsets: wheel count +0x84, wheel
// array +0x88 (72-byte entries, float at +48), engine flags +0x1a9/+0x225,
// rotor speed +0x3d4. Field names describe observed use only.
struct HelicopterWheel {
    unsigned char pad0[48];
    float contact;
    unsigned char pad1[72 - 52];
};

#define VSLOT(n) virtual void slot##n();
#define VSLOT10(n) VSLOT(n##0) VSLOT(n##1) VSLOT(n##2) VSLOT(n##3) VSLOT(n##4) \
    VSLOT(n##5) VSLOT(n##6) VSLOT(n##7) VSLOT(n##8) VSLOT(n##9)

class Helicopter {
public:
    VSLOT10(0) VSLOT10(1) VSLOT10(2) VSLOT10(3)
    VSLOT(40)
    virtual void stopEngine(); // vtable +0xa4

    void _applyStopCondition();

    unsigned char pad0[0x84 - 4];
    int m_wheelCount;
    HelicopterWheel* m_wheels;
    unsigned char pad1[0x1a9 - 0x8c];
    bool m_engineOn;
    unsigned char pad2[0x225 - 0x1aa];
    unsigned char m_keepEngine : 1;
    unsigned char pad3[0x3d4 - 0x226];
    float m_rotorSpeed;
};

void Helicopter::_applyStopCondition()
{
    bool wheelActive = false;
    for (int i = 0; i < m_wheelCount; ++i) {
        if (m_wheels[i].contact != 0.0f) {
            wheelActive = true;
            break;
        }
    }
    if (!m_keepEngine && m_rotorSpeed <= 0.05f && m_engineOn && !wheelActive)
        stopEngine();
}
