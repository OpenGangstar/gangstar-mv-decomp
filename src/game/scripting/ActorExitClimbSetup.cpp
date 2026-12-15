// Reconstructed from Miami retail assembly. Character, its body objects and
// Script are minimal partial views; virtual calls use explicit method tables
// at the retail slot offsets.

namespace glitch {
namespace core {

template<class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X;
    T Y;
    T Z;
};

} // namespace core
} // namespace glitch

typedef glitch::core::vector3d<float> Vector3;

// Scene body with real virtual dispatch. Slots 0-39 are not observed here.
class SceneBody {
public:
#define SCENE_BODY_SLOT(n) virtual void unobservedSlot##n();
    SCENE_BODY_SLOT(0) SCENE_BODY_SLOT(1) SCENE_BODY_SLOT(2) SCENE_BODY_SLOT(3)
    SCENE_BODY_SLOT(4) SCENE_BODY_SLOT(5) SCENE_BODY_SLOT(6) SCENE_BODY_SLOT(7)
    SCENE_BODY_SLOT(8) SCENE_BODY_SLOT(9) SCENE_BODY_SLOT(10) SCENE_BODY_SLOT(11)
    SCENE_BODY_SLOT(12) SCENE_BODY_SLOT(13) SCENE_BODY_SLOT(14) SCENE_BODY_SLOT(15)
    SCENE_BODY_SLOT(16) SCENE_BODY_SLOT(17) SCENE_BODY_SLOT(18) SCENE_BODY_SLOT(19)
    SCENE_BODY_SLOT(20) SCENE_BODY_SLOT(21) SCENE_BODY_SLOT(22) SCENE_BODY_SLOT(23)
    SCENE_BODY_SLOT(24) SCENE_BODY_SLOT(25) SCENE_BODY_SLOT(26) SCENE_BODY_SLOT(27)
    SCENE_BODY_SLOT(28) SCENE_BODY_SLOT(29) SCENE_BODY_SLOT(30) SCENE_BODY_SLOT(31)
    SCENE_BODY_SLOT(32) SCENE_BODY_SLOT(33) SCENE_BODY_SLOT(34) SCENE_BODY_SLOT(35)
    SCENE_BODY_SLOT(36) SCENE_BODY_SLOT(37) SCENE_BODY_SLOT(38) SCENE_BODY_SLOT(39)
#undef SCENE_BODY_SLOT
    virtual const Vector3& getPosition();                 // +160
    virtual void setPosition(const Vector3& position);    // +164
};

class Character;

struct CharacterMethods {
    void (*unknown0[39])();
    const Vector3& (*getPosition)(Character*);              // +156
    void (*unknowna0[58])();
    void (*playAnimation)(Character*, int, float, int, bool, bool, bool); // +392
};

class LevelObject;

class Character {
public:
    void resetCollisions();
    const Vector3& getPosition() { return methods->getPosition(this); }
    void playAnimation(int animation, float speed, int start, bool loop, bool blend, bool reverse)
    {
        methods->playAnimation(this, animation, speed, start, loop, blend, reverse);
    }

    const CharacterMethods* methods;
    unsigned char unobserved004[0x10 - 0x4];
    SceneBody* body;                         // +0x10
    unsigned char unobserved014[0x2e8 - 0x14];
    SceneBody* shadow;                       // +0x2e8
    unsigned char unobserved2ec[0x3a8 - 0x2ec];
    bool unknown3a8;                         // +0x3a8
    bool unknown3a9;                         // +0x3a9
    unsigned char unobserved3aa[0x45a - 0x3aa];
    bool exitingClimb;                       // +0x45a
};

class Script {
public:
    LevelObject* findObject(const char* name) const;
};

namespace ScriptCommands {

class ActorExitClimb {
public:
    void setup();

private:
    const void* dispatch;
    Script* script;      // +4
    unsigned char unobserved08[0x14 - 0x8];
    const char* name;    // +0x14
};

void ActorExitClimb::setup()
{
    Character* character = reinterpret_cast<Character*>(script->findObject(name));
    character->resetCollisions();
    character->exitingClimb = true;
    Vector3 position = character->body->getPosition();
    position.Z = character->getPosition().Z;
    character->body->setPosition(position);
    character->shadow->setPosition(Vector3());
    character->playAnimation(83, 1.0f, 0, true, false, false);
    character->playAnimation(91, 1.0f, 0, true, false, false);
    character->unknown3a8 = true;
    character->unknown3a9 = true;
}

} // namespace ScriptCommands
