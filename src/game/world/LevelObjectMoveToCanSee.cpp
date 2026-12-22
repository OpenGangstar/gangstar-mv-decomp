// Reconstructed from Miami retail assembly (canSeeLevelObject differs from
// West Coast Hustle: Miami only tests the squared distance).
// Partial Miami ABI view: Miami primary slots 21/22 GetMatID/GetTriID,
// 23 GetPosition, 24 GetRotation, 27 SetPosition, 29 SetRotation(quaternion);
// PhysicAttributes* at +24. Unnamed slots are placeholders.

namespace glitch {
namespace core {
template<class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T X, Y, Z;
};
class quaternion;
} // namespace core
} // namespace glitch

class PhysicAttributes {
public:
    void Init(unsigned short matID, unsigned short triID,
              const glitch::core::vector3d<float>& position);
};

class LevelObject {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20();
    virtual unsigned short GetMatID() const;                   // +84
    virtual unsigned short GetTriID() const;                   // +88
    virtual glitch::core::vector3d<float> GetPosition() const; // +92
    virtual const glitch::core::quaternion& GetRotation() const; // +96
    virtual void slot25(); virtual void slot26();
    virtual void SetPosition(const glitch::core::vector3d<float>& position); // +108
    virtual void slot28();
    virtual void SetRotation(const glitch::core::quaternion& rotation);     // +116

    bool isEnabled() const;
    void moveTo(LevelObject* other);
    bool canSeeLevelObject(LevelObject* other, glitch::core::vector3d<float>& point);

private:
    unsigned char unknown4[20];
    PhysicAttributes* physics; // +24
};

void LevelObject::moveTo(LevelObject* other)
{
    if (isEnabled()) {
        SetRotation(other->GetRotation());
        SetPosition(other->GetPosition());
        physics->Init(other->GetMatID(), other->GetTriID(), GetPosition());
    }
}

bool LevelObject::canSeeLevelObject(LevelObject* other, glitch::core::vector3d<float>& point)
{
    return (GetPosition() - other->GetPosition()).getLengthSQ() < 25000000.0f;
}
