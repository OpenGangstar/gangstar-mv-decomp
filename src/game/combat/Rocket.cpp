// Rocket.cpp: one source for the retail translation unit Rocket.cpp (STT_FILE #4323),
// verified in miami_tu_v1. It merges the bodies of the former per-function units
// (RocketAccessors.cpp, RocketExplode.cpp, RocketLauncher.cpp, RocketUpdate.cpp,
// CombatRocket.cpp, RocketDestructors.cpp and RocketLaunch.cpp) on one class view.
// Functions appear in retail address order. ~Rocket is the key function, so the
// Rocket vtable is emitted here, as in retail.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/combat/Rocket.cpp and Rocket.h. MIT notice retained in
// src/game/world/WCH-LICENSE.txt. Miami differences are reconstructed from Miami
// retail assembly: the explosion sound is SoundManager::fireAndForget(249), the
// effect and damage sizes are integer fields converted to float, GetHeight takes an
// extra 10.0f argument, a rocket that stays above ground explodes silently after its
// template lifetime, SetPhysicInfo takes two integer arguments, the circle shape is
// not a sensor, its user data is a Box2DUserInfo and the launch time is recorded at
// the end of launch. LevelObject slot order follows the retail _ZTV6Rocket; ISceneNode
// slot order follows the retail _ZTV18BulletTraceManager primary vtable. Field names
// are provisional.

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
    vector3d() {}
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

namespace collada { class CColladaFactory; }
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

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

typedef glitch::core::vector3d<float> Vector3;

namespace Structs {
struct GameObjectBasic {
    unsigned char unknown0[0x40];
};
struct Rocket : GameObjectBasic {
    int value64;    // +64
    float value68;  // +68
    int value72;    // +72
    int value76;    // +76
    int value80;    // +80
    int value84;    // +84
    int value88;    // +88
};
}  // namespace Structs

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
    void* GetUserData() { return userData; }
    void SetUserData(void* data) { userData = data; }
    void SetLinearVelocity(const b2Vec2& v) { linearVelocity = v; }
    void WakeUp()
    {
        flags &= ~8;
        sleepTime = 0.0f;
    }

    unsigned short flags;                                    // +0
    float x;                                                 // +4
    float y;                                                 // +8
    unsigned char unobserved12[64 - 12];
    b2Vec2 linearVelocity;                                   // +64
    float angularVelocity;                                   // +72
    b2Vec2 force;                                            // +76
    float torque;                                            // +84
    unsigned char unobserved88[140 - 88];
    float sleepTime;                                         // +140
    void* userData;                                          // +144
};

class b2World {
public:
    b2Body* CreateBody(const b2BodyDef* def);
    void DestroyBody(b2Body* body);
};

class PhysicAttributes {
public:
    PhysicAttributes(int type, b2Body* body, bool dynamic);
    ~PhysicAttributes();
    void SetPhysicInfo(const PhysicAttributes& other, int sourceIndex, int targetIndex);
    void SetIsOnGround(int, bool);
    float GetHeight(const Vector3& position, float range, int flags, bool exact);
    void ResetPlaneGrounds();
    static b2World* s_world;

    int index;
    unsigned char unknown4[88 - 4];
};

class LevelObject {
public:
    LevelObject();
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
    virtual Vector3 GetPosition() const;                     // +92
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vector3 GetRight() const;
    virtual Vector3 GetFront() const;
    virtual void SetPosition(const Vector3&);                // +108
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

    void Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory);

    unsigned short flags;                                    // +4
    unsigned char unknown06[16 - 6];
    glitch::scene::ISceneNode* sceneNode;                    // +16
    unsigned char unknown20[24 - 20];
    PhysicAttributes* physics;                               // +24
    char* name;                                              // +28
    unsigned char unknown32[44 - 32];
};

class Character : public LevelObject {
public:
    void onRocketLaunched();
};

class Box2DUserInfo {
public:
    Box2DUserInfo(LevelObject* owner, float, float, float, float, bool, void*, float, float);
    ~Box2DUserInfo();
    static void Free(void* storage);
    unsigned char storage[36];
};

class GameObjectManager {
public:
    void Add(LevelObject* object, int);
    static GameObjectManager* s_gom;
};

class SoundManager {
public:
    static SoundManager* getInstance();
    int fireAndForget(int sound, const Vector3* position, bool loop, int flags);
};

class Explosion {
public:
    static void loadExplosion(int type);
    static void drawExplosion(int type, const Vector3& position, Vector3 scale);
    static void applyExplosionDamage(LevelObject* source, LevelObject* attacker,
                                     Vector3 position, float radius, int damage, bool flag);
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

struct RocketTemplate {
    unsigned char unknown00[0x70];
    unsigned int lifetime;                                   // +0x70
};

class Rocket : public LevelObject {
public:
    Rocket();
    virtual ~Rocket();
    // Header inline (retail WEAK), emitted through the Rocket vtable.
    virtual const void* getBody() const { return body; }
    virtual void Update(int elapsed);
    virtual void debug(glitch::video::IVideoDriver* driver);

    void explode(bool drawEffect);
    void setLauncher(Character* character);
    void Load(const Structs::Rocket& data);
    void launch(Vector3 direction);

private:
    b2Body* body;                                            // +44
    RocketTemplate* rocketTemplate;                          // +48
    Character* launcher;                                     // +52
    int damage;                                              // +56
    int damageRadius;                                        // +60
    int speed;                                               // +64
    int radius;                                              // +68
    int explosionSize;                                       // +72
    int launchDelay;                                         // +76
    int launchTimer;                                         // +80
    unsigned int launchTime;                                 // +84
    bool exploded;                                           // +88
    bool launched;                                           // +89
    Vector3 direction;                                       // +92
    Vector3 origin;                                          // +104
};

void Rocket::debug(glitch::video::IVideoDriver*)
{
}

void Rocket::explode(bool drawEffect)
{
    b2Body* state = body;
    state->flags |= 8;
    state->sleepTime = 0.0f;
    state->linearVelocity.x = 0.0f;
    state->linearVelocity.y = 0.0f;
    state->angularVelocity = 0.0f;
    state->force.x = 0.0f;
    state->force.y = 0.0f;
    state->torque = 0.0f;
    exploded = true;
    SoundManager* sound = SoundManager::getInstance();
    Vector3 position = GetPosition();
    sound->fireAndForget(249, &position, false, 0);
    if (drawEffect) {
        Vector3 effectPosition = GetPosition();
        float size = static_cast<float>(explosionSize);
        Explosion::drawExplosion(0, effectPosition, Vector3(size, size, size));
    }
    Explosion::applyExplosionDamage(this, launcher, GetPosition(),
                                    static_cast<float>(damageRadius), damage, false);
}

void Rocket::setLauncher(Character* character)
{
    launcher = character;
    physics->SetPhysicInfo(*character->physics, 0, 0);
}

void Rocket::Update(int elapsed)
{
    if (body) {
        float y = body->y * 100.0f;
        float z = (y - origin.Y) / direction.Y * direction.Z + origin.Z;
        SetPosition(Vector3(body->x * 100.0f, y, z));
    }
    if (launched) {
        launchTimer += elapsed;
        if (launchTimer >= launchDelay) {
            launcher->onRocketLaunched();
            launchTimer = 0;
            launched = false;
        }
    }
    if (GetPosition().Z <= physics->GetHeight(GetPosition(), 10.0f, 0, false)) {
        explode(true);
    } else if (Application::GetInstance()->device->timer->getRealTime() - launchTime >
               rocketTemplate->lifetime) {
        explode(false);
    }
    if (exploded) {
        flags |= 16;
        exploded = false;
    }
    physics->ResetPlaneGrounds();
}

void Rocket::Load(const Structs::Rocket& data)
{
    LevelObject::Load(data, 0);
    delete[] name;
    name = 0;
    damage = data.value72;
    damageRadius = data.value76;
    speed = data.value88;
    radius = data.value80;
    explosionSize = data.value64;
    launchDelay = data.value84;
    physics = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Weapon\\Rocket.cpp", 72, 1)
        PhysicAttributes(1, 0, true);
}

Rocket::~Rocket()
{
    if (body) {
        Box2DUserInfo* info = static_cast<Box2DUserInfo*>(body->GetUserData());
        if (info) {
            info->~Box2DUserInfo();
            Box2DUserInfo::Free(info);
            body->SetUserData(0);
        }
        PhysicAttributes::s_world->DestroyBody(body);
        body = 0;
    }
    if (physics) {
        delete physics;
        physics = 0;
    }
    if (launched) {
        launcher->onRocketLaunched();
        launchTimer = 0;
        launched = false;
    }
}

Rocket::Rocket()
{
    exploded = false;
    body = 0;
    rocketTemplate = 0;
    launcher = 0;
    launchTimer = 0;
    launchTime = 0;
    launched = false;
    direction.X = 0;
    direction.Y = 0;
    direction.Z = 0;
    origin.X = 0;
    origin.Y = 0;
    origin.Z = 0;
    Explosion::loadExplosion(0);
}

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
