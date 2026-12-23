// Reconstructed from Miami retail assembly.
// Object and actor commands that resolve a named object in the owning script
// before calling into the character, spawn, story or HUD systems.

class Vehicle;
class Prop;
class Character;
class Weapon;
class WeaponInfos;

namespace Data {
struct AnimationSet {
    unsigned char unknown[4];
};
}

class CharacterAnimator {
public:
    bool isMainAnimationEnded() const;
    bool isCurrentMainAnimation(int animation) const;

    unsigned char unknown[4];
};

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X, Y, Z;
};
}
}

typedef glitch::core::vector3d<float> Vector3;

// Virtual slots follow the retail Character vtable; unnamed slots are
// placeholders.
class LevelObject {
public:
    void showHighlight(int colour);

    virtual void slot0(); // +0
    virtual void slot1(); // +4
    virtual void slot2(); // +8
    virtual ~LevelObject();
    virtual void slot5(); // +20
    virtual void slot6(); // +24
    virtual void aiSetDestination(LevelObject* destination); // +28
    virtual void slot8(); // +32
    virtual void aiSetTarget(LevelObject* target); // +36
    virtual void slot10(); // +40
    virtual void slot11(); // +44
    virtual void slot12(); // +48
    virtual void slot13(); // +52
    virtual void setProperty(int property, int value); // +56
    virtual void slot15(); // +60
    virtual void slot16(); // +64
    virtual void slot17(); // +68
    virtual void slot18(); // +72
    virtual void slot19(); // +76
    virtual void slot20(); // +80
    virtual void slot21(); // +84
    virtual void slot22(); // +88
    virtual Vector3 GetPosition() const; // +92
    virtual void slot24(); // +96
    virtual void slot25(); // +100
    virtual void slot26(); // +104
    virtual void slot27(); // +108
    virtual void slot28(); // +112
    virtual void slot29(); // +116
    virtual void slot30(); // +120
    virtual void slot31(); // +124
    virtual void slot32(); // +128
    virtual void slot33(); // +132
    virtual void slot34(); // +136
    virtual float getSpeed() const; // +140
    virtual void slot36(); // +144
    virtual void slot37(); // +148
    virtual void slot38(); // +152
    virtual void slot39(); // +156
    virtual void slot40(); // +160
    virtual void Stop(); // +164
    virtual void enable(); // +168
    virtual void disable(); // +172
    virtual void slot44(); // +176
    virtual void slot45(); // +180
    virtual void slot46(); // +184
    virtual void slot47(); // +188
    virtual void slot48(); // +192
    virtual void slot49(); // +196
    virtual void slot50(); // +200
    virtual void playSFX(int sound); // +204
    virtual void slot52(); // +208
    virtual void slot53(); // +212
    virtual void slot54(); // +216
    virtual void slot55(); // +220
    virtual void slot56(); // +224
    virtual void slot57(); // +228
    virtual void slot58(); // +232
    virtual void slot59(); // +236
    virtual void slot60(); // +240
    virtual void die(bool silent, bool instant); // +244
    virtual void setWeapon(int weapon); // +248
    virtual void slot63(); // +252
    virtual void slot64(); // +256
    virtual void slot65(); // +260
    virtual void slot66(); // +264
    virtual Vehicle* getVehicle() const; // +268
    virtual void slot68(); // +272
    virtual void slot69(); // +276
    virtual void takeCover(); // +280
    virtual void leaveCover(); // +284
    virtual void slot72(); // +288
    virtual void slot73(); // +292
    virtual void slot74(); // +296
    virtual void slot75(); // +300
    virtual void leaveCombat(); // +304
    virtual void slot77(); // +308
    virtual void slot78(); // +312
    virtual Weapon* getWeapon() const; // +316
    virtual WeaponInfos* getWeaponInfos() const; // +320
    virtual void slot81(); // +324
    virtual void slot82(); // +328
    virtual void moveOutOfVehicle(bool immediate); // +332
    virtual void slot84(); // +336
    virtual void slot85(); // +340
    virtual void slot86(); // +344
    virtual void slot87(); // +348
    virtual void slot88(); // +352
    virtual void slot89(); // +356
    virtual void slot90(); // +360
    virtual void slot91(); // +364
    virtual void slot92(); // +368
    virtual void slot93(); // +372
    virtual void slot94(); // +376
    virtual void move(float angle, float speed); // +380
    virtual void slot96(); // +384
    virtual void slot97(); // +388
    virtual void setAnimation2(int animation, float speed, bool loop, int blend, int priority,
                               bool (*callback)(Character*, int)); // +392

    unsigned short flags;     // +4
    unsigned short unknown6;
};

class Character : public LevelObject {
public:
    void setDriveRecklessly(bool enable);
    void setCanFight(bool enable);
    void setCanFightPlayer(bool enable);
    void resetCollisions();
    void removeCollisions();

    bool isPlayer() const;
    void shout(int sound);
    void changeWeapon(int weapon);
    Character* detectIntruder();
    void attachProp(const Prop* prop);
    void detachProp();
    void drive(const Vector3& destination);
    void setDestination(const Vector3& destination, int radius);
    bool isInAVehicle() const;
    void aim(bool aiming);
    void turnToward(const Vector3& position, bool immediate);
    void slowToStop();
    void sail();
    bool isCurrentPlayer() const;
    void getUp();

    unsigned char unknown8[44 - 8];
    CharacterAnimator animator;      // +44
    unsigned char unknown48[0x450 - 48];
    bool chasing;                    // +0x450, name provisional
    unsigned char unknown451[4];
    bool hurdling;                   // +0x455, name provisional
    unsigned char unknown456[2];
    unsigned char climbLow;          // +0x458, name provisional
    bool climbHigh;                  // +0x459, name provisional
    unsigned char unknown45a[0x514 - 0x45a];
    Vector3 driveDestination;        // +0x514
    unsigned char unknown520[0x584 - 0x520];
    unsigned int stateFlags;         // +0x584
    unsigned char unknown588[0x5a8 - 0x588];
    bool knockedDown;                // +0x5a8, name provisional
    unsigned char unknown5a9[3];
    unsigned int knockDownTime;      // +0x5ac
    unsigned int stunTime;           // +0x5b0
    unsigned char unknown5b4[0x5e0 - 0x5b4];
    int sailPath;                    // +0x5e0, name provisional
    unsigned char unknown5e4[1516 - 0x5e4];
    int followPathIndex;             // +1516
    unsigned char unknown5f0[0x64c - 1520];
    LevelObject* target;             // +0x64c
    unsigned char unknown650[0x670 - 0x650];
    int exitMode;                    // +0x670, name provisional
    unsigned char unknown674[0x6b4 - 0x674];
    int weaponIndex;                 // +0x6b4
};

// Player's LevelObject base sits after a four-byte primary base.
struct PlayerPrimaryBase {
    virtual void savePosition();
};

class Player : public PlayerPrimaryBase, public Character {
public:
    static void switchPlayer(Player* player);
    void equipBestWeapon();
    void equipBestMeleeWeapon();
};

class GameObjectManager {
public:
    static bool isCharacter(const LevelObject* object);
};

class SpawnZone {
public:
    static void SetChasedVehicle(Vehicle* vehicle);
    static Vehicle* GetChasedVehicle();
};

class StoryManager {
public:
    static StoryManager* getInstance();

    unsigned int flags;
    void addProtectTarget(LevelObject* object, int unknown);
    void removeProtectTarget(LevelObject* object);
    void removeEscapeTarget(const LevelObject* object);
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject* object, bool show, bool unknown);
};

class Vehicle : public LevelObject {
public:
    void stopChase();
    void brake(float amount);

    unsigned char unknown8[0x180 - 8];
    unsigned int vehicleFlags; // +0x180
    unsigned char unknown184[0x280 - 0x184];
    Character* driver;       // +0x280
    unsigned char unknown284[0x29c - 0x284];
    float targetSpeed;       // +0x29c
};

class Explosion {
public:
    static void drawExplosion(int type, const Vector3& position, Vector3 scale);
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const Vector3* position, bool loop, int flags);
    void playEx(int sound, const Vector3* position, bool loop, float volume, int flags, bool music,
                float pitch, void (*callback)());

    unsigned char unknown0[0x27c];
    bool scriptPlayback;     // +0x27c, name provisional
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();

    int unknown0;
    int level;               // +4
};

class GSBlockingTutorial;

class StateMachine {
public:
    static StateMachine* getInstance();
    template<class T> T* pushState();
};

template<> GSBlockingTutorial* StateMachine::pushState<GSBlockingTutorial>();

class MenuManager {
public:
    static MenuManager* getInstance();
    void setTutorialIds(int first, int second);
};

class WeaponManager {
public:
    static bool isMeleeWeapon(int weapon);
};

extern "C" long lrand48();

class Weapon {
public:
    void reload(WeaponInfos* infos);
};

class ITimer {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual unsigned int getRealTime(); // +16
};

struct Device {
    unsigned char unknown0[32];
    ITimer* timer;           // +32
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    Device* device;          // +0x179bc
};

class Item {
public:
    static void place(int item, Vector3 position);
};

class Prop;

class AnimationManager {
public:
    static AnimationManager* getInstance();
    const Data::AnimationSet& getAnimationSet(int set) const;
    void switchAnimations(Data::AnimationSet& target, const Data::AnimationSet& source) const;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void setLockedVehicle(Vehicle* vehicle);
    bool isInCinematic() const;
    const Prop* getProp(int prop) const;
};

class Script {
public:
    LevelObject* findObject(const char* name) const;

    unsigned char unknown0[20];
    LevelObject* currentObject; // +20
};

namespace ScriptCommands {

class Command {
protected:
    void* vtable;
    Script* script;          // +4
    unsigned char unknown8[8];
};

class ActorDriveRecklessly : public Command {
public:
    void setup();

private:
    bool enable;             // +16
    unsigned char unknown17[7];
    const char* actorName;   // +24
};

void ActorDriveRecklessly::setup()
{
    static_cast<Character*>(script->findObject(actorName))->setDriveRecklessly(enable);
}

class ActorCanFight : public Command {
public:
    void setup();

private:
    bool canFight;           // +16
    bool canFightPlayer;     // +17
    unsigned char unknown18[6];
    const char* actorName;   // +24
};

void ActorCanFight::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    actor->setCanFight(canFight);
    actor->setCanFightPlayer(canFightPlayer);
}

class ObjectToProtect : public Command {
public:
    void setup();
    void revert();

private:
    int unknown16;           // +16
    int unknown20;
    const char* objectName;  // +24
};

void ObjectToProtect::revert()
{
    LevelObject* object = script->findObject(objectName);
    StoryManager::getInstance()->removeProtectTarget(object);
}

void ObjectToProtect::setup()
{
    LevelObject* object = script->findObject(objectName);
    StoryManager::getInstance()->addProtectTarget(object, unknown16);
}

class ObjectEnableCollisions : public Command {
public:
    void setup();

private:
    int unknown16;
    const char* objectName;  // +20
};

void ObjectEnableCollisions::setup()
{
    LevelObject* object = script->findObject(objectName);
    if (GameObjectManager::isCharacter(object)) {
        static_cast<Character*>(object)->resetCollisions();
    }
}

class ObjectDisableCollisions : public Command {
public:
    void setup();

private:
    int unknown16;
    const char* objectName;  // +20
};

void ObjectDisableCollisions::setup()
{
    LevelObject* object = script->findObject(objectName);
    if (GameObjectManager::isCharacter(object)) {
        static_cast<Character*>(object)->removeCollisions();
    }
}

class SystemPreventSpawnInFrontOfVehicle : public Command {
public:
    void setup();

private:
    bool prevent;            // +16
    unsigned char unknown17[7];
    const char* vehicleName; // +24
};

void SystemPreventSpawnInFrontOfVehicle::setup()
{
    Vehicle* vehicle = reinterpret_cast<Vehicle*>(script->findObject(vehicleName));
    if (prevent) {
        SpawnZone::SetChasedVehicle(vehicle);
    } else {
        SpawnZone::SetChasedVehicle(0);
    }
}

class PlayerWaitForTargetInSniperSight : public Command {
public:
    void setup();
    void revert();

private:
    unsigned char unknown16[4];
    const char* targetName;  // +20
    LevelObject* target;     // +24
};

void PlayerWaitForTargetInSniperSight::setup()
{
    target = script->findObject(targetName);
    target->showHighlight(0);
    CHudManager::displayOnMinimap(target, true, true);
}

void PlayerWaitForTargetInSniperSight::revert()
{
    target->showHighlight(-1);
    CHudManager::displayOnMinimap(target, false, true);
}

class ActorFollowPath : public Command {
public:
    void revert();

private:
    int unknown16;
    const char* actorName;   // +20
};

void ActorFollowPath::revert()
{
    static_cast<Character*>(script->findObject(actorName))->followPathIndex = -1;
}

class PlayerSwitch : public Command {
public:
    void setup();

private:
    int unknown16;
    const char* playerName;  // +20
};

void PlayerSwitch::setup()
{
    Player::switchPlayer(static_cast<Player*>(script->findObject(playerName)));
}


// Commands that act on one named object (name at +20).
#define NAMED_OBJECT_COMMAND(Name, Methods) \
    class Name : public Command {           \
    public:                                 \
        Methods                             \
                                            \
    private:                                \
        int unknown16;                      \
        const char* objectName; /* +20 */   \
    };

NAMED_OBJECT_COMMAND(ActorWaitGetOut, bool update(int elapsed);)
NAMED_OBJECT_COMMAND(ObjectStop, void setup();)
NAMED_OBJECT_COMMAND(ActorTakeCover, void setup();)
NAMED_OBJECT_COMMAND(ActorLeaveCover, void setup();)
NAMED_OBJECT_COMMAND(ActorLowerWeapon, void setup();)
NAMED_OBJECT_COMMAND(ActorSetTargetDestination, void setup();)
NAMED_OBJECT_COMMAND(ObjectRelease, void setup();)
NAMED_OBJECT_COMMAND(StoryWaitStolen, void revert();)
NAMED_OBJECT_COMMAND(VehicleStopChase, void setup();)
NAMED_OBJECT_COMMAND(ActorAcquireTarget, void revert();)
NAMED_OBJECT_COMMAND(ActorCombat, void setup();)
NAMED_OBJECT_COMMAND(ActorUnequipWeapon, void setup();)
NAMED_OBJECT_COMMAND(ActorGuard, void setup();)

#undef NAMED_OBJECT_COMMAND

// Commands with an integer parameter at +16 and the object name at +24.
#define VALUE_OBJECT_COMMAND(Name, Type, Value) \
    class Name : public Command {               \
    public:                                     \
        void setup();                           \
                                                \
    private:                                    \
        Type Value;           /* +16 */         \
        unsigned char unknown17[8 - sizeof(Type)]; \
        const char* objectName; /* +24 */       \
    };

VALUE_OBJECT_COMMAND(ObjectPlaySFX, int, sound)
VALUE_OBJECT_COMMAND(ActorSetMood, int, animationSet)
VALUE_OBJECT_COMMAND(ItemPlace, int, item)
VALUE_OBJECT_COMMAND(VehicleSetLock, bool, lock)
VALUE_OBJECT_COMMAND(ObjectPlayVFX, int, sound)
VALUE_OBJECT_COMMAND(PropAttach, int, prop)

#undef VALUE_OBJECT_COMMAND

bool ActorWaitGetOut::update(int)
{
    return (reinterpret_cast<const unsigned int*>(script->currentObject)[0x584 / 4] >> 16) & 1;
}

void ObjectStop::setup()
{
    script->findObject(objectName)->Stop();
}

void ObjectPlaySFX::setup()
{
    script->findObject(objectName)->playSFX(sound);
}

void ActorTakeCover::setup()
{
    script->findObject(objectName)->takeCover();
}

void ActorLeaveCover::setup()
{
    script->findObject(objectName)->leaveCover();
}

void ActorLowerWeapon::setup()
{
    script->findObject(objectName)->leaveCombat();
}

void ActorSetTargetDestination::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    actor->aiSetDestination(actor->target);
}

void ObjectRelease::setup()
{
    script->currentObject = script->findObject(objectName);
    script->currentObject->flags |= 0x800;
}

void StoryWaitStolen::revert()
{
    LevelObject* object = script->findObject(objectName);
    object->showHighlight(-1);
    CHudManager::displayOnMinimap(object, false, true);
}

void VehicleStopChase::setup()
{
    Vehicle* vehicle = static_cast<Vehicle*>(script->findObject(objectName));
    if (Character* driver = vehicle->driver)
        driver->chasing = false;
    vehicle->stopChase();
}

void ActorAcquireTarget::revert()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    actor->aiSetTarget(0);
    actor->target = 0;
}

void ActorCombat::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    if (!actor->target)
        actor->setProperty(3, 0);
}

void ActorSetMood::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    AnimationManager* manager = AnimationManager::getInstance();
    manager->switchAnimations(reinterpret_cast<Data::AnimationSet&>(actor->animator), manager->getAnimationSet(animationSet));
}

void ItemPlace::setup()
{
    LevelObject* object = script->findObject(objectName);
    Item::place(item, object->GetPosition());
}

void VehicleSetLock::setup()
{
    if (lock) {
        Vehicle* vehicle = static_cast<Vehicle*>(script->findObject(objectName));
        ScriptManager::getInstance()->setLockedVehicle(vehicle);
    } else {
        ScriptManager::getInstance()->setLockedVehicle(0);
    }
}

void ObjectPlayVFX::setup()
{
    LevelObject* object = script->findObject(objectName);
    if (GameObjectManager::isCharacter(object))
        static_cast<Character*>(object)->shout(sound);
    else
        object->playSFX(sound);
}

void ActorUnequipWeapon::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    if (actor->isPlayer())
        actor->setWeapon(1);
    else
        actor->changeWeapon(1);
}

void ActorGuard::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    if (ScriptManager::getInstance()->isInCinematic())
        return;
    if (Character* intruder = actor->detectIntruder())
        actor->target = intruder;
}

void PropAttach::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    const Prop* attached = ScriptManager::getInstance()->getProp(prop);
    if (prop >= 0)
        actor->attachProp(attached);
    else
        actor->detachProp();
}


#define NAMED_OBJECT_COMMAND(Name, Methods) \
    class Name : public Command {           \
    public:                                 \
        Methods                             \
                                            \
    private:                                \
        int unknown16;                      \
        const char* objectName; /* +20 */   \
    };

NAMED_OBJECT_COMMAND(ActorDrive, void setup();)
NAMED_OBJECT_COMMAND(ActorSearchForWanted, void setup();)
NAMED_OBJECT_COMMAND(ActorStunned, void setup();)
NAMED_OBJECT_COMMAND(ActorEquipWeapon, void setup();)
NAMED_OBJECT_COMMAND(ActorStartHurdle, void setup();)
NAMED_OBJECT_COMMAND(ActorStop, void setup();)
NAMED_OBJECT_COMMAND(ActorShutdown, void setup();)
NAMED_OBJECT_COMMAND(ActorReloadWeapon, void setup();)

#undef NAMED_OBJECT_COMMAND

class ObjectToEscape : public Command {
public:
    void revert();

private:
    bool highlighted;        // +16
    unsigned char unknown17[11];
    const char* objectName;  // +28
};

class VehicleSetSpeed : public Command {
public:
    void setup();

private:
    int speed;               // +16, km/h
    int unknown20;
    const char* vehicleName; // +24
};

void ObjectToEscape::revert()
{
    LevelObject* object = script->findObject(objectName);
    if (highlighted) {
        object->showHighlight(-1);
        CHudManager::displayOnMinimap(object, false, true);
    }
    StoryManager::getInstance()->removeEscapeTarget(object);
}

void ActorDrive::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    Vector3 destination(actor->driveDestination);
    actor->drive(destination);
}

void ActorSearchForWanted::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    if (LevelObject* target = actor->target) {
        Vector3 position = target->GetPosition();
        actor->setDestination(position, 100);
    }
}

void ActorStunned::setup()
{
    unsigned int stunTime = static_cast<Character*>(script->currentObject)->stunTime;
    if (Application::GetInstance()->device->timer->getRealTime() >= stunTime + 2000)
        static_cast<Character*>(script->currentObject)->stunTime = 0;
}

void ActorEquipWeapon::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    if (actor->isPlayer())
        static_cast<Player*>(actor)->equipBestWeapon();
    else
        actor->changeWeapon(actor->weaponIndex);
}

void ActorStartHurdle::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    actor->removeCollisions();
    actor->setAnimation2(82, 1.0f, false, 6, 125, 0);
}

void ActorStop::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    if (!actor->isInAVehicle())
        actor->setAnimation2(83, 1.0f, false, 6, 125, 0);
}

void ActorShutdown::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    if ((actor->stateFlags & 0x400) && actor->getVehicle())
        actor->getVehicle()->brake(1.0f);
}

void ActorReloadWeapon::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    if (actor->getWeapon())
        actor->getWeapon()->reload(actor->getWeaponInfos());
}

void VehicleSetSpeed::setup()
{
    Vehicle* vehicle = static_cast<Vehicle*>(script->findObject(vehicleName));
    const float metresPerSecond = static_cast<float>(speed) * 1000.0f / 3600.0f;
    vehicle->vehicleFlags |= 0x20000000;
    vehicle->targetSpeed = metresPerSecond;
}


#define NAMED_OBJECT_COMMAND(Name, Methods) \
    class Name : public Command {           \
    public:                                 \
        Methods                             \
                                            \
    private:                                \
        int unknown16;                      \
        const char* objectName; /* +20 */   \
    };

NAMED_OBJECT_COMMAND(CineExplosion, void setup();)
NAMED_OBJECT_COMMAND(ActorReposition, void setup();)
NAMED_OBJECT_COMMAND(ActorApproachIntersection, void setup();)
NAMED_OBJECT_COMMAND(ActorUpdateHurdle, void setup();)
NAMED_OBJECT_COMMAND(ActorEquipMeleeWeapon, void setup();)
NAMED_OBJECT_COMMAND(ActorSail, void setup();)
NAMED_OBJECT_COMMAND(ActorStartClimb, void setup();)
NAMED_OBJECT_COMMAND(ActorDown, void setup();)

#undef NAMED_OBJECT_COMMAND

#define FLAG_OBJECT_COMMAND(Name, Method, Flag) \
    class Name : public Command {               \
    public:                                     \
        void Method();                          \
                                                \
    private:                                    \
        bool Flag;            /* +16 */         \
        unsigned char unknown17[7];             \
        const char* objectName; /* +24 */       \
    };

FLAG_OBJECT_COMMAND(ActorGetOut, skip, immediate)
FLAG_OBJECT_COMMAND(ActorFaceTarget, setup, aimOnly)
FLAG_OBJECT_COMMAND(ActorRun, setup, fast)
FLAG_OBJECT_COMMAND(ActorWalk, setup, slow)

#undef FLAG_OBJECT_COMMAND

void ActorGetOut::skip()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    if (actor->getVehicle()) {
        if (immediate)
            actor->exitMode = 1;
        else
            actor->exitMode = 2;
        actor->moveOutOfVehicle(true);
    }
}

void CineExplosion::setup()
{
    LevelObject* object = script->findObject(objectName);
    Vector3 position = object->GetPosition();
    Vector3 scale(1.0f, 1.0f, 1.0f);
    Explosion::drawExplosion(1, position, scale);
    SoundManager::getInstance()->fireAndForget(286, 0, false, 0);
}

void ActorFaceTarget::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    LevelObject* target = actor->target;
    if (target) {
        actor->aim(false);
        if (!aimOnly) {
            Vector3 position = target->GetPosition();
            actor->turnToward(position, false);
        }
    }
}

void ActorReposition::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    float angle;
    switch (lrand48() % 2) {
    case 0:
        angle = -1.5707964f;
        break;
    case 1:
        angle = 1.5707964f;
        break;
    }
    actor->move(angle, 1.0f);
}

void ActorApproachIntersection::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    if (actor->getVehicle()->getSpeed() > 0.0f)
        actor->slowToStop();
    else if (!SpawnZone::GetChasedVehicle())
        actor->setProperty(85, 0);
}

void ActorUpdateHurdle::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    if (actor->animator.isMainAnimationEnded()) {
        actor->resetCollisions();
        actor->hurdling = false;
        actor->setAnimation2(83, 1.0f, false, 6, 125, 0);
    }
}

void ActorEquipMeleeWeapon::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    if (actor->isPlayer())
        static_cast<Player*>(actor)->equipBestMeleeWeapon();
    else if (WeaponManager::isMeleeWeapon(actor->weaponIndex))
        actor->changeWeapon(actor->weaponIndex);
    else
        actor->changeWeapon(1);
}

void ActorSail::setup()
{
    Character* actor = static_cast<Character*>(script->currentObject);
    if ((actor->stateFlags & 4) || actor->sailPath) {
        Vector3 destination(actor->driveDestination);
        actor->drive(destination);
    } else {
        actor->sail();
    }
}

void ActorStartClimb::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    actor->removeCollisions();
    actor->setAnimation2(actor->climbHigh ? 36 : 34 + (actor->climbLow != 0), 1.0f, false, 6, 125, 0);
}

void ActorRun::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    if (fast)
        actor->setAnimation2(123, 1.0f, false, 6, 125, 0);
    else
        actor->setAnimation2(3, 1.0f, false, 6, 125, 0);
}

void ActorWalk::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    if (slow)
        actor->setAnimation2(164, 1.0f, false, 6, 125, 0);
    else
        actor->setAnimation2(5, 1.0f, false, 6, 125, 0);
}

void ActorDown::setup()
{
    Character* actor = static_cast<Character*>(script->currentObject);
    if (actor->knockedDown)
        return;
    unsigned int downTime = actor->knockDownTime;
    unsigned int now = Application::GetInstance()->device->timer->getRealTime();
    if ((actor->isCurrentPlayer() && now >= downTime + 500) || now >= downTime + 2000)
        actor->getUp();
}


class StoryWait : public Command {
public:
    bool update(int elapsed);

private:
    int duration;            // +16
    int remaining;           // +20
};

bool StoryWait::update(int elapsed)
{
    if (remaining == -1)
        remaining = duration;
    else
        remaining -= elapsed;
    if (remaining < 0) {
        remaining = -1;
        return true;
    }
    return false;
}

class TutorialPop : public Command {
public:
    void setup();

private:
    int second;              // +16
    int first;               // +20
};

void TutorialPop::setup()
{
    if (StoryManager::getInstance()->flags & 1) {
        MenuManager::getInstance()->setTutorialIds(first, second);
        StateMachine::getInstance()->pushState<GSBlockingTutorial>();
    }
}

class SystemRandom : public Command {
public:
    void setup();

private:
    int maximum;             // +16
    int minimum;             // +20
    int property;            // +24
};

void SystemRandom::setup()
{
    int value = lrand48();
    LevelObject* object = script->currentObject;
    object->setProperty(property, value % (maximum - minimum) + minimum);
}

class ObjectDisable : public Command {
public:
    void setup();
    void revert();

private:
    int unknown16;
    const char* objectName;  // +20
};

void ObjectDisable::revert()
{
    script->findObject(objectName)->enable();
}

void ObjectDisable::setup()
{
    script->currentObject = script->findObject(objectName);
    script->currentObject->disable();
}

class SystemPlaySfx : public Command {
public:
    bool update(int elapsed);

private:
    int sound;               // +16
};

bool SystemPlaySfx::update(int)
{
    SoundManager* manager = SoundManager::getInstance();
    const int id = sound;
    manager->scriptPlayback = true;
    manager->playEx(id, 0, false, 1.0f, 0, true, 1.0f, 0);
    manager->scriptPlayback = false;
    return true;
}

class SystemPlayMusic : public Command {
public:
    bool update(int elapsed);

private:
    int loop;                // +16
    int music;               // +20
};

bool SystemPlayMusic::update(int)
{
    SoundManager* manager = SoundManager::getInstance();
    const bool looping = loop == 1;
    const int id = music;
    manager->scriptPlayback = true;
    manager->playEx(id, 0, looping, 1.0f, 0, true, 1.0f, 0);
    manager->scriptPlayback = false;
    return true;
}

class StoryWaitWantedLevel : public Command {
public:
    bool update(int elapsed);

private:
    bool atLeast;             // +16
    unsigned char unknown17[3];
    int level;               // +20
};

bool StoryWaitWantedLevel::update(int)
{
    if (atLeast) {
        const int current = WantedLevelManager::getInstance()->level;
        return current >= level;
    }
    const int current = WantedLevelManager::getInstance()->level;
    return level >= current;
}

class SystemRepeatRandom : public Command {
public:
    bool update(int elapsed);

private:
    int interval;            // +16
    int maximum;             // +20
    int minimum;             // +24
    int timer;               // +28
};

bool SystemRepeatRandom::update(int elapsed)
{
    timer -= elapsed * 10;
    if (timer <= 0) {
        int value = lrand48();
        LevelObject* object = script->currentObject;
        object->setProperty(12, value % (maximum - minimum) + minimum);
        timer = interval;
    }
    return true;
}

}
