// Reconstructed from Miami retail assembly; WCH has no direct counterparts.
// Calls to Weapon accessors stay out of line as in retail. ISceneNode slot
// order follows WeaponDestructors.cpp (getAbsoluteTransformation +56).

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
};
template<class T> class CMatrix4 {
public:
    T M[16];
};
}
namespace io { class IAttributes; class SAttributeReadWriteOptions; }
namespace scene {
class ITimelineController;
class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned);
    virtual void onUpdateTime(unsigned);
    virtual void render(void*);
    virtual unsigned getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const void*);
    virtual const void* getBoundingBox() const;
    virtual const void* getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const; // +56

    core::vector3d<float> getAbsolutePosition() const;
};
}
}

typedef glitch::core::vector3d<float> Vector3;

class Grenade {
public:
    void startTimer();
};

class LevelObject {
public:
    Vector3 GetRight() const;
};

class Weapon : public LevelObject {
public:
    int getWeaponType() const;
    int getClip() const;
    void setClip(int value);
    bool isGun() const;
    bool isAutomatic() const;
    Vector3 getSecondWeaponFront() const;
    Vector3 getSecondWeaponPosition() const;
    Vector3 GetFront() const;
    void startGrenadeTimer();

private:
    unsigned char unknown00[0x80];
    Grenade* grenade;                           // +0x80
    unsigned char unknown84[0x94 - 0x84];
    glitch::scene::ISceneNode* secondNode;      // +0x94
    unsigned char unknown98[0xa2 - 0x98];
    bool automatic;                             // +0xa2
};

Vector3 Weapon::getSecondWeaponFront() const
{
    const float* m = secondNode->getAbsoluteTransformation().M;
    return Vector3(m[0], m[1], m[2]);
}

void WeaponFlameAnimCallback(glitch::scene::ITimelineController*, void* data)
{
    Weapon* weapon = static_cast<Weapon*>(data);
    if (weapon->getClip() == 1)
        weapon->setClip(0);
}

bool Weapon::isAutomatic() const
{
    return isGun() ? automatic : false;
}

Vector3 Weapon::GetFront() const
{
    return -LevelObject::GetRight();
}

Vector3 Weapon::getSecondWeaponPosition() const
{
    return secondNode->getAbsolutePosition();
}

void Weapon::startGrenadeTimer()
{
    if (getWeaponType() == 12 && grenade)
        grenade->startTimer();
}
