// Reconstructed from Miami retail assembly.
// Object and actor commands that resolve a named object in the owning script
// before calling into the character, spawn, story or HUD systems.

class Vehicle;
class Prop;
class Character;

namespace Data {
struct AnimationSet {
    unsigned char unknown[4];
};
}

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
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
    virtual void slot35(); // +140
    virtual void slot36(); // +144
    virtual void slot37(); // +148
    virtual void slot38(); // +152
    virtual void slot39(); // +156
    virtual void slot40(); // +160
    virtual void Stop(); // +164
    virtual void slot42(); // +168
    virtual void slot43(); // +172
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
    virtual void slot61(); // +244
    virtual void setWeapon(int weapon); // +248
    virtual void slot63(); // +252
    virtual void slot64(); // +256
    virtual void slot65(); // +260
    virtual void slot66(); // +264
    virtual void slot67(); // +268
    virtual void slot68(); // +272
    virtual void slot69(); // +276
    virtual void takeCover(); // +280
    virtual void leaveCover(); // +284
    virtual void slot72(); // +288
    virtual void slot73(); // +292
    virtual void slot74(); // +296
    virtual void slot75(); // +300
    virtual void leaveCombat(); // +304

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

    unsigned char unknown8[44 - 8];
    Data::AnimationSet animationSet; // +44
    unsigned char unknown48[0x450 - 48];
    bool chasing;                    // +0x450, name provisional
    unsigned char unknown451[1516 - 0x451];
    int followPathIndex;             // +1516
    unsigned char unknown5f0[0x64c - 1520];
    LevelObject* target;             // +0x64c
};

// Player's LevelObject base sits after a four-byte primary base.
struct PlayerPrimaryBase {
    virtual void savePosition();
};

class Player : public PlayerPrimaryBase, public LevelObject {
public:
    static void switchPlayer(Player* player);
};

class GameObjectManager {
public:
    static bool isCharacter(const LevelObject* object);
};

class SpawnZone {
public:
    static void SetChasedVehicle(Vehicle* vehicle);
};

class StoryManager {
public:
    static StoryManager* getInstance();
    void addProtectTarget(LevelObject* object, int unknown);
    void removeProtectTarget(LevelObject* object);
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject* object, bool show, bool unknown);
};

class Vehicle : public LevelObject {
public:
    void stopChase();

    unsigned char unknown8[0x280 - 8];
    Character* driver;       // +0x280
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
    manager->switchAnimations(actor->animationSet, manager->getAnimationSet(animationSet));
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

}
