// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/combat/Rocket.cpp:105. See src/game/world/WCH-LICENSE.txt.
// Miami differences: the explosion sound is SoundManager::fireAndForget(249)
// at the rocket position, and the effect/damage sizes are integer fields
// converted to float. LevelObject slot order follows WeaponDestructors.cpp
// (GetPosition is slot 23, +92).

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

struct RocketBodyState {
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

class Rocket : public LevelObject {
public:
    void explode(bool drawEffect);

private:
    unsigned char unknown04[0x2c - 0x04];
    RocketBodyState* body;      // +0x2c
    unsigned char unknown30[0x34 - 0x30];
    LevelObject* launcher;      // +0x34
    int damage;                 // +0x38
    int damageRadius;           // +0x3c
    unsigned char unknown40[0x48 - 0x40];
    int explosionSize;          // +0x48
    unsigned char unknown4c[0x58 - 0x4c];
    bool exploded;              // +0x58
};

void Rocket::explode(bool drawEffect)
{
    RocketBodyState* state = body;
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
    sound->fireAndForget(249, &position, false, 0);
    if (drawEffect) {
        Vector3 effectPosition = GetPosition();
        float size = static_cast<float>(explosionSize);
        Explosion::drawExplosion(0, effectPosition, Vector3(size, size, size));
    }
    Explosion::applyExplosionDamage(this, launcher, GetPosition(),
                                    static_cast<float>(damageRadius), damage, false);
}
