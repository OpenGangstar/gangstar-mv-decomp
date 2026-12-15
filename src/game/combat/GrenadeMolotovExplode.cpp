// Reconstructed from Miami retail assembly, following the matched
// Rocket::explode in RocketExplode.cpp. Grenade uses sound 231 and no
// damage flag; Molotov uses sound 247 and sets the damage flag. Both clear
// the owner's active-projectile field (+0x6c of the object at +0x30).

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
};
class quaternion;
}
namespace scene { class ISceneNode; }
}

typedef glitch::core::vector3d<float> Vector3;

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
};

class SoundManager {
public:
    static SoundManager* getInstance();
    int fireAndForget(int sound, const Vector3* position, bool loop, int flags);
};

class Explosion {
public:
    static void drawExplosion(int type, const Vector3& position, Vector3 scale);
    static void applyExplosionDamage(LevelObject* source, LevelObject* attacker,
                                     Vector3 position, float radius, int damage, bool flag);
};

struct ProjectileBodyState {
    unsigned short flags;       // +0x00
    unsigned char unknown02[0x40 - 0x02];
    float unknown64;            // +0x40
    float unknown68;            // +0x44
    float unknown72;            // +0x48
    float unknown76;            // +0x4c
    float unknown80;            // +0x50
    float unknown84;            // +0x54
    unsigned char unknown58[0x8c - 0x58];
    float unknown140;           // +0x8c
};

struct ProjectileOwnerState {
    unsigned char unknown00[0x6c];
    int activeProjectile;       // +0x6c
};

class Grenade : public LevelObject {
public:
    void explode(bool drawEffect);

private:
    unsigned char unknown04[0x2c - 0x04];
    ProjectileBodyState* body;  // +0x2c
    ProjectileOwnerState* owner; // +0x30
    LevelObject* launcher;      // +0x34
    int damage;                 // +0x38
    int damageRadius;           // +0x3c
    unsigned char unknown40[0x48 - 0x40];
    int explosionSize;          // +0x48
    unsigned char unknown4c[0x60 - 0x4c];
    bool exploded;              // +0x60
};

class Molotov : public LevelObject {
public:
    void explode(bool drawEffect);

private:
    unsigned char unknown04[0x2c - 0x04];
    ProjectileBodyState* body;  // +0x2c
    ProjectileOwnerState* owner; // +0x30
    LevelObject* launcher;      // +0x34
    int damage;                 // +0x38
    int damageRadius;           // +0x3c
    unsigned char unknown40[0x48 - 0x40];
    int explosionSize;          // +0x48
    unsigned char unknown4c[0x64 - 0x4c];
    bool exploded;              // +0x64
};

void Grenade::explode(bool drawEffect)
{
    ProjectileBodyState* state = body;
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
    sound->fireAndForget(231, &position, false, 0);
    if (drawEffect) {
        Vector3 effectPosition = GetPosition();
        float size = static_cast<float>(explosionSize);
        Explosion::drawExplosion(0, effectPosition, Vector3(size, size, size));
    }
    Explosion::applyExplosionDamage(this, launcher, GetPosition(),
                                    static_cast<float>(damageRadius), damage, false);
    owner->activeProjectile = 0;
}

void Molotov::explode(bool drawEffect)
{
    ProjectileBodyState* state = body;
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
    owner->activeProjectile = 0;
}
