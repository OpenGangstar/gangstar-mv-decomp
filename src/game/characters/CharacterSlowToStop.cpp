// Character::slowToStop(), Miami reconstruction.
// Reconstructed from Miami retail assembly (no WCH counterpart). Partial ABI views only;
// virtual slots and field names describe observed use, not recovered identities.

namespace glitch { namespace core {
template<class T> struct vector3d {
    T X, Y, Z;
    vector3d() {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator-=(const vector3d& other) { X -= other.X; Y -= other.Y; Z -= other.Z; return *this; }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
};
} }
typedef glitch::core::vector3d<float> Vector3;

class LevelObject {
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
    virtual Vector3 GetPosition() const;   // slot 23 (+92)
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual float getSpeed() const;        // slot 35 (+140)
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void onStopped();              // slot 41 (+164)
};

class Vehicle : public LevelObject {
public:
    void accelerate(float amount);
    void brake(float amount);
};

class Character : public LevelObject {
public:
    void slowToStop();
    unsigned char unknown4[0x514 - 4];
    Vector3 destination;                   // 0x514
    unsigned char unknown520[0x558 - 0x520];
    Vehicle* vehicle;                      // 0x558
};

void Character::slowToStop()
{
    Vector3 delta(destination);
    delta -= vehicle->GetPosition();
    const float distanceSQ = delta.getLengthSQ();
    const float speed = vehicle->getSpeed();
    if (distanceSQ < 300000.0f && speed > 5.0f) {
        vehicle->brake(1.0f);
        onStopped();
    } else if (distanceSQ < 250000.0f) {
        vehicle->brake(1.0f);
    } else if (distanceSQ < 2000000.0f) {
        vehicle->brake((distanceSQ - 360000.0f) / -160000.0f + 1.0f);
    } else {
        vehicle->accelerate(0.5f);
    }
}
