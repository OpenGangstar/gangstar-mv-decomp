// Grenade.cpp: one source for the retail translation unit Grenade.cpp (STT_FILE #4261),
// verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the former per-function
// units (CombatGrenadeLoad.cpp, GrenadeDestructors.cpp, GrenadeLauncher.cpp, GrenadeTimer.cpp,
// Grenade::debug from GrenadeAccessors.cpp and Grenade::explode from
// GrenadeMolotovExplode.cpp). Functions appear in retail address order; launch follows the
// matched Rocket::launch.
//
// The destructors follow the Rocket destructor shape with Miami offsets, adapted from
// gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/combat/Rocket.cpp:126
// and Rocket.h (MIT notice retained in src/game/world/WCH-LICENSE.txt); explode follows the
// matched Rocket::explode (sound 231, no damage flag). The LevelObject virtual declarations
// follow src/game/combat/WeaponDestructors.cpp; uncalled return types are provisional. The
// rest is reconstructed from Miami retail assembly.
//
// Grenade::getBody is a retail WEAK inline virtual reached only through Grenade's vtable.
// Update is the key function, so this unit emits the vtable; getBody stays listed in kept_weak.
//
// Partial Miami ABI views; field names are provisional. Grenade holds the Box2D body +44,
// the launching weapon +48, the launcher +52, damage and radius +56/+60, explosion size
// +72, the launch timer +80, the timer start +92 and the exploded/launched flags +96/+97.

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

extern "C" void* memcpy(void*, const void*, unsigned int);
extern "C" float fabsf(float);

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
struct Grenade : GameObjectBasic {
    int value64;    // +64
    int value68;    // +68
    int value72;    // +72
    int value76;    // +76
    int value80;    // +80
    int value84;    // +84
    int value88;    // +88
};
} // namespace Structs

class ITimer {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual unsigned int getRealTime() const;   // +16
};

// The timer is the device timer reached through Application (+0x179bc device,
// +0x20 timer, slot 4).
struct SceneManager {
    unsigned char unknown00[4];
    glitch::scene::ISceneNode* rootSceneNode;   // +0x04
};

struct Device {
    unsigned char unknown00[0x1c];
    SceneManager* sceneManager;                 // +0x1c
    ITimer* timer;                              // +0x20
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown00000[0x179bc];
    Device* device;                             // +0x179bc
};

class SoundManager {
public:
    static SoundManager* getInstance();
    int fireAndForget(int sound, const Vector3* position, bool loop, int flags);
};

class LevelObject;

class Explosion {
public:
    static void loadExplosion(int type);
    static void drawExplosion(int type, const Vector3& position, Vector3 scale);
    static void applyExplosionDamage(LevelObject* source, LevelObject* attacker,
                                     Vector3 position, float radius, int damage, bool flag);
};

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

struct b2Shape {
    unsigned char unknown00[0x1c];
    float restitution;          // +0x1c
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

    unsigned short flags;       // +0x00
    unsigned char unknown02[0x04 - 0x02];
    b2Vec2 position;            // +0x04
    unsigned char unknown0c[0x40 - 0x0c];
    b2Vec2 linearVelocity;      // +0x40
    float unknown72;            // +0x48
    float unknown76;            // +0x4c
    float unknown80;            // +0x50
    float unknown84;            // +0x54
    unsigned char unknown58[0x64 - 0x58];
    b2Shape* shapeList;         // +0x64
    unsigned char unknown68[0x8c - 0x68];
    float sleepTime;            // +0x8c
    void* userData;             // +0x90
};

class b2World {
public:
    b2Body* CreateBody(const b2BodyDef* def);
    void DestroyBody(b2Body* body);
};

class Box2DUserInfo {
public:
    Box2DUserInfo(LevelObject* object, float, float, float, float, bool, void*, float, float);
    ~Box2DUserInfo();
    static void Free(void* storage);

private:
    unsigned char unknown0[36];
};

class GameObjectManager {
public:
    void Add(LevelObject* object, int flags);
    static GameObjectManager* s_gom;
};

class PhysicAttributes {
public:
    PhysicAttributes(int type, b2Body* body, bool dynamic);
    ~PhysicAttributes();
    // PhysicAttributes::SetPhysicInfo is at 0x2ad4c0.
    void SetPhysicInfo(const PhysicAttributes& source, int sourceIndex, int targetIndex);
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
    virtual Vector3 GetPosition() const; // +92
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

    void Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory);

    unsigned short flags;           // +4
    unsigned char unknown6[10];
    glitch::scene::ISceneNode* sceneNode;   // +16
    unsigned char unknown20[4];
    PhysicAttributes* physics;      // +24, read through a Character by Grenade::setLauncher

protected:
    char* name;                     // +28
    unsigned char unknown32[12];
};

class Character : public LevelObject {
public:
    void onGrenadeLaunched();
};

struct Weapon {
    int getRange() const;

    unsigned char unknown00[0x6c];
    int activeProjectile;       // +0x6c
    unsigned int fuseTime;      // +0x70
};

class Grenade : public LevelObject {
public:
    Grenade();
    virtual void Update(int elapsed);
    virtual const void* getBody() const;
    virtual ~Grenade();
    virtual void debug(glitch::video::IVideoDriver* driver);

    void startTimer();
    void explode(bool drawEffect);
    void setLauncher(Character* character);
    void Load(const Structs::Grenade& data);
    void launch(Vector3 direction, Vector3 position, bool detonate);

private:
    b2Body* body;             // +44
    Weapon* weapon;           // +48
    Character* launcher;      // +52
    int damage;               // +56
    int damageRadius;         // +60
    int value64;              // +64
    int value68;              // +68
    int explosionSize;        // +72
    int launchDelay;              // +76
    int launchTimer;          // +80
    int flightTime;              // +84
    unsigned int value88;     // +88, launch range
    unsigned int timerStart;  // +92
    bool exploded;            // +96
    bool launched;            // +97
    bool flag98;              // +98
    Vector3 value100;         // +100
    Vector3 value112;         // +112
    Vector3 value124;         // +124
    float value136;           // +136
    float value140;           // +140
    float value144;           // +144
    float value148;           // +148
    float value152;           // +152
    float value156;           // +156
    float value160;           // +160
    float value164;           // +164
    float value168;           // +168
    float value172;           // +172
    float value176;           // +176
    float verticalSpeed;           // +180
    float height;           // +184
    float gravity;           // +188
};

inline const void* Grenade::getBody() const
{
    return body;
}

void Grenade::debug(glitch::video::IVideoDriver*)
{
}

void Grenade::startTimer()
{
    timerStart = Application::GetInstance()->device->timer->getRealTime();
}

void Grenade::explode(bool drawEffect)
{
    b2Body* state = body;
    state->flags |= 8;
    state->sleepTime = 0.0f;
    state->linearVelocity.x = 0.0f;
    state->linearVelocity.y = 0.0f;
    state->unknown72 = 0.0f;
    state->unknown76 = 0.0f;
    state->unknown80 = 0.0f;
    state->unknown84 = 0.0f;
    exploded = true;
    SoundManager* sound = SoundManager::getInstance();
    Vector3 position = GetPosition();
    sound->fireAndForget(231, &position, false, 0);
    if (drawEffect) {
        Vector3 effectPosition = GetPosition();
        float size = static_cast<float>(explosionSize);
        Explosion::drawExplosion(0, effectPosition, Vector3(size, size, size));
    }
    Explosion::applyExplosionDamage(this, launcher, GetPosition(),
                                    static_cast<float>(damageRadius), damage, false);
    weapon->activeProjectile = 0;
}

void Grenade::setLauncher(Character* character)
{
    launcher = character;
    physics->SetPhysicInfo(*character->physics, 0, 0);
}

// Moves the flying grenade (one Box2D unit is 100 world units) or bounces it off the ground,
// tells the launcher once the launch delay has passed and explodes it when the fuse runs out.
void Grenade::Update(int elapsed)
{
    if (body) {
        flightTime += elapsed;
        float x = body->position.x * 100.0f;
        float y = body->position.y * 100.0f;
        float delta = static_cast<float>(elapsed);
        height = verticalSpeed * delta + height;
        float newHeight = height;
        verticalSpeed = verticalSpeed - delta / gravity;
        if (newHeight > physics->GetHeight(GetPosition(), 10.0f, 0, false)) {
            SetPosition(Vector3(x, y, height));
        } else {
            const b2Body* current = static_cast<const b2Body*>(getBody());
            float speedY = current->linearVelocity.y;
            float speedX = current->linearVelocity.x;
            float bounce = static_cast<const b2Body*>(getBody())->shapeList->restitution;
            b2Body* state = const_cast<b2Body*>(static_cast<const b2Body*>(getBody()));
            state->linearVelocity.y = speedY * bounce;
            state->linearVelocity.x = speedX * bounce;
            float speed = fabsf(verticalSpeed);
            verticalSpeed = bounce * speed;
            SetPosition(Vector3(x, y, physics->GetHeight(GetPosition(), 10.0f, 0, false) + 1.0f));
        }
        physics->ResetPlaneGrounds();
    }
    if (launched) {
        launchTimer += elapsed;
        if (launchTimer >= launchDelay) {
            launcher->onGrenadeLaunched();
            launchTimer = 0;
            launched = false;
        }
    }
    if (Application::GetInstance()->device->timer->getRealTime() - timerStart > weapon->fuseTime)
        explode(true);
    if (exploded) {
        flags |= 16;
        exploded = false;
    }
}

void Grenade::Load(const Structs::Grenade& data)
{
    LevelObject::Load(data, 0);
    delete[] name;
    name = 0;
    damage = data.value72;
    damageRadius = data.value76;
    value64 = data.value88;
    value68 = data.value80;
    explosionSize = data.value64;
    launchDelay = data.value84;
    physics = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Weapon\\Grenade.cpp", 87, 1)
        PhysicAttributes(1, 0, true);
}

Grenade::~Grenade()
{
    if (body) {
        Box2DUserInfo* info = static_cast<Box2DUserInfo*>(body->userData);
        if (info) {
            info->~Box2DUserInfo();
            Box2DUserInfo::Free(info);
            body->userData = 0;
        }
        PhysicAttributes::s_world->DestroyBody(body);
        body = 0;
    }
    if (physics) {
        delete physics;
        physics = 0;
    }
    if (launched) {
        launcher->onGrenadeLaunched();
        launchTimer = 0;
        launched = false;
    }
    flightTime = 0;
}

Grenade::Grenade()
{
    exploded = false;
    launched = false;
    flag98 = false;
    body = 0;
    weapon = 0;
    launcher = 0;
    launchTimer = 0;
    flightTime = 0;
    value88 = 0;
    timerStart = 0;
    value124.Y = 0;
    value124.Z = 0;
    value136 = 0;
    value140 = 0;
    value144 = 0;
    value148 = 0;
    value152 = 0;
    value156 = 0;
    value160 = 0;
    value164 = 0;
    value168 = 0;
    value172 = 0;
    value176 = 0;
    verticalSpeed = 0;
    value100.X = 0;
    value100.Y = 0;
    value100.Z = 0;
    value112.X = 0;
    value112.Y = 0;
    value112.Z = 0;
    value124.X = 0;
    height = 0;
    gravity = 300.0f;
    Explosion::loadExplosion(0);
}

void Grenade::launch(Vector3 direction, Vector3 position, bool detonate)
{
    value100 = direction;
    physics->SetPhysicInfo(*launcher->physics, 0, 0);
    value112 = value124 = position;
    launched = true;
    launchTimer = 0;
    flightTime = 0;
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
    circle.radius = static_cast<float>(value68) / 100.0f;
    circle.density = 1.0f;
    circle.friction = 0.3f;
    circle.restitution = 0.54f;
    circle.filter.categoryBits = 2;
    circle.filter.maskBits = 0xffff;
    circle.filter.groupIndex = physics->index + 1;
    body->CreateShape(&circle);
    body->SetUserData(new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Weapon\\Grenade.cpp", 206, 0)
        Box2DUserInfo(this, 0.0f, 0.0f, 0.0f, 0.0f, false, reinterpret_cast<void*>(-1), 0.0f, 0.0f));
    body->SetMassFromShapes();
    GameObjectManager::s_gom->Add(this, 0);
    body->SetLinearVelocity(b2Vec2(static_cast<float>(value64) * direction.X,
                                   static_cast<float>(value64) * direction.Y));
    body->WakeUp();
    physics->SetIsOnGround(0, false);
    if (detonate)
        explode(true);
    float range = static_cast<float>(weapon->getRange());
    if (static_cast<float>(value88) > range)
        value88 = static_cast<unsigned int>(range);
    value160 = static_cast<float>(value88);
    value172 = value160 / static_cast<float>(value64 * 2) * 10.0f;
    verticalSpeed = value172 / gravity;
    height = position.Z;
    value100.Z = 0.0f;
    sceneNode->setScale(Vector3(2.0f, 2.0f, 2.0f));
}
