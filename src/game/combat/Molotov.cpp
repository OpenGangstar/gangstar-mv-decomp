// Molotov.cpp translation unit (retail sources/Game/Weapon/Molotov.cpp), merged
// from the per-function units. Reconstructed from Miami retail assembly; the
// destructor follows the Rocket destructor shape adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/combat/Rocket.cpp:126 and
// Rocket.h, and explode follows the matched Rocket::explode. MIT notice retained
// in src/game/world/WCH-LICENSE.txt. The LevelObject virtual declarations follow
// src/game/combat/WeaponDestructors.cpp; uncalled return types are provisional.
// Field names are provisional where no use names them.

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
};
template<class T> class CMatrix4;
class quaternion;
}
namespace video { class IVideoDriver; }
namespace collada { class CColladaFactory; }
namespace io { class IAttributes; class SAttributeReadWriteOptions; }
namespace scene {

class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*,io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*,io::SAttributeReadWriteOptions*);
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
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(core::CMatrix4<float>&);
    virtual core::CMatrix4<float> getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::CMatrix4<float>&);
    virtual void setVisible(bool);
    virtual int getID() const;
    virtual void setID(int);
    virtual const char* getUID() const;
    virtual unsigned getScopeID() const;
    virtual void addChild(ISceneNode*);
    virtual bool removeChild(ISceneNode*);
    virtual void removeAll();
    virtual void remove();
};

}
}

typedef glitch::core::vector3d<float> Vector3;

namespace Structs {
struct GameObjectBasic {
    unsigned char unknown0[0x40];
};
struct Molotov : GameObjectBasic {
    int value64;    // +64
    int value68;    // +68
    int value72;    // +72
    int value76;    // +76
    int value80;    // +80
    int value84;    // +84
    int value88;    // +88
};
}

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

    LevelObject();
    void Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory);

    unsigned char unknown4[0x18 - 0x4];
    class PhysicAttributes* physics;    // +24
    char* name;                         // +28
    unsigned char unknown32[0x2c - 0x20];
};

class b2Body {
public:
    unsigned short flags;               // +0x00
    unsigned char unknown02[0x40 - 0x02];
    float unknown64;                    // +0x40
    float unknown68;                    // +0x44
    float unknown72;                    // +0x48
    float unknown76;                    // +0x4c
    float unknown80;                    // +0x50
    float unknown84;                    // +0x54
    unsigned char unknown58[0x8c - 0x58];
    float unknown140;                   // +0x8c
    void* userData;                     // +0x90
};

class b2World {
public:
    void DestroyBody(b2Body* body);
};

class Box2DUserInfo {
public:
    ~Box2DUserInfo();
    static void Free(void* storage);
};

class PhysicAttributes {
public:
    PhysicAttributes(int type, b2Body* body, bool dynamic);
    ~PhysicAttributes();
    void SetPhysicInfo(const PhysicAttributes& source, int sourceIndex, int targetIndex);
    static b2World* s_world;

private:
    unsigned char unknown0[88];
};

class Character : public LevelObject {
public:
    void onMolotovLaunched();
};

class Weapon {
public:
    unsigned char unknown00[0x6c];
    int activeProjectile;               // +0x6c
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
    virtual unsigned int getRealTime() const;   // +16
};

struct Device {
    unsigned char unknown00[0x20];
    ITimer* timer;                              // +0x20
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown00000[0x179bc];
    Device* device;                             // +0x179bc
};

// getBody is header-inline (weak in retail). debug is the key function, so the
// Molotov vtable is emitted here and references getBody.
class Molotov : public LevelObject {
public:
    Molotov();
    virtual const void* getBody() const { return body; }
    virtual void debug(glitch::video::IVideoDriver* driver);
    virtual void Update(int elapsed);
    virtual ~Molotov();
    void startTimer();
    void explode(bool drawEffect);
    void setLauncher(Character* character);
    void Load(const Structs::Molotov& data);

private:
    b2Body* body;             // +44
    Weapon* weapon;           // +48
    Character* launcher;      // +52
    int damage;               // +56
    int damageRadius;         // +60
    int value64;              // +64
    int value68;              // +68
    int explosionSize;        // +72
    int value76;              // +76
    int launchTimer;          // +80
    int value84;              // +84
    int value88;              // +88
    unsigned int timerStart;  // +92
    int value96;              // +96
    bool exploded;            // +100
    bool launched;            // +101
    bool flag102;             // +102
    float value104;           // +104
    float value108;           // +108
    float value112;           // +112
    float value116;           // +116
    float value120;           // +120
    float value124;           // +124
    float value128;           // +128
    float value132;           // +132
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
    float value180;           // +180
    float value184;           // +184
    float value188;           // +188
    float value192;           // +192
};

void Molotov::debug(glitch::video::IVideoDriver*)
{
}

// The timer is the device timer reached through Application.
void Molotov::startTimer()
{
    timerStart = Application::GetInstance()->device->timer->getRealTime();
}

// Uses sound 247 and sets the damage flag, then clears the weapon's
// active-projectile field.
void Molotov::explode(bool drawEffect)
{
    b2Body* state = body;
    state->flags |= 8;
    state->unknown140 = 0.0f;
    state->unknown64 = 0.0f;
    state->unknown68 = 0.0f;
    state->unknown72 = 0.0f;
    state->unknown76 = 0.0f;
    state->unknown80 = 0.0f;
    state->unknown84 = 0.0f;
    exploded = true;
    SoundManager* sound = SoundManager::getInstance();
    Vector3 position = GetPosition();
    sound->fireAndForget(247, &position, false, 0);
    if (drawEffect) {
        Vector3 effectPosition = GetPosition();
        float size = static_cast<float>(explosionSize);
        Explosion::drawExplosion(0, effectPosition, Vector3(size, size, size));
    }
    Explosion::applyExplosionDamage(this, launcher, GetPosition(),
                                    static_cast<float>(damageRadius), damage, true);
    weapon->activeProjectile = 0;
}

void Molotov::setLauncher(Character* character)
{
    launcher = character;
    physics->SetPhysicInfo(*character->physics, 0, 0);
}

void Molotov::Load(const Structs::Molotov& data)
{
    LevelObject::Load(data, 0);
    delete[] name;
    name = 0;
    damage = data.value72;
    damageRadius = data.value76;
    value64 = data.value88;
    value68 = data.value80;
    explosionSize = data.value64;
    value76 = data.value84;
    value96 = data.value68;
    physics = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Weapon\\Molotov.cpp", 89, 1)
        PhysicAttributes(1, 0, true);
}

Molotov::~Molotov()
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
        launcher->onMolotovLaunched();
        launchTimer = 0;
        launched = false;
    }
    value84 = 0;
}

Molotov::Molotov()
{
    exploded = false;
    launched = false;
    flag102 = false;
    body = 0;
    weapon = 0;
    launcher = 0;
    launchTimer = 0;
    value84 = 0;
    value88 = 0;
    timerStart = 0;
    value96 = 0;
    value128 = 0;
    value132 = 0;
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
    value180 = 0;
    value104 = 0;
    value108 = 0;
    value112 = 0;
    value116 = 0;
    value120 = 0;
    value124 = 0;
    value184 = 0;
    value188 = 0;
    value192 = 300.0f;
    Explosion::loadExplosion(0);
}
