// Character::resetTurning(bool), Miami reconstruction from retail assembly.
// Optionally re-orients the scene node from the accumulated turn direction (the model's down axis
// is rotated onto (X, -Y, -Z); a straight-down direction uses a half turn about Z), then clears
// the turning state.
// Partial ABI views only: virtual slots without a known name are placeholders named by slot index.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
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
    void resetTurning(bool reorient);

    unsigned char unobserved0[16];
    glitch::scene::ISceneNode* sceneNode;     // +16
    unsigned char unobserved14[0x654 - 0x14];
    Vector3 turnDirection;                     // 0x654
    unsigned char unobserved660[4];
    bool turning;                              // 0x664
};

void Character::resetTurning(bool reorient)
{
    if (reorient) {
        const float x = turnDirection.X;
        const float y = -turnDirection.Y;
        const float z = -turnDirection.Z;
        glitch::core::quaternion rotation;
        if (__builtin_expect(Vector3(0.0f, -1.0f, 0.0f).dotProduct(Vector3(x, y, z)) == -1.0f, 0)) {
            rotation.fromAngleAxis(3.14159265f, Vector3(0.0f, 0.0f, 1.0f));
        } else {
            rotation.rotationFromTo(Vector3(0.0f, -1.0f, 0.0f), Vector3(x, y, z));
        }
        rotation.normalize();
        sceneNode->setRotation(rotation);
        sceneNode->slot46(0);
    }
    turning = false;
    turnDirection.X = 0.0f;
    turnDirection.Y = 0.0f;
    turnDirection.Z = 0.0f;
}
