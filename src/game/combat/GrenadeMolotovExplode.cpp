// Reconstructed from Miami retail assembly, following the matched
// Rocket::explode in RocketExplode.cpp. Grenade uses sound 231 and no
// damage flag (Molotov::explode is in Molotov.cpp). It clears
// the owner's active-projectile field (+0x6c of the object at +0x30).
// Grenade::explode moved to the Grenade.cpp TU unit.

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

