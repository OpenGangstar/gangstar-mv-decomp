// Reconstructed from Miami retail assembly (no WCH counterpart).
// getTargetPointedByWeapon casts a ray from the camera along the view
// direction for the weapon range; debug draws 200-unit aim lines from the
// weapon (and from the second hand node at +0x94 for double weapons).

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    vector3d operator+(const vector3d& other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }
    vector3d& normalize();
};
class quaternion;
struct matrix4 {
    float M[16];
};
}
namespace video {
class IVideoDriver;
struct SColor {
    unsigned char r, g, b, a;
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
        : r(red), g(green), b(blue), a(alpha) {}
};
}
namespace scene {
class ISceneNode {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual const core::matrix4& getAbsoluteTransformation() const; // +56

    core::vector3d<float> getAbsolutePosition() const;
};
}
}

typedef glitch::core::vector3d<float> Vector3;

class b2Body;
struct b2BodyUserData {
    class LevelObject* owner;               // +0x00
};
class b2Body {
public:
    unsigned char unknown00[0x90];
    b2BodyUserData* userData;               // +0x90
};
class b2Shape {
public:
    unsigned char unknown00[0x0c];
    b2Body* body;                           // +0x0c
};

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual Vector3 getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vector3 GetPosition() const; // +92
    virtual void unknownSlot24();
    virtual void unknownSlot25();
    virtual Vector3 getDirection() const; // +104

    bool TestRay(const Vector3& start, const Vector3& ray, bool a, bool b, bool c,
                 Vector3* hitPoint, Vector3* hitNormal, b2Shape** shape, Vector3* extra);
};


class Character : public LevelObject {
};

class CameraManager {
public:
    static CameraManager* getInstance();
    const Vector3& getPosition() const;
    const Vector3& getLookAt() const;
};

class GS3DStuff {
public:
    static void draw3DLineBuffered(const Vector3& start, const Vector3& end,
                                   glitch::video::SColor color);
};

class Weapon : public LevelObject {
public:
    int getRange() const;
    bool isDouble() const;

    LevelObject* getTargetPointedByWeapon(Character* character);
    void debug(glitch::video::IVideoDriver* driver);

private:
    unsigned char unknown04[0x94 - 0x04];
    glitch::scene::ISceneNode* secondNode;  // +0x94
};

LevelObject* Weapon::getTargetPointedByWeapon(Character* character)
{
    Vector3 start = CameraManager::getInstance()->getPosition();
    Vector3 direction = CameraManager::getInstance()->getLookAt() - start;
    direction.normalize();
    Vector3 hitPoint(0.0f, 0.0f, 0.0f);
    Vector3 hitNormal(0.0f, 0.0f, 0.0f);
    b2Shape* shape = 0;
    float range = static_cast<float>(getRange());
    character->TestRay(start, direction * range, false, true, false,
                       &hitPoint, &hitNormal, &shape, 0);
    if (shape) {
        b2BodyUserData* data = shape->body->userData;
        if (data)
            return data->owner;
    }
    return 0;
}

void Weapon::debug(glitch::video::IVideoDriver*)
{
    Vector3 direction = getDirection();
    Vector3 position = GetPosition();
    {
        Vector3 end = position + direction * 200.0f;
        GS3DStuff::draw3DLineBuffered(position, end, glitch::video::SColor(0, 255, 0, 255));
    }
    if (isDouble()) {
        const glitch::core::matrix4& transform = secondNode->getAbsoluteTransformation();
        float axisX = transform.M[0];
        float axisY = transform.M[1];
        float axisZ = transform.M[2];
        Vector3 secondPosition = secondNode->getAbsolutePosition();
        Vector3 end = secondPosition + Vector3(axisX, axisY, axisZ) * 200.0f;
        GS3DStuff::draw3DLineBuffered(secondPosition, end, glitch::video::SColor(0, 255, 0, 255));
    }
}
