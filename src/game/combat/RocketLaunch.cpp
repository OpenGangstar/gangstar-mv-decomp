// Rocket::launch. Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/combat/Rocket.cpp:221. See src/game/world/WCH-LICENSE.txt.
// Miami differences: SetPhysicInfo takes two integer arguments, the circle shape is not a
// sensor, its user data is a Box2DUserInfo, and the launch time is recorded at the end.
// LevelObject slot order follows RocketDestructors.cpp; ISceneNode slot order follows the
// retail _ZTV18BulletTraceManager primary vtable.

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

extern "C" void* memcpy(void*, const void*, unsigned int);

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
};

class quaternion {
public:
    quaternion() : X(0), Y(0), Z(0), W(1) {}
    quaternion& rotationFromTo(const vector3d<float>& from, const vector3d<float>& to);
    float X, Y, Z, W;
};

class CMatrix4 {
public:
    CMatrix4(const CMatrix4& other) : definitelyIdentityMatrix(false)
    {
        memcpy(M, other.M, sizeof(M) + 1);
    }
    float M[16];
    bool definitelyIdentityMatrix;
};
}  // namespace core

namespace video { class IVideoDriver; }

namespace scene {
class IAttributes;
struct SAttributeReadWriteOptions;
class ISceneNodeAnimator;
class ITriangleSelector;
struct SceneNodeString;
struct BoundingBox;

class ISceneNode {
public:
    virtual void serializeAttributes(IAttributes*, SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(IAttributes*, SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void*);
    virtual int getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const SceneNodeString&);
    virtual const BoundingBox& getBoundingBox() const = 0;
    virtual const BoundingBox getTransformedBoundingBox() const;
    virtual const core::CMatrix4& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(core::CMatrix4&);
    virtual core::CMatrix4 getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::CMatrix4&);
    virtual void setVisible(bool);
    virtual int getID() const;
    virtual void setID(int);
    virtual int getUID() const;
    virtual int getScopeID() const;
    virtual void addChild(ISceneNode*);
    virtual bool removeChild(ISceneNode*);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(ISceneNodeAnimator*);
    virtual void removeAnimator(ISceneNodeAnimator*);
    virtual void removeAnimators();
    virtual void addBindedAnimator(ISceneNodeAnimator*);
    virtual void removeBindedAnimator(ISceneNodeAnimator*);
    virtual void removeBindedAnimators();
    virtual void* getMaterial(unsigned int) const;
    virtual unsigned int getMaterialCount() const;
    virtual void notifyMaterialChanged();
    virtual const core::vector3d<float>& getScale() const;
    virtual void setScale(const core::vector3d<float>&);
    virtual const core::quaternion& getRotation() const;
    virtual void setRotation(const core::quaternion&);
    virtual const core::vector3d<float>& getPosition() const;
    virtual void setPosition(const core::vector3d<float>&);
    virtual void* getUserProperty() const;
    virtual const char* getUserPropertyStr() const;
    virtual ITriangleSelector* getTriangleSelector() const;
    virtual void setTriangleSelector(ITriangleSelector*);
    virtual void updateAbsolutePosition(bool);
    virtual int getType() const;
    virtual ISceneNode* clone();
    virtual void setGameData(void*);
    virtual void* getGameData() const;
    virtual void setCameraOffset(float);
    virtual float getCameraOffset() const;
    virtual void setRenderingLayer(int);
    virtual int getRenderingLayer() const;
    virtual void onMaterialChanged();
    virtual void resetTransform(bool);
    virtual void setNodeHierarchyAsShadowCaster(bool);
    virtual void onDelete();
    virtual void notifyVisibilityChanged(bool);
    virtual void onChangedSceneManager();
};
}  // namespace scene
}  // namespace glitch

typedef glitch::core::vector3d<float> Vector3;

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void SetZero() { x = 0.0f; y = 0.0f; }
    void Set(float x_, float y_) { x = x_; y = y_; }
    float x, y;
};

struct b2MassData {
    float mass;
    b2Vec2 center;
    float I;
};

struct b2BodyDef {
    b2BodyDef()
    {
        massData.center.SetZero();
        massData.mass = 0.0f;
        massData.I = 0.0f;
        userData = 0;
        position.Set(0.0f, 0.0f);
        angle = 0.0f;
        linearDamping = 0.0f;
        angularDamping = 0.0f;
        allowSleep = true;
        isSleeping = false;
        fixedRotation = false;
        isBullet = false;
    }
    b2MassData massData;
    void* userData;
    b2Vec2 position;
    float angle;
    float linearDamping;
    float angularDamping;
    bool allowSleep;
    bool isSleeping;
    bool fixedRotation;
    bool isBullet;
};

struct b2FilterData {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

enum b2ShapeType { e_unknownShape = -1, e_circleShape, e_polygonShape };

struct b2ShapeDef {
    b2ShapeDef()
    {
        type = e_unknownShape;
        userData = 0;
        friction = 0.2f;
        restitution = 0.0f;
        density = 0.0f;
        filter.categoryBits = 0x0001;
        filter.maskBits = 0xFFFF;
        filter.groupIndex = 0;
        isSensor = false;
    }
    virtual ~b2ShapeDef() {}
    b2ShapeType type;
    void* userData;
    float friction;
    float restitution;
    float density;
    bool isSensor;
    b2FilterData filter;
};

struct b2CircleDef : public b2ShapeDef {
    b2CircleDef()
    {
        type = e_circleShape;
        localPosition.SetZero();
        radius = 1.0f;
    }
    b2Vec2 localPosition;
    float radius;
};

class b2Body {
public:
    void* CreateShape(b2ShapeDef* def);
    void SetMassFromShapes();
    void SetUserData(void* data) { userData = data; }
    void SetLinearVelocity(const b2Vec2& v) { linearVelocity = v; }
    void WakeUp()
    {
        flags &= ~8;
        sleepTime = 0.0f;
    }

    unsigned short flags;
    unsigned char unobserved2[64 - 2];
    b2Vec2 linearVelocity;                                   // +64
    unsigned char unobserved72[140 - 72];
    float sleepTime;                                         // +140
    void* userData;                                          // +144
};

class b2World {
public:
    b2Body* CreateBody(const b2BodyDef* def);
};

class PhysicAttributes {
public:
    void SetPhysicInfo(const PhysicAttributes& other, int, int);
    void SetIsOnGround(int, bool);
    static b2World* s_world;

    int index;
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
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vector3 GetRight() const;
    virtual Vector3 GetFront() const;
    virtual void SetPosition(const Vector3&);
    virtual void SetRotation(const Vector3&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void enable();
    virtual void disable();
    virtual void init();
    virtual void clean();
    virtual void applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void playSFX(int);


    unsigned short flags;                                    // +4
    unsigned char unknown06[16 - 6];
    glitch::scene::ISceneNode* sceneNode;                    // +16
    unsigned char unknown14[24 - 20];
    PhysicAttributes* physics;                               // +24
};

class Box2DUserInfo {
public:
    Box2DUserInfo(LevelObject* owner, float, float, float, float, bool, void*, float, float);
    unsigned char storage[36];
};

class GameObjectManager {
public:
    void Add(LevelObject* object, int);
    static GameObjectManager* s_gom;
};

class Character : public LevelObject {
};

class ITimer {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual unsigned int getRealTime() const;                // +16
};

struct SceneManager {
    unsigned char unknown00[4];
    glitch::scene::ISceneNode* rootSceneNode;                // +4
};

struct Device {
    unsigned char unknown00[28];
    SceneManager* sceneManager;                              // +28
    ITimer* timer;                                           // +32
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown00000[0x179bc];
    Device* device;                                          // +0x179bc
};

class Rocket : public LevelObject {
public:
    void launch(Vector3 direction);

private:
    unsigned char unknown28[44 - 28];
    b2Body* body;                                            // +44
    void* rocketTemplate;                                    // +48
    Character* launcher;                                     // +52
    unsigned char unknown38[64 - 56];
    int speed;                                               // +64
    int radius;                                              // +68
    unsigned char unknown48[80 - 72];
    int launchTimer;                                         // +80
    unsigned int launchTime;                                 // +84
    bool exploded;                                           // +88
    bool launched;                                           // +89
    Vector3 direction;                                       // +92
    Vector3 origin;                                          // +104
};

void Rocket::launch(Vector3 direction)
{
    this->direction = direction;
    physics->SetPhysicInfo(*launcher->physics, 0, 0);
    origin = GetPosition();
    launched = true;
    launchTimer = 0;
    glitch::core::CMatrix4 transformation(sceneNode->getAbsoluteTransformation());
    Application::GetInstance()->device->sceneManager->rootSceneNode->addChild(sceneNode);
    sceneNode->setRelativeTransformation(transformation);
    if (direction.getLengthSQ() == 0.0f) {
        direction = -GetRight();
    } else {
        glitch::core::quaternion rotation;
        rotation.rotationFromTo(direction, Vector3(1, 0, 0));
        sceneNode->setRotation(rotation);
    }
    sceneNode->updateAbsolutePosition(false);
    sceneNode->setVisible(true);
    b2BodyDef bodyDefinition;
    bodyDefinition.position = b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f);
    bodyDefinition.allowSleep = true;
    body = PhysicAttributes::s_world->CreateBody(&bodyDefinition);
    b2CircleDef circle;
    circle.radius = static_cast<float>(radius) / 100.0f;
    circle.density = 1.0f;
    circle.restitution = 0.0f;
    circle.friction = 0.3f;
    circle.filter.categoryBits = 2;
    circle.filter.maskBits = 0xffff;
    circle.filter.groupIndex = physics->index + 1;
    body->CreateShape(&circle);
    body->SetUserData(new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Weapon\\Rocket.cpp", 167, 0)
        Box2DUserInfo(this, 0.0f, 0.0f, 0.0f, 0.0f, false, reinterpret_cast<void*>(-1), 0.0f, 0.0f));
    body->SetMassFromShapes();
    GameObjectManager::s_gom->Add(this, 0);
    body->SetLinearVelocity(b2Vec2(static_cast<float>(speed) * direction.X, static_cast<float>(speed) * direction.Y));
    body->WakeUp();
    physics->SetIsOnGround(0, false);
    launchTime = Application::GetInstance()->device->timer->getRealTime();
}
