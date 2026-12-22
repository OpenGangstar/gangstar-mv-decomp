// Character::turnToward(const vector3d<float>&, bool), Miami reconstruction from retail assembly.
// Turns the scene node to face a world point in the XY plane. When onlyWhileTurning is set, the
// node is only re-oriented while a turn is pending. The pending flag is cleared afterwards.
// Partial ABI views only: virtual slots without a known name are placeholders named by slot index.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d<T>& normalize();
    T dotProduct(const vector3d& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
};

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion& fromAngleAxis(float angle, const vector3d<float>& axis);
    quaternion& rotationFromTo(const vector3d<float>& from, const vector3d<float>& to);
    quaternion& normalize();

    float X, Y, Z, W;
};
}
namespace scene {
class ISceneNode {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38();
    virtual void setRotation(const core::quaternion& rotation); // slot 39 (+156)
    virtual void slot40(); virtual void slot41(); virtual void slot42(); virtual void slot43();
    virtual void slot44(); virtual void slot45();
    virtual void slot46(int value);           // slot 46 (+184)
};
}
}
typedef glitch::core::vector3d<float> Vector3;

class Character {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual Vector3 GetPosition() const;       // slot 23 (+92)

    void turnToward(const Vector3& target, bool onlyWhileTurning);

    unsigned char unobserved4[12];
    glitch::scene::ISceneNode* sceneNode;     // +16
    unsigned char unobserved14[0x677 - 0x14];
    bool turnPending;                          // 0x677
};

void Character::turnToward(const Vector3& target, bool onlyWhileTurning)
{
    if (onlyWhileTurning && !turnPending)
        return;
    Vector3 position = GetPosition();
    const float dx = target.X - position.X;
    const float dy = target.Y - position.Y;
    Vector3 direction(dx, dy, 0.0f);
    direction.normalize();
    glitch::core::quaternion rotation;
    if (Vector3(-direction.X, direction.Y, direction.Z).dotProduct(Vector3(0.0f, -1.0f, 0.0f)) == -1.0f) {
        rotation.fromAngleAxis(3.14159265f, Vector3(0.0f, 0.0f, 1.0f));
    } else {
        rotation.rotationFromTo(Vector3(0.0f, -1.0f, 0.0f), Vector3(-dx, dy, 0.0f));
    }
    rotation.normalize();
    sceneNode->setRotation(rotation);
    sceneNode->slot46(0);
    turnPending = false;
}
