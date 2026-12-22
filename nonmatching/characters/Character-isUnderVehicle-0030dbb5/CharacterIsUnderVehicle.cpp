// Character::isUnderVehicle() const, Miami reconstruction.
// Reconstructed from Miami retail assembly (no WCH counterpart). Partial ABI views only;
// virtual slots and field names describe observed use, not recovered identities.

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
};
} }
typedef glitch::core::vector3d<float> Vector3;

class Vehicle {
public:
    void getCollisionRect(Vector3* corners, float margin);
};

namespace {
// Signed area test: negative when point lies to the right of edge a->b.
inline float edgeSide(const Vector3& a, const Vector3& b, const Vector3& p)
{
    return (p.Y - a.Y) * (b.X - a.X) - (p.X - a.X) * (b.Y - a.Y);
}
}

class Character {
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
    virtual Vector3 GetPosition() const;  // slot 23 (+92)

    bool isUnderVehicle() const;

    unsigned char unknown4[0x560 - 4];
    Vehicle* nearbyVehicle;               // 0x560
};

bool Character::isUnderVehicle() const
{
    if (!nearbyVehicle)
        return false;

    Vector3 corners[4];
    nearbyVehicle->getCollisionRect(corners, 50.0f);
    const Vector3 position = GetPosition();
    const Vector3 p(position);
    const Vector3 a(corners[0]);
    const Vector3 b(corners[1]);
    const Vector3 c(corners[2]);
    const Vector3 d(corners[3]);

    if (edgeSide(a, b, p) < 0.0f)
        return false;
    if (edgeSide(b, c, p) < 0.0f)
        return false;
    if (edgeSide(c, d, p) < 0.0f)
        return false;
    return !(edgeSide(d, a, p) < 0.0f);
}
