// Reconstructed from Miami retail assembly. Character, Script and the command
// objects are minimal partial views; virtual calls use explicit method tables
// at the retail slot offsets.

namespace glitch {
namespace core {

template<class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}

    T X;
    T Y;
    T Z;
};

} // namespace core
} // namespace glitch

typedef glitch::core::vector3d<float> Vector3;

class LevelObject;

struct LevelObjectMethods {
    void (*unknown0[27])();
    void (*setPosition)(LevelObject*, Vector3&);  // +108
    void (*unknown70[33])();
    void (*die)(LevelObject*, bool, bool);         // +244
    void (*unknownf8[5])();
    LevelObject* (*getVehicle)(LevelObject*);      // +268
};

class LevelObject {
public:
    void setPosition(Vector3& position) { methods->setPosition(this, position); }
    LevelObject* getVehicle() { return methods->getVehicle(this); }
    void die(bool first, bool second) { methods->die(this, first, second); }

    const LevelObjectMethods* methods;
};

class CharacterAnimator {
public:
    bool isCurrentMainAnimation(int animation) const;
};

class Character : public LevelObject {
public:
    enum {
        FLAG_IN_VEHICLE = 0x400,
        FLAG_DYING = 0x2000,
        FLAG_DEAD = 0x4000
    };

    bool nextWaypoint(Vector3& waypoint);
    bool isDying() const { return (flags & FLAG_DYING) != 0; }
    bool isDead() const { return (flags & FLAG_DEAD) != 0; }

    unsigned char unobserved004[0x2c - 0x4];
    CharacterAnimator animator;                // +0x2c
    unsigned char unobserved02d[0x584 - 0x2d];
    unsigned int flags;                        // +0x584
    unsigned char unobserved588[0x5e4 - 0x588];
    bool pathLocked;                           // +0x5e4
};

class Script {
public:
    LevelObject* findObject(const char* name) const;

    unsigned char unobserved00[0x14];
    LevelObject* object; // +0x14
};

namespace ScriptCommands {

class ActorFollowPath {
public:
    void skip();

private:
    const void* dispatch;
    Script* script; // +4
};

void ActorFollowPath::skip()
{
    Character* character = static_cast<Character*>(script->object);
    if (character->pathLocked)
        return;
    Vector3 waypoint;
    if (!character->nextWaypoint(waypoint))
        return;
    if ((character->flags & Character::FLAG_IN_VEHICLE) && character->getVehicle())
        character->getVehicle()->setPosition(waypoint);
    else
        character->setPosition(waypoint);
}

class ActorDie {
public:
    void setup();

private:
    const void* dispatch;
    Script* script;      // +4
    unsigned char unobserved08[0x10 - 0x8];
    bool first;          // +0x10
    bool second;         // +0x11
    unsigned char unobserved12[0x18 - 0x12];
    const char* name;    // +0x18
};

void ActorDie::setup()
{
    Character* character = static_cast<Character*>(script->findObject(name));
    script->object = character;
    if (character->isDying() &&
        !character->animator.isCurrentMainAnimation(74) &&
        !character->animator.isCurrentMainAnimation(89) &&
        !character->animator.isCurrentMainAnimation(72)) {
        character->flags &= ~Character::FLAG_DYING;
        character->flags |= Character::FLAG_DEAD;
    }
    if (character->isDead() || character->isDying())
        return;
    character->die(first, second);
}

} // namespace ScriptCommands
