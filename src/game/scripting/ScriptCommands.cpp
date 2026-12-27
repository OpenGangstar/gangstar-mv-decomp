// Reconstructed from Miami retail assembly.
// Script commands: the classes that run mission and cinematic scripts, and the
// data record that each one reads from the script stream.
//
// The function definitions follow the original line numbers that the create()
// functions pass to CustomAlloc. The command classes are declared in the order
// of their retail vtables.

class AIController;
class Behavior;
class Character;
class Checkpoint;
class GSBlockingTutorial;
class IMissionCondition;
class IStreamBase;
class Path;
class Prop;
class Script;
class Vehicle;
class WeaponInfos;

extern "C" int strcmp(const char*, const char*);
extern "C" unsigned int strlen(const char*);
extern "C" double sqrt(double);
extern "C" int sprintf(char* buffer, const char* format, ...);
extern "C" void* memmove(void*, const void*, unsigned int);
extern "C" long lrand48();

void* CustomAlloc(unsigned int size, const char* file, int line, int type);
void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int category);

inline void* operator new(unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

// The retail linker merged some of this file's string literals with other files'
// copies, so the literal pool is not contiguous in retail. Each of these strings
// has its own section and can be placed at its own retail address.
#define PLACED_STRING(name, mangled, text) \
    static const char name[] __attribute__((section(".rodata." mangled))) = text

PLACED_STRING(scriptCommandsFile, "_ZL18scriptCommandsFile",
              "..\\..\\..\\project_vs2008/..\\sources\\Game\\Scripts\\ScriptCommands.cpp");
PLACED_STRING(scriptReaderFile, "_ZL16scriptReaderFile",
              "..\\..\\..\\project_vs2008/..\\data\\build_data\\pydata/strct/ScriptCommands_pystruct_read.h");
PLACED_STRING(secondsFormat, "_ZL13secondsFormat", "%d");
PLACED_STRING(subjectRole, "_ZL11subjectRole", "Subject");
PLACED_STRING(sourceRole, "_ZL10sourceRole", "Source");
PLACED_STRING(destinationRole, "_ZL15destinationRole", "Destination");
PLACED_STRING(coverRole, "_ZL9coverRole", "Cover");
PLACED_STRING(guardZoneRole, "_ZL13guardZoneRole", "GuardZone");
PLACED_STRING(attackTargetRole, "_ZL16attackTargetRole", "AttackTarget");
PLACED_STRING(vehicleRole, "_ZL11vehicleRole", "Vehicle");
PLACED_STRING(tutorialMenu, "_ZL12tutorialMenu", "Tutorial");

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }

    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getLength() const { return static_cast<T>(sqrt(static_cast<double>(X * X + Y * Y + Z * Z))); }

    T X, Y, Z;
};

template <class T> inline const T& min_(const T& a, const T& b)
{
    return a < b ? a : b;
}

template <class T> inline const T& max_(const T& a, const T& b)
{
    return a < b ? b : a;
}

template <class T> inline const T clamp(const T& value, const T& low, const T& high)
{
    return min_(max_(value, low), high);
}

class quaternion {
public:
    float X, Y, Z, W;
};
}

namespace collada {
class CColladaFactory;
}

namespace scene {
// Slots 0-39 are not observed here.
class ISceneNode {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual const core::vector3d<float>& getPosition() const;           // +160
    virtual void setPosition(const core::vector3d<float>& position);    // +164
};
}

namespace video {
class IVideoDriver;
}
}

typedef glitch::core::vector3d<float> Vector3;

// Constants from shared headers. Every file that includes them gets a copy.
namespace glitch {
namespace ps {
static const Vector3 vHalf(0.5f, 0.5f, 0.5f);
}
}

namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}

namespace glf {
class Thread {
public:
    static void Sleep(unsigned int milliseconds);
};
}

namespace Structs {
struct GameObjectBasic;
struct Player;
struct Vehicle;
}

namespace Data {
class AnimationSet {
};
}

class CharacterAnimator : public Data::AnimationSet {
public:
    bool isCurrentMainAnimation(int animation) const;
    bool isMainAnimationEnded() const;
    bool isSubAnimationEnded() const;
    bool isCurrentAnimation(int animation, bool sub) const;
    bool isAnimationEnded(bool sub) const;
};

class AnimationManager {
public:
    static AnimationManager* getInstance();
    static bool isSubAnimation(int animation);
    int getAnimation(const Data::AnimationSet& set, int animation) const;
    const Data::AnimationSet& getAnimationSet(int set) const;
    void switchAnimations(Data::AnimationSet& target, const Data::AnimationSet& source) const;
};

class PhysicAttributes {
public:
    static int MATERIAL_TYPE_ROAD;
    static int MATERIAL_TYPE_SIDEWALK;
    static int MATERIAL_TYPE_PARK;
    static int MATERIAL_TYPE_BUILDING_BASE;
    static int MATERIAL_TYPE_INTERSECTION;

    static Vector3 GetRandomDestination(unsigned short material, unsigned short& found,
                                        const Vector3& position, float minDistance,
                                        float maxDistance);
    void Init(unsigned short material, unsigned short triangle, const Vector3& position);
    void ResetPlaneGrounds();
};

struct ObjectTemplate {
    unsigned char unknown000[284];
    unsigned int flags;                     // +284
};

// The virtual functions of LevelObject, Character, Player and Vehicle are the
// slots of the retail vtables, in order.
class LevelObject {
public:
    enum Type {
        TYPE_CHARACTER = 8,
        TYPE_PLAYER = 11,
        TYPE_SHOP = 21,
        TYPE_CHECKPOINT = 22                // name provisional
    };

    static signed char s_type[];

    virtual void grabSceneNode(int index, void*** nodes);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int index, glitch::scene::ISceneNode* node, int count, void** nodes);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject* source);
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject* destination);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject* target);
    virtual LevelObject* aiGetTarget() const;
    virtual void aiSetVehicle(LevelObject* vehicle);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual Vector3 getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vector3 GetRight() const;
    virtual Vector3 GetFront() const;
    virtual void SetPosition(const Vector3& position);
    virtual void SetRotation(const Vector3& rotation);
    virtual void SetRotation(const glitch::core::quaternion& rotation);
    virtual void moveTo(LevelObject* object);
    virtual void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void* getSkinMesh();
    virtual const Vector3& getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void enable();
    virtual void disable();
    virtual void init();
    virtual void clean();
    virtual void applyDamage(int amount, int type, LevelObject* source);
    virtual void setAnimation(int animation, int speed, bool loop, int blend, bool force);
    virtual void setAnimation(int animation, float speed, bool loop, int blend, int priority);
    virtual void setNextAnimation(int animation, int speed, bool loop, int blend, bool force);
    virtual void debug(glitch::video::IVideoDriver* driver);
    virtual void playSFX(int sound);

    int GetMetatype();
    bool isEnabled() const;
    void showHighlight(int mode);

    bool isHiddenFromHud() const { return objectTemplate && (objectTemplate->flags & 1); }

    unsigned short flags;                   // +4
    unsigned char unknown006[16 - 6];
    glitch::scene::ISceneNode* sceneNode;   // +16
    ObjectTemplate* objectTemplate;         // +20, name provisional
    PhysicAttributes* physics;              // +24
    const char* name;                       // +28
    unsigned char unknown020[36 - 32];
    unsigned char typeIndex;                // +36
};

class Weapon {
public:
    int getAmmoType() const;
    int getClipSize() const;
    int getWeaponType() const;
    int getClip() const;
    void reload(WeaponInfos* infos);
};

class WeaponManager {
public:
    static WeaponManager* s_weaponManager;
    static bool isMeleeWeapon(int weapon);
    int getAmmo(int type, WeaponInfos& infos);
    Weapon* getWeaponInList(int weapon, WeaponInfos& infos);
    void setAmmo(int type, int ammo, WeaponInfos& infos);
    void unlockWeapon(int weapon, WeaponInfos& infos, bool select);
    void lockWeapon(int slot, WeaponInfos& infos);
    void lockAllWeapons(WeaponInfos& infos);
};

class Character : public LevelObject {
public:
    virtual void Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory);
    virtual void aiSetIntention(int intention);
    virtual void finishedStopDriving();
    virtual bool hasMeleeToken() const;
    virtual void accelerate(float amount);
    virtual void brake(float amount);
    virtual void turn(bool right, float amount);
    virtual void motionPitch(float amount);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool silent, bool instant);
    virtual void setWeapon(int weapon);
    virtual void updatePhysic(int elapsed);
    virtual void updateSceneNode(int elapsed);
    virtual void render();
    virtual void setVehicle(Vehicle* vehicle);
    virtual Vehicle* getVehicle() const;
    virtual bool isCovered() const;
    virtual void pollForCover();
    virtual void takeCover();
    virtual void leaveCover();
    virtual void setLockTarget(Character* target);
    virtual Character* getLockTarget() const;
    virtual void setCameraOffset(const Vector3& offset);
    virtual const Vector3& getCameraOffset() const;
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual Weapon* getWeapon() const;
    virtual WeaponInfos* getWeaponInfos() const;
    virtual void teleportTo(const LevelObject* object);
    virtual void orientTowards(Vector3& position);
    virtual void moveOutOfVehicle(bool instant);
    virtual void startDriving();
    virtual void drive();
    virtual void stopDrive();
    virtual void show(bool visible);
    virtual void hide();
    virtual void damageArmor(int amount);
    virtual void onEvent(const class IEvent* event, const class EventManager* manager);
    virtual AIController* getAIController() const;
    virtual bool hasGun() const;
    virtual bool isInSnipingHUD();
    virtual void AOEDamage(LevelObject* source, Vector3 position, Vector3 direction, float radius,
                           float force, int damage);
    virtual void move(float angle, float speed);
    virtual void setNextAnimation(int animation, int speed, bool loop, int blend);
    virtual void setAnimation(int animation, float speed, bool loop, int blend, int priority,
                              bool (*callback)(Character*, int));
    virtual bool setAnimation2(int animation, float speed, bool loop, int blend, int priority,
                               bool (*callback)(Character*, int));

    void aim(bool aiming);
    void checkDestination();
    bool currentWaypoint(Vector3& waypoint);
    bool getNextWaypoint(Vector3& waypoint);
    bool hasReachedDestination() const;
    bool isProgressingTowardDestination();
    bool isStopped() const;
    bool moveTo(Vector3 position);
    void setMoveAnimation(float speed, bool loop);
    bool nextWaypoint(Vector3& waypoint);
    void parkVehicle(const Vector3& position, bool instant);
    void reparentToWorld();
    void setTurnDirection(Vector3 direction);
    void startTurn(float speed);
    void setNextAnimation2(int animation, float speed, bool loop, int blend, int priority);
    void allowCatchup();
    void attachProp(const Prop* prop);
    int getNameStrID() const;
    void bumpManeuver();
    void changeWeapon(int weapon);
    bool canFightPlayer() const;
    void clearFollowPath();
    void closeVehicleDoorFromInside(bool left);
    void ejectFromVehicle(bool left);
    void enterVehicle(bool left, bool animate, bool instant);
    void getOutOfVehicle(bool left, bool animate);
    void initAsPassenger();
    void openVehicleDoor(bool left);
    void throwOutDriver(bool left);
    void thrownOutOfVehicle(bool left);
    void copStop();
    void correctCrash();
    void cutoffManeuver();
    void detachProp();
    Character* detectIntruder();
    void drawWeapon();
    void drive(const Vector3& destination);
    Character* getAttackableTarget();
    Vector3 getCoverDestination() const;
    int getPreviousWeapon() const;
    void getUp();
    void initDriving(Vehicle* vehicle);
    void initInVehicle(Vehicle* vehicle);
    bool isCurrentPlayer() const;
    bool hasState(unsigned int state) const { return (stateFlags & state) == state; }
    bool isInVehicle() const { return hasState(0x400) && getVehicle(); }
    bool isEnteringVehicle() const { return hasState(0x2000000) && getVehicle(); }
    bool isInAVehicle() const { return isInVehicle() || isEnteringVehicle(); }
    bool isDying() const { return stateFlags >> 13 & 1; }
    bool isMarkedDead() const { return stateFlags >> 14 & 1; }
    bool isPlayer() const;
    bool isSeatedInVehicle() const;
    void knockOut();
    void lowerWeapon(bool instant);
    void meleeAttack();
    void meleeFlinch();
    void meleeHit();
    void meleeKick();
    void moveToVehicle(Vehicle* vehicle);
    void pitManeuver();
    void reloadWeapon();
    void removeCollisions();
    void resetCollisions();
    void resetTurning(bool immediate);
    void sail();
    void setCanFight(bool enable);
    void setCanFightPlayer(bool enable);
    void setDestination(const Vector3& destination, int radius);
    void setDriveRecklessly(bool enable);
    void setFollowPath(const Path* path, bool loop, int start);
    void setGuardZone(Vector3 position, glitch::core::quaternion rotation);
    void setPreviousWeapon(int weapon);
    void setRandomDestination();
    void setTaggedVehicle(Vehicle* vehicle);
    void shout(int sound);
    void slowToStop();
    void startBurst();
    void steerTowardDeepWater();
    void stopDriving();
    void stopForObject();
    void stopShooting();
    void turnToward(const Vector3& position, bool immediate);
    void updateSubAnimation();
    void useWeapon(bool fire);

    unsigned char unknown025[44 - 37];
    CharacterAnimator animator;             // +44
    unsigned char unknown02d[76 - 45];
    int checkpoint;                         // +76, name provisional
    unsigned char unknown050[0x2e8 - 80];
    glitch::scene::ISceneNode* shadow;      // +0x2e8, name provisional
    unsigned char unknown2ec[0x3a8 - 0x2ec];
    bool unknown3a8;
    bool unknown3a9;
    unsigned char unknown3aa[0x450 - 0x3aa];
    bool avoidTraffic;                      // +0x450, name provisional
    bool chasing;                           // +0x451, name provisional
    unsigned char unknown452[2];
    bool driveFast;                         // +0x454, name provisional
    bool hurdling;                          // +0x455, name provisional
    unsigned char unknown456[2];
    unsigned char climbLow;                 // +0x458, name provisional
    bool climbHigh;                         // +0x459, name provisional
    bool exitingClimb;                      // +0x45a, name provisional
    bool climbing;                          // +0x45b, name provisional
    unsigned char unknown45c[4];
    int vehicleEntryState;                  // +0x460, name provisional
    unsigned char unknown464[0x4c0 - 0x464];
    bool guarding;                          // +0x4c0, name provisional
    unsigned char unknown4c1[0x4f0 - 0x4c1];
    LevelObject* followTarget;              // +0x4f0, name provisional
    unsigned char unknown4f4[0x514 - 0x4f4];
    Vector3 driveDestination;               // +0x514
    Vector3 destination;                    // +0x520
    unsigned char unknown52c[0x584 - 0x52c];
    unsigned int stateFlags;                // +0x584
    unsigned char unknown588[0x598 - 0x588];
    int faction;                            // +0x598
    unsigned char unknown59c[0x5a8 - 0x59c];
    bool knockedDown;                       // +0x5a8, name provisional
    unsigned char unknown5a9[3];
    unsigned int knockDownTime;             // +0x5ac
    unsigned int stunTime;                  // +0x5b0
    unsigned char unknown5b4[0x5e0 - 0x5b4];
    int sailPath;                           // +0x5e0, name provisional
    bool followPathPaused;                  // +0x5e4, name provisional
    unsigned char unknown5e5[0x5ec - 0x5e5];
    int followPathIndex;                    // +0x5ec
    unsigned char unknown5f0[0x63c - 0x5f0];
    float guardRadius;                      // +0x63c, name provisional
    unsigned char unknown640[0x64c - 0x640];
    LevelObject* target;                    // +0x64c
    unsigned char unknown650[0x664 - 0x650];
    bool turning;                           // +0x664, name provisional
    unsigned char unknown665;
    bool running;                           // +0x666, name provisional
    unsigned char unknown667[0x670 - 0x667];
    int vehicleExitMode;                    // +0x670, name provisional
    unsigned char unknown674[0x6b4 - 0x674];
    int weaponIndex;                        // +0x6b4
    unsigned char unknown6b8[0x6d8 - 0x6b8];
    int attackMode;                         // +0x6d8, name provisional
    unsigned char unknown6dc[0x6fc - 0x6dc];
    bool hasPhotoFlag(unsigned int flag) const { return (photoFlags & flag) == flag; }

    unsigned int photoFlags;                // +0x6fc
    int unknown700;
    Vehicle* vehicle;                       // +0x704
};

class NPC : public Character {
public:
    void tagForKill(bool tagged);
};

// Player's primary base; its name is not established.
class PlayerPrimaryBase {
public:
    virtual int getMarkerType();
};

class Player : public PlayerPrimaryBase, public Character {
public:
    enum eContext {
        CONTEXT_ANY = -1,
        CONTEXT_FORCE_32BIT = 0x7fffffff
    };

    static Player* s_player;
    static Player* s_defaultPlayer;
    static void switchPlayer(Player* player);

    virtual ~Player();
    virtual void Load(const Structs::Player& data, glitch::collada::CColladaFactory* factory);
    virtual void enable();
    virtual bool isInSnipingHUD();
    virtual void leaveCombat();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void setVehicle(Vehicle* vehicle);
    virtual void move(float angle, float speed);
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual void show(bool visible);
    virtual void hide();
    virtual void applyDamage(int amount, int type, LevelObject* source);
    virtual void startDriving();
    virtual Vehicle* getVehicle() const;
    virtual Weapon* getWeapon() const;
    virtual void disable();
    virtual void teleportTo(const LevelObject* object);
    virtual void finishedStopDriving();
    virtual void drive();
    virtual void stopDrive();
    virtual void moveOutOfVehicle(bool instant);
    virtual void moveTo(LevelObject* object);
    virtual void die(bool silent, bool instant);
    virtual void damageArmor(int amount);
    virtual void debug(glitch::video::IVideoDriver* driver);
    virtual void setWeapon(int weapon);
    virtual void pollForCover();
    virtual void toggleInCover();
    virtual void takeCover();
    virtual void leaveCover();
    virtual bool isCovered() const;
    virtual bool inCoverRange() const;
    virtual WeaponInfos* getWeaponInfos() const;

    void _SetTarget(LevelObject* target, bool force);
    void delockTarget();
    void equipBestMeleeWeapon();
    void equipBestWeapon();
    LevelObject* getTargetInSniperScope();
    void restorePosition();
    void stopDriving(bool instant);
    void storePosition();

    unsigned char unknown70c[4];
    int unknown710;
    unsigned char unknown714[0x724 - 0x714];
    int previousWeapon;                     // +0x724, name provisional
    unsigned char unknown728[0x749 - 0x728];
    bool targetLocked;                      // +0x749
    unsigned char unknown74a[0x750 - 0x74a];
    bool arresting;                         // +0x750
};

struct VehicleWheel {
    unsigned char unknown00[60];
    float bounce;                           // +60, name provisional
};

class Vehicle : public LevelObject {
public:
    // Slots 52-59 and 61-76 are not observed here.
    virtual void slot52();
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void startDriving();
    virtual void slot61();
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual void slot67();
    virtual void slot68();
    virtual void slot69();
    virtual void slot70();
    virtual void slot71();
    virtual void slot72();
    virtual void slot73();
    virtual void slot74();
    virtual void slot75();
    virtual void slot76();
    virtual bool canShowHighlight() const;  // +308, name provisional
    virtual void slot78();
    virtual void slot79();
    virtual void slot80();
    virtual void slot81();
    virtual void slot82();
    virtual void slot83();
    virtual void slot84();
    virtual void slot85();
    virtual void slot86();
    virtual void slot87();
    virtual void slot88();
    virtual void slot89();
    virtual void slot90();
    virtual void slot91();
    virtual void slot92();
    virtual void slot93();
    virtual void slot94();
    virtual void slot95();
    virtual void slot96();
    virtual void slot97();
    virtual void slot98();
    virtual void slot99();
    virtual float getMaxSpeed() const;      // +400

    void brake(float amount);
    void setTargetSpeed(float speed)
    {
        vehicleFlags |= 0x20000000;
        targetSpeed = speed;
    }
    void addPassenger(Character* passenger);
    void closeAllDoors();
    void closeDoor(bool left);
    int getOpenedDoors() const;
    bool isLeftDoor(int door) const;
    void openDoor(bool left);
    void removePassenger(Character* passenger);
    void explode(bool damage, bool sound);
    bool hasAWheelDown() const;
    VehicleWheel* getWheel(int index);
    int getWheelCount() const { return wheelCount; }
    void mobilize();
    void repair(bool full);
    void setSpeed();
    void stopChase();
    void tagForKill(bool tagged);

    unsigned char unknown028[132 - 40];
    int wheelCount;                         // +132
    unsigned char unknown088[0x180 - 136];
    unsigned int vehicleFlags;              // +0x180
    unsigned char unknown184[0x225 - 0x184];
    unsigned char crashFlags;               // +0x225, name provisional
    unsigned char unknown226[0x264 - 0x226];
    float slide;                            // +0x264, name provisional
    unsigned char unknown268[0x280 - 0x268];
    Character* getDriver() const { return driver; }

    Character* driver;                      // +0x280
    unsigned char unknown284[0x29c - 0x284];
    float targetSpeed;                      // +0x29c
    unsigned char unknown2a0[0x385 - 0x2a0];
    bool sunk;                              // +0x385, name provisional
};

class AIController {
public:
    const Behavior* getBehavior() const;
    void setBehavior(const Behavior* behavior);
};

class BehaviorManager {
public:
    static const Behavior* NOPATH;
    static BehaviorManager* getInstance();
    const Behavior* getBehavior(int id) const;
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    static bool isCharacter(const LevelObject* object);
    static bool isCop(const Character* character);
    static bool isHelicopter(LevelObject* object);
    static bool isVehicle(const LevelObject* object);
    Character* spawnNPCInVehicle(Vehicle* vehicle, int type);
};

class SpawnZone {
public:
    static void EnableSpawns(bool enable);
    static void SetChasedVehicle(Vehicle* vehicle);
    static Vehicle* GetChasedVehicle();
};

class Item {
public:
    static void place(int item, Vector3 position);
    static void removeAllPlacedItems();
};

class Explosion {
public:
    static void drawExplosion(int type, const Vector3& position, Vector3 scale);
};

class FactionsManager {
public:
    static FactionsManager* getInstance();
    static bool s_factionStatus[];

    void setFactionStatus(int faction, bool status) { s_factionStatus[faction] = status; }
    int getReputationLevel(int faction, int other);
    void setReputationLevel(int faction, int other, int level);
    void lowerReputation(int faction, int other);
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void forceWantedLevel(int level);
    void lock(int level);
    void resetWantedLevel();
    void restoreWantedLevel();
    void storeWantedLevel();
    void unlock();

    int getLevel() const { return level; }

    int unknown00;
    int level;                              // +4
};

class AchievementManager {
public:
    static AchievementManager* s_achievementManager;
    void recordEndChapter(int chapter);
};

class DayTime {
public:
    static DayTime s_dayTime;
    void setTime(int hour, int minute);
};

class IMissionCondition {
};

class MissionConditionBeQuick : public IMissionCondition {
public:
    explicit MissionConditionBeQuick(int time);

    unsigned char unknown00[8];
};

class MissionConditionDriveWell : public IMissionCondition {
public:
    explicit MissionConditionDriveWell(Vehicle* vehicle);

    unsigned char unknown00[36];
};

class MissionConditionSneakFrom : public IMissionCondition {
public:
    MissionConditionSneakFrom(Character* character, bool flag);

    unsigned char unknown00[16];
};

class MissionConditionStayBetween : public IMissionCondition {
public:
    MissionConditionStayBetween(LevelObject* object, float minimum, float maximum);

    unsigned char unknown00[28];
};

class MissionConditionStayWithin : public IMissionCondition {
public:
    MissionConditionStayWithin(LevelObject* object, int minimum, int maximum);

    unsigned char unknown00[24];
};

class Mission {
public:
    int getLastObjectiveText() const;
    int getState() const;
    void registerCondition(IMissionCondition* condition);
    void removeCondition(IMissionCondition* condition);
};

class Race {
public:
    void addOpponent(Character* character, const Path* path, float speed);
    bool evaluate();
    bool isPlayerWinner() const;
    void ready();
    void reset();
    void go();
    void setPlayerPath(const Path* path);
};

struct EscapeEntry {
    LevelObject* object;
    int distance;
};

struct EscapeList {
    EscapeEntry* begin() const { return first; }
    EscapeEntry* end() const { return last; }

    EscapeEntry* first;
    EscapeEntry* last;
};

class StoryManager {
public:
    static StoryManager* getInstance();
    static int s_raceTimer;
    static int s_raceTimeSeconds;

    void addEscapeTarget(LevelObject* object, int distance);
    void addHitTarget(LevelObject* object);
    void addProtectTarget(LevelObject* object, int distance);
    void clearEscapeList();
    void clearFailConditions();
    const EscapeList& getEscapeList() const;
    int getNumHitTargets() const;
    void missionFail();
    void missionObjective(int text, bool completed);
    void missionResumeFadeOut();
    void missionSkipFadeOut();
    void missionStart(int mission, int checkpoint, bool skipping);
    void missionStop();
    void removeEscapeTarget(const LevelObject* object);
    void removeHitTarget(LevelObject* object);
    void removeProtectTarget(LevelObject* object);
    void updateHitList(bool killed);

    unsigned int flags;                     // +0
    Mission* mission;                       // +4
    Race* race;                             // +8
};

struct Radio {
    unsigned char unknown00[96];
    bool playing;                           // +96, name provisional
};

class Gauge {
public:
    void setPercentage(float percentage);
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    static void displayOnMinimap(LevelObject* object, bool show, bool blink);
    void activateScreen();
    void deactivateScreen();
    void blink(int element);
    void hide();
    void show();
    void showSpyGauge(bool show);
    void toggleSnipingScope(bool enable);
    void useDriveBadBGInSpyGauge();

    unsigned char unknown00[116];
    Radio* radio;                           // +116, name provisional
    unsigned char unknown78[176 - 120];
    Gauge* spyGauge;                        // +176, name provisional
};

class MenuState {
public:
    int GetDepth() const;
};

class MenuManager {
public:
    // Names provisional.
    enum eText {
        TEXT_DIALOG = 2,
        TEXT_RACE_TIMER = 13,
        TEXT_PHOTO = 17,
        TEXT_DIALOG_NAME = 20,
        TEXT_DIALOG_NAME_HIGH = 21,
        TEXT_FORCE_32BIT = 0x7fffffff
    };

    static MenuManager* getInstance();
    void closeTutorial();
    void forceCloseTutorial();
    int getDepth() const;
    MenuState* getState(const char* name) const;
    void hideDialogArrow();
    void popAll(bool instant);
    bool setText(eText text, int value, int* arguments);
    bool setText(eText text, const char* value, int* arguments);
    void showDialogArrow();
    void setTutorialIds(int first, int second);
    void showTutorial();

    unsigned char unknown000[484];
    int dialogLimit;                        // +484, name provisional
    unsigned char unknown488[508 - 488];
    int activeMenu;                         // +508, name provisional
};

class StateMachine {
public:
    static bool s_isInMainMenu;
    static StateMachine* getInstance();
    template <class T> T* pushState();
};

template <> GSBlockingTutorial* StateMachine::pushState<GSBlockingTutorial>();

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const Vector3* position, bool loop, int flags);
    bool isSoundPlaying(int sound, int channel);
    int playEx(int sound, const Vector3* position, bool loop, float volume, int flags, bool music,
               float pitch, void (*callback)());
    void stop(int sound, int channel, float fadeTime);
    void stopRadio();

    unsigned char unknown000[0x27c];
    bool scriptPlayback;                    // +0x27c, name provisional
};

class CControlManager {
public:
    void exitSniping(bool instant, bool restore);
    bool isInTransition();
    void lock();
    void unlock();
};

class StringManager {
public:
    const char* getString(int id) const;
};

class ITimer {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual unsigned int getRealTime();     // +16, name provisional
};

struct Device {
    unsigned char unknown00[32];
    ITimer* timer;                          // +32
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown00000[0x179bc];
    Device* device;                         // +0x179bc
    unsigned char unknown179c0[0x179e0 - 0x179c0];
    StringManager* strings;                 // +0x179e0
    CControlManager* controlManager;        // +0x179e4
};

class CameraTargetBase {
public:
    virtual ~CameraTargetBase();

    unsigned char unknown04[40];
};

class CameraTarget : public CameraTargetBase, public LevelObject {
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void enterMode(int mode, LevelObject* target, float blend, int flags);

    unsigned char unknown00[32];
    CameraTarget* target;                   // +32, name provisional
};

class IntVector;
static void insertOverflow(IntVector* vector, int* position, const int& value, unsigned int count, bool atEnd);

class IntVector {
public:
    unsigned int size() const { return finish - start; }
    int& operator[](unsigned int index) { return start[index]; }

    void push_back(const int& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            insertOverflow(this, finish, value, 1, true);
        }
    }

    int* start;
    int* finish;
    int* endOfStorage;
};

template <class T> inline const T& maxOf(const T& a, const T& b)
{
    return a < b ? b : a;
}

inline void* copyTrivial(const void* first, const void* last, void* result)
{
    unsigned int bytes = static_cast<const char*>(last) - static_cast<const char*>(first);
    if (__builtin_expect(bytes != 0, 0))
        return static_cast<char*>(memmove(result, first, bytes)) + bytes;
    return result;
}

// STLport vector<int, GameAllocator<int> >::_M_insert_overflow for trivially copyable elements.
// Every caller appends one element at the end, so GCC specialises it into a local clone.
static void insertOverflow(IntVector* vector, int* position, const int& value, unsigned int count, bool atEnd)
{
    const unsigned int oldSize = vector->finish - vector->start;
    const unsigned int length = oldSize + maxOf(oldSize, count);
    int* newStart = static_cast<int*>(CustomAlloc(length * sizeof(int)));
    int* newFinish = static_cast<int*>(copyTrivial(vector->start, position, newStart));
    for (unsigned int n = count; n > 0; --n, ++newFinish)
        *newFinish = value;
    if (!atEnd)
        newFinish = static_cast<int*>(copyTrivial(position, vector->finish, newFinish));
    CustomFree(vector->start, 0);
    vector->start = newStart;
    vector->finish = newFinish;
    vector->endOfStorage = newStart + length;
}

class SaveGame {
public:
    static IntVector s_missionInterLockID;
    static IntVector s_missionInterLockValue;

    SaveGame();
    ~SaveGame();
    void MiniSaveErase();
    bool MiniSaveExists() const;
    void MiniSaveLoad();
    void MiniSaveSave(Script* script, Mission* mission);

    unsigned char unknown00[8];
};

class GS3DStuff {
public:
    static bool IsAllStreamingDone();
    static void streamingInit();
};

namespace ScriptCommands {
class Dialog;
}

class Script {
public:
    enum eType {
        TYPE_MISSION = 0
    };

    LevelObject* findObject(const char* name) const;
    Vehicle* findVehicle(const char* name) const { return static_cast<Vehicle*>(findObject(name)); }
    void lock();
    void playScript(int id);
    void run();

    unsigned char unknown00[20];
    LevelObject* target;                    // +20
    unsigned char unknown18[36 - 24];
    bool cinematicActive;                   // +36, name provisional
};

namespace ECinematics_hud {
enum EAnim { ANIM_DOWN = 0, ANIM_UP = 1, ANIM_DOWN_HIGH = 6, ANIM_UP_HIGH = 7 };
}

// Name provisional; only the fields that the scripts read are declared.
class Checkpoint : public LevelObject {
public:
    unsigned char unknown025[76 - 37];
    int radius;                             // +76, name provisional
    int minimumWantedLevel;                 // +80, name provisional
    int maximumWantedLevel;                 // +84, name provisional
    bool stopsPlayer;                       // +88, name provisional
};

class Shop : public Checkpoint {
public:
    bool triggered() const;
    void unlock();
};

class ScriptManager {
public:
    enum State {
        STATE_NONE = 0,
        STATE_STARTING = 1,
        STATE_PLAYING = 2,
        STATE_STOPPING = 3
    };

    static ScriptManager* getInstance();
    static bool debugOn;
    static int s_fadeTime;
    static int s_fadeIntensity;
    static bool s_useSnipingTransition;

    void WaitForStreaming(bool wait);
    int getVehicleReturnStringID(Vehicle* vehicle) const;
    void message(int text);
    void returnToVehicle(Vehicle& vehicle);
    void returnedToVehicle(Vehicle& vehicle);
    void addRandomAnimation(Character* character, int animation, int weight);
    int areBlockingCommandsSkipped() const;
    bool canSkipDialog() const;
    void freezeRunningScripts(const Script* except, Player::eContext context, int type);
    ScriptCommands::Dialog* getCurrentDialog() const;
    int getDialogSound(int text) const;
    const Prop* getProp(int prop) const;
    Script* getScript(int id, Script::eType type) const;
    void hideLoading();
    bool isInCinematic() const;
    void lockWantedLevel(int minimum, int maximum, bool lock);
    void removeRandomAnimation(Character* character);
    void setAnimBarsDown(ECinematics_hud::EAnim anim);
    void setAnimBarsUp(ECinematics_hud::EAnim anim);
    void setCanSkipDialog(bool canSkip);
    void setCurrentDialog(class IScriptCommand* dialog);
    void setLockedVehicle(Vehicle* vehicle);
    void setSaveOnScriptEnd(const Script* script);
    void setState(State state);
    void showLoading();
    void unlockFrozenScripts();

    void setVar(int index, int value) { variables[index] = value; }

    int unknown000;
    int objectiveText;                      // +4, name provisional
    int unknown008;
    int state;                              // +12
    int unknown010;
    Script* missionScript;                  // +20, name provisional
    bool screenPressed;                     // +24
    unsigned char unknown019[68 - 25];
    int missionStarted;                     // +68, name provisional
    unsigned char unknown048[956 - 72];
    int variables[1];                       // +956
};

extern bool g_forceStreamingSleep;
extern int currentScriptSound;
extern bool currentScriptSoundCompleted;
extern int g_collisionIterations;

class IStreamBase {
public:
    virtual ~IStreamBase();
    virtual unsigned long long size() const = 0;
    virtual bool canRead() const = 0;
    virtual bool canWrite() const = 0;
    virtual unsigned long long read(unsigned char* destination, unsigned long long size) = 0;
    virtual unsigned long long write(const unsigned char* source, unsigned long long size) = 0;
};

class StreamReader {
public:
    template <class T> static void readAs(IStreamBase* stream, T* value);
    static void readStringEx(IStreamBase* stream, char* buffer, unsigned long long length);
};

template <class T> void StreamReader::readAs(IStreamBase* stream, T* value)
{
    stream->read(reinterpret_cast<unsigned char*>(value), sizeof(T));
}

// Field readers used by every record. The endianness probe and byte reversal
// are inlined at each field. These are macros because GCC's unit-growth limit
// would otherwise outline inline helpers part way through this file.
#define FROM_LITTLE_ENDIAN(value)                                              \
    do {                                                                       \
        int probe = 1;                                                         \
        if (*reinterpret_cast<unsigned char*>(&probe) == 0) {                  \
            unsigned char* head = reinterpret_cast<unsigned char*>(&(value));  \
            unsigned char* tail = head + sizeof(value) - 1;                    \
            while (head < tail) {                                              \
                *head ^= *tail;                                                \
                *tail ^= *head;                                                \
                *head ^= *tail;                                                \
                ++head;                                                        \
                --tail;                                                        \
            }                                                                  \
        }                                                                      \
    } while (0)

#define READ_FIELD(stream, value)               \
    do {                                        \
        StreamReader::readAs(stream, &(value)); \
        FROM_LITTLE_ENDIAN(value);              \
    } while (0)

#define READ_STRING(stream, length, text, line)                             \
    do {                                                                    \
        READ_FIELD(stream, length);                                         \
        if (text)                                                           \
            delete[] text;                                                  \
        text = (char*)CustomAlloc(length + 1, scriptReaderFile, line, 2); \
        StreamReader::readStringEx(stream, text, length);                   \
        text[length] = 0;                                                   \
    } while (0)

// The same readers with the probe and reversal in an inline function. The branch
// estimates differ from the macros', which shows in the register allocation.
template <class T> inline void readField(IStreamBase* stream, T& value)
{
    StreamReader::readAs(stream, &value);
    FROM_LITTLE_ENDIAN(value);
}

#define READ_TEXT(stream, length, text, line)                             \
    do {                                                                  \
        readField(stream, length);                                        \
        if (text)                                                         \
            delete[] text;                                                \
        text = (char*)CustomAlloc(length + 1, scriptReaderFile, line, 2); \
        StreamReader::readStringEx(stream, text, length);                 \
        text[length] = 0;                                                 \
    } while (0)

#define FREE_STRING(length, text) \
    do {                          \
        if (text) {               \
            delete[] text;        \
            text = 0;             \
            length = 0;           \
        }                         \
    } while (0)

namespace Data {

// Command records, filled by the generated reader (ScriptCommands_pystruct_read.h).
class ScriptCommandPure {
public:
    virtual void finalize() {}
    virtual void read(IStreamBase* stream) { READ_FIELD(stream, type); }

    int type;                               // +4
};

class ActorAttack : public ScriptCommandPure {
public:
    ActorAttack() : actorName(0), targetName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
        FREE_STRING(targetNameLength, targetName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, mode);
        READ_STRING(stream, actorNameLength, actorName, 100);
        READ_STRING(stream, targetNameLength, targetName, 110);
    }

    virtual ~ActorAttack()
    {
        delete[] actorName;
        delete[] targetName;
    }

    int mode;
    unsigned int actorNameLength;
    char* actorName;
    unsigned int targetNameLength;
    char* targetName;
};

class ActorDie : public ScriptCommandPure {
public:
    ActorDie() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, silent);
        READ_FIELD(stream, instant);
        READ_STRING(stream, actorNameLength, actorName, 245);
    }

    virtual ~ActorDie()
    {
        delete[] actorName;
    }

    bool silent;
    bool instant;
    unsigned int actorNameLength;
    char* actorName;
};

class ActorFollow : public ScriptCommandPure {
public:
    ActorFollow() : actorName(0), targetName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
        FREE_STRING(targetNameLength, targetName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 430);
        READ_STRING(stream, targetNameLength, targetName, 440);
    }

    virtual ~ActorFollow()
    {
        delete[] actorName;
        delete[] targetName;
    }

    unsigned int actorNameLength;
    char* actorName;
    unsigned int targetNameLength;
    char* targetName;
};

class ActorFollowPath : public ScriptCommandPure {
public:
    ActorFollowPath() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 457);
    }

    virtual ~ActorFollowPath()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorFollowTarget : public ScriptCommandPure {
public:
    ActorFollowTarget() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 474);
    }

    virtual ~ActorFollowTarget()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorGoTo : public ScriptCommandPure {
public:
    ActorGoTo() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 547);
    }

    virtual ~ActorGoTo()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorStartHurdle : public ScriptCommandPure {
public:
    ActorStartHurdle() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 1123);
    }

    virtual ~ActorStartHurdle()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorUpdateHurdle : public ScriptCommandPure {
public:
    ActorUpdateHurdle() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 1284);
    }

    virtual ~ActorUpdateHurdle()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorStartClimb : public ScriptCommandPure {
public:
    ActorStartClimb() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 1106);
    }

    virtual ~ActorStartClimb()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorExitClimb : public ScriptCommandPure {
public:
    ActorExitClimb() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 392);
    }

    virtual ~ActorExitClimb()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorDrive : public ScriptCommandPure {
public:
    ActorDrive() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 279);
    }

    virtual ~ActorDrive()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorGetIn : public ScriptCommandPure {
public:
    ActorGetIn() : actorName(0), vehicleName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
        FREE_STRING(vehicleNameLength, vehicleName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, driveFast);
        READ_FIELD(stream, instant);
        READ_STRING(stream, actorNameLength, actorName, 499);
        READ_STRING(stream, vehicleNameLength, vehicleName, 509);
    }

    virtual ~ActorGetIn()
    {
        delete[] actorName;
        delete[] vehicleName;
    }

    bool driveFast;
    bool instant;
    unsigned int actorNameLength;
    char* actorName;
    unsigned int vehicleNameLength;
    char* vehicleName;
};

class ActorGetOut : public ScriptCommandPure {
public:
    ActorGetOut() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, instant);
        READ_STRING(stream, actorNameLength, actorName, 530);
    }

    virtual ~ActorGetOut()
    {
        delete[] actorName;
    }

    bool instant;
    unsigned int actorNameLength;
    char* actorName;
};

class ActorDriveBad : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
    }
};

class ActorDriveRecklessly : public ScriptCommandPure {
public:
    ActorDriveRecklessly() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, enable);
        READ_STRING(stream, actorNameLength, actorName, 307);
    }

    virtual ~ActorDriveRecklessly()
    {
        delete[] actorName;
    }

    bool enable;
    unsigned int actorNameLength;
    char* actorName;
};

class ActorDriveTo : public ScriptCommandPure {
public:
    ActorDriveTo() : targetName(0), actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(targetNameLength, targetName);
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, targetNameLength, targetName, 324);
        READ_STRING(stream, actorNameLength, actorName, 334);
    }

    virtual ~ActorDriveTo()
    {
        delete[] targetName;
        delete[] actorName;
    }

    unsigned int targetNameLength;
    char* targetName;
    unsigned int actorNameLength;
    char* actorName;
};

class ActorSail : public ScriptCommandPure {
public:
    ActorSail() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 858);
    }

    virtual ~ActorSail()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorSteerTowardDeepWater : public ScriptCommandPure {
public:
    ActorSteerTowardDeepWater() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 1165);
    }

    virtual ~ActorSteerTowardDeepWater()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorAllowCatchup : public ScriptCommandPure {
public:
    ActorAllowCatchup() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 45);
    }

    virtual ~ActorAllowCatchup()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorDriveWell : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
    }
};

class ActorApproachIntersection : public ScriptCommandPure {
public:
    ActorApproachIntersection() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 62);
    }

    virtual ~ActorApproachIntersection()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorCorrectCrash : public ScriptCommandPure {
public:
    ActorCorrectCrash() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 203);
    }

    virtual ~ActorCorrectCrash()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorStopForObject : public ScriptCommandPure {
public:
    ActorStopForObject() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 1199);
    }

    virtual ~ActorStopForObject()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorPitManeuver : public ScriptCommandPure {
public:
    ActorPitManeuver() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 725);
    }

    virtual ~ActorPitManeuver()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorCutoffManeuver : public ScriptCommandPure {
public:
    ActorCutoffManeuver() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 220);
    }

    virtual ~ActorCutoffManeuver()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorBumpManeuver : public ScriptCommandPure {
public:
    ActorBumpManeuver() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 127);
    }

    virtual ~ActorBumpManeuver()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorCopStop : public ScriptCommandPure {
public:
    ActorCopStop() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 186);
    }

    virtual ~ActorCopStop()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorWalkTo : public ScriptCommandPure {
public:
    ActorWalkTo() : targetName(0), actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(targetNameLength, targetName);
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, targetNameLength, targetName, 1503);
        READ_STRING(stream, actorNameLength, actorName, 1513);
    }

    virtual ~ActorWalkTo()
    {
        delete[] targetName;
        delete[] actorName;
    }

    unsigned int targetNameLength;
    char* targetName;
    unsigned int actorNameLength;
    char* actorName;
};

class ActorRunTo : public ScriptCommandPure {
public:
    ActorRunTo() : targetName(0), actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(targetNameLength, targetName);
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, targetNameLength, targetName, 831);
        READ_STRING(stream, actorNameLength, actorName, 841);
    }

    virtual ~ActorRunTo()
    {
        delete[] targetName;
        delete[] actorName;
    }

    unsigned int targetNameLength;
    char* targetName;
    unsigned int actorNameLength;
    char* actorName;
};

class ActorSetAnim : public ScriptCommandPure {
public:
    ActorSetAnim() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, animation);
        READ_FIELD(stream, random);
        READ_FIELD(stream, speed);
        READ_STRING(stream, actorNameLength, actorName, 904);
    }

    virtual ~ActorSetAnim()
    {
        delete[] actorName;
    }

    int animation;
    int random;
    float speed;
    unsigned int actorNameLength;
    char* actorName;
};

class ActorSetAnim2 : public ScriptCommandPure {
public:
    ActorSetAnim2() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, firstAnimation);
        READ_FIELD(stream, animation);
        READ_STRING(stream, actorNameLength, actorName, 929);
    }

    virtual ~ActorSetAnim2()
    {
        delete[] actorName;
    }

    int firstAnimation;
    int animation;
    unsigned int actorNameLength;
    char* actorName;
};

class ActorSetMood : public ScriptCommandPure {
public:
    ActorSetMood() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, animationSet);
        READ_STRING(stream, actorNameLength, actorName, 950);
    }

    virtual ~ActorSetMood()
    {
        delete[] actorName;
    }

    int animationSet;
    unsigned int actorNameLength;
    char* actorName;
};

class ActorSetWeapon : public ScriptCommandPure {
public:
    ActorSetWeapon() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, unknown8);
        READ_STRING(stream, actorNameLength, actorName, 988);
        READ_FIELD(stream, weapon);
    }

    virtual ~ActorSetWeapon()
    {
        delete[] actorName;
    }

    int unknown8;
    unsigned int actorNameLength;
    char* actorName;
    int weapon;
};

class ActorShutdown : public ScriptCommandPure {
public:
    ActorShutdown() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 1026);
    }

    virtual ~ActorShutdown()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorSpyTarget : public ScriptCommandPure {
public:
    ActorSpyTarget() : targetName(0) {}

    virtual void finalize()
    {
        FREE_STRING(targetNameLength, targetName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, minimum);
        READ_FIELD(stream, maximum);
        READ_STRING(stream, targetNameLength, targetName, 1072);
    }

    virtual ~ActorSpyTarget()
    {
        delete[] targetName;
    }

    int minimum;
    int maximum;
    unsigned int targetNameLength;
    char* targetName;
};

class ActorStayWithin : public ScriptCommandPure {
public:
    ActorStayWithin() : targetName(0) {}

    virtual void finalize()
    {
        FREE_STRING(targetNameLength, targetName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, minimum);
        READ_FIELD(stream, maximum);
        READ_STRING(stream, targetNameLength, targetName, 1148);
    }

    virtual ~ActorStayWithin()
    {
        delete[] targetName;
    }

    int minimum;
    int maximum;
    unsigned int targetNameLength;
    char* targetName;
};

class ActorArrestTarget : public ScriptCommandPure {
public:
    ActorArrestTarget() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 79);
    }

    virtual ~ActorArrestTarget()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorUpdateVehicleInteraction : public ScriptCommandPure {
public:
    ActorUpdateVehicleInteraction() : actorName(0), vehicleName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
        FREE_STRING(vehicleNameLength, vehicleName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, interaction);
        READ_STRING(stream, actorNameLength, actorName, 1305);
        READ_STRING(stream, vehicleNameLength, vehicleName, 1315);
    }

    virtual ~ActorUpdateVehicleInteraction()
    {
        delete[] actorName;
        delete[] vehicleName;
    }

    int interaction;
    unsigned int actorNameLength;
    char* actorName;
    unsigned int vehicleNameLength;
    char* vehicleName;
};

class ActorWaitAndSet : public ScriptCommandPure {
public:
    ActorWaitAndSet() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, property);
        READ_STRING(stream, actorNameLength, actorName, 1367);
        READ_FIELD(stream, value);
        READ_FIELD(stream, delay);
    }

    virtual ~ActorWaitAndSet()
    {
        delete[] actorName;
    }

    int property;
    unsigned int actorNameLength;
    char* actorName;
    int value;
    int delay;
};

class ActorWaitCurrentAnimAndSet : public ScriptCommandPure {
public:
    ActorWaitCurrentAnimAndSet() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, property);
        READ_FIELD(stream, subAnimation);
        READ_STRING(stream, actorNameLength, actorName, 1400);
        READ_FIELD(stream, value);
    }

    virtual ~ActorWaitCurrentAnimAndSet()
    {
        delete[] actorName;
    }

    int property;
    bool subAnimation;
    unsigned int actorNameLength;
    char* actorName;
    int value;
};

class ActorKnockOut : public ScriptCommandPure {
public:
    ActorKnockOut() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 581);
    }

    virtual ~ActorKnockOut()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorDown : public ScriptCommandPure {
public:
    ActorDown() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 262);
    }

    virtual ~ActorDown()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorStunned : public ScriptCommandPure {
public:
    ActorStunned() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 1233);
    }

    virtual ~ActorStunned()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorSetTargetDestination : public ScriptCommandPure {
public:
    ActorSetTargetDestination() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 967);
    }

    virtual ~ActorSetTargetDestination()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorRaiseWeapon : public ScriptCommandPure {
public:
    ActorRaiseWeapon() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 742);
    }

    virtual ~ActorRaiseWeapon()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorLowerWeapon : public ScriptCommandPure {
public:
    ActorLowerWeapon() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 615);
    }

    virtual ~ActorLowerWeapon()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorMeleeHit : public ScriptCommandPure {
public:
    ActorMeleeHit() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 666);
    }

    virtual ~ActorMeleeHit()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorMeleeKick : public ScriptCommandPure {
public:
    ActorMeleeKick() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 683);
    }

    virtual ~ActorMeleeKick()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorMeleeFlinch : public ScriptCommandPure {
public:
    ActorMeleeFlinch() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 649);
    }

    virtual ~ActorMeleeFlinch()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorMeleeAttack : public ScriptCommandPure {
public:
    ActorMeleeAttack() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 632);
    }

    virtual ~ActorMeleeAttack()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorShoot : public ScriptCommandPure {
public:
    ActorShoot() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 1009);
    }

    virtual ~ActorShoot()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorStopShooting : public ScriptCommandPure {
public:
    ActorStopShooting() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 1216);
    }

    virtual ~ActorStopShooting()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorStartBurst : public ScriptCommandPure {
public:
    ActorStartBurst() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 1089);
    }

    virtual ~ActorStartBurst()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorReload : public ScriptCommandPure {
public:
    ActorReload() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 759);
    }

    virtual ~ActorReload()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorReloadWeapon : public ScriptCommandPure {
public:
    ActorReloadWeapon() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 776);
    }

    virtual ~ActorReloadWeapon()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorEquipWeapon : public ScriptCommandPure {
public:
    ActorEquipWeapon() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 375);
    }

    virtual ~ActorEquipWeapon()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorEquipMeleeWeapon : public ScriptCommandPure {
public:
    ActorEquipMeleeWeapon() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 358);
    }

    virtual ~ActorEquipMeleeWeapon()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorUnequipWeapon : public ScriptCommandPure {
public:
    ActorUnequipWeapon() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 1267);
    }

    virtual ~ActorUnequipWeapon()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorAcquireTarget : public ScriptCommandPure {
public:
    ActorAcquireTarget() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 28);
    }

    virtual ~ActorAcquireTarget()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorReposition : public ScriptCommandPure {
public:
    ActorReposition() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 793);
    }

    virtual ~ActorReposition()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorCombat : public ScriptCommandPure {
public:
    ActorCombat() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 169);
    }

    virtual ~ActorCombat()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorRun : public ScriptCommandPure {
public:
    ActorRun() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, fast);
        READ_STRING(stream, actorNameLength, actorName, 814);
    }

    virtual ~ActorRun()
    {
        delete[] actorName;
    }

    bool fast;
    unsigned int actorNameLength;
    char* actorName;
};

class ActorWalk : public ScriptCommandPure {
public:
    ActorWalk() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, slow);
        READ_STRING(stream, actorNameLength, actorName, 1486);
    }

    virtual ~ActorWalk()
    {
        delete[] actorName;
    }

    bool slow;
    unsigned int actorNameLength;
    char* actorName;
};

class ActorStop : public ScriptCommandPure {
public:
    ActorStop() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 1182);
    }

    virtual ~ActorStop()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorMove : public ScriptCommandPure {
public:
    ActorMove() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, angle);
        READ_FIELD(stream, speed);
        READ_STRING(stream, actorNameLength, actorName, 708);
    }

    virtual ~ActorMove()
    {
        delete[] actorName;
    }

    float angle;
    float speed;
    unsigned int actorNameLength;
    char* actorName;
};

class ActorFaceTarget : public ScriptCommandPure {
public:
    ActorFaceTarget() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, aimOnly);
        READ_STRING(stream, actorNameLength, actorName, 413);
    }

    virtual ~ActorFaceTarget()
    {
        delete[] actorName;
    }

    bool aimOnly;
    unsigned int actorNameLength;
    char* actorName;
};

class ActorSearchForWanted : public ScriptCommandPure {
public:
    ActorSearchForWanted() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 875);
    }

    virtual ~ActorSearchForWanted()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorGuard : public ScriptCommandPure {
public:
    ActorGuard() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 564);
    }

    virtual ~ActorGuard()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorWaitGetIn : public ScriptCommandPure {
public:
    ActorWaitGetIn() : actorName(0), vehicleName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
        FREE_STRING(vehicleNameLength, vehicleName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 1421);
        READ_STRING(stream, vehicleNameLength, vehicleName, 1431);
    }

    virtual ~ActorWaitGetIn()
    {
        delete[] actorName;
        delete[] vehicleName;
    }

    unsigned int actorNameLength;
    char* actorName;
    unsigned int vehicleNameLength;
    char* vehicleName;
};

class ActorWaitGetOut : public ScriptCommandPure {
public:
    ActorWaitGetOut() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 1448);
    }

    virtual ~ActorWaitGetOut()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorWaitStop : public ScriptCommandPure {
public:
    ActorWaitStop() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 1465);
    }

    virtual ~ActorWaitStop()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorTakeCover : public ScriptCommandPure {
public:
    ActorTakeCover() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 1250);
    }

    virtual ~ActorTakeCover()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorLeaveCover : public ScriptCommandPure {
public:
    ActorLeaveCover() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, actorNameLength, actorName, 598);
    }

    virtual ~ActorLeaveCover()
    {
        delete[] actorName;
    }

    unsigned int actorNameLength;
    char* actorName;
};

class ActorSneakFrom : public ScriptCommandPure {
public:
    ActorSneakFrom() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, flag);
        READ_STRING(stream, actorNameLength, actorName, 1047);
    }

    virtual ~ActorSneakFrom()
    {
        delete[] actorName;
    }

    bool flag;
    unsigned int actorNameLength;
    char* actorName;
};

class ActorCanFight : public ScriptCommandPure {
public:
    ActorCanFight() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, canFight);
        READ_FIELD(stream, canFightPlayer);
        READ_STRING(stream, actorNameLength, actorName, 152);
    }

    virtual ~ActorCanFight()
    {
        delete[] actorName;
    }

    bool canFight;
    bool canFightPlayer;
    unsigned int actorNameLength;
    char* actorName;
};

class VehicleDestroy : public ScriptCommandPure {
public:
    VehicleDestroy() : vehicleName(0) {}

    virtual void finalize()
    {
        FREE_STRING(vehicleNameLength, vehicleName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, vehicleNameLength, vehicleName, 2984);
    }

    virtual ~VehicleDestroy()
    {
        delete[] vehicleName;
    }

    unsigned int vehicleNameLength;
    char* vehicleName;
};

class VehicleDriveTo : public ScriptCommandPure {
public:
    VehicleDriveTo() : pathName(0), vehicleName(0) {}

    virtual void finalize()
    {
        FREE_STRING(pathNameLength, pathName);
        FREE_STRING(vehicleNameLength, vehicleName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, pathNameLength, pathName, 3001);
        READ_FIELD(stream, unknown16);
        READ_STRING(stream, vehicleNameLength, vehicleName, 3015);
    }

    virtual ~VehicleDriveTo()
    {
        delete[] pathName;
        delete[] vehicleName;
    }

    unsigned int pathNameLength;
    char* pathName;
    bool unknown16;
    unsigned int vehicleNameLength;
    char* vehicleName;
};

class VehicleSetSpeed : public ScriptCommandPure {
public:
    VehicleSetSpeed() : vehicleName(0) {}

    virtual void finalize()
    {
        FREE_STRING(vehicleNameLength, vehicleName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, speed);
        READ_STRING(stream, vehicleNameLength, vehicleName, 3057);
    }

    virtual ~VehicleSetSpeed()
    {
        delete[] vehicleName;
    }

    int speed;
    unsigned int vehicleNameLength;
    char* vehicleName;
};

class VehicleChasePlayer : public ScriptCommandPure {
public:
    VehicleChasePlayer() : driverName(0), vehicleName(0) {}

    virtual void finalize()
    {
        FREE_STRING(driverNameLength, driverName);
        FREE_STRING(vehicleNameLength, vehicleName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, driverNameLength, driverName, 2957);
        READ_STRING(stream, vehicleNameLength, vehicleName, 2967);
    }

    virtual ~VehicleChasePlayer()
    {
        delete[] driverName;
        delete[] vehicleName;
    }

    unsigned int driverNameLength;
    char* driverName;
    unsigned int vehicleNameLength;
    char* vehicleName;
};

class VehicleStartChase : public ScriptCommandPure {
public:
    VehicleStartChase() : driverName(0), vehicleName(0) {}

    virtual void finalize()
    {
        FREE_STRING(driverNameLength, driverName);
        FREE_STRING(vehicleNameLength, vehicleName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, driverNameLength, driverName, 3074);
        READ_STRING(stream, vehicleNameLength, vehicleName, 3084);
    }

    virtual ~VehicleStartChase()
    {
        delete[] driverName;
        delete[] vehicleName;
    }

    unsigned int driverNameLength;
    char* driverName;
    unsigned int vehicleNameLength;
    char* vehicleName;
};

class VehicleStopChase : public ScriptCommandPure {
public:
    VehicleStopChase() : vehicleName(0) {}

    virtual void finalize()
    {
        FREE_STRING(vehicleNameLength, vehicleName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, vehicleNameLength, vehicleName, 3101);
    }

    virtual ~VehicleStopChase()
    {
        delete[] vehicleName;
    }

    unsigned int vehicleNameLength;
    char* vehicleName;
};

class VehicleSetLock : public ScriptCommandPure {
public:
    VehicleSetLock() : vehicleName(0) {}

    virtual void finalize()
    {
        FREE_STRING(vehicleNameLength, vehicleName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, locked);
        READ_STRING(stream, vehicleNameLength, vehicleName, 3036);
    }

    virtual ~VehicleSetLock()
    {
        delete[] vehicleName;
    }

    bool locked;
    unsigned int vehicleNameLength;
    char* vehicleName;
};

class VehicleBounce : public ScriptCommandPure {
public:
    VehicleBounce() : vehicleName(0) {}

    virtual void finalize()
    {
        FREE_STRING(vehicleNameLength, vehicleName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, frontBounce);
        READ_FIELD(stream, rearBounce);
        READ_STRING(stream, vehicleNameLength, vehicleName, 2940);
    }

    virtual ~VehicleBounce()
    {
        delete[] vehicleName;
    }

    int frontBounce;
    int rearBounce;
    unsigned int vehicleNameLength;
    char* vehicleName;
};

class CamDefault : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, blendTime);
    }

    int blendTime;
};

class CamSet : public ScriptCommandPure {
public:
    CamSet() : cameraName(0), targetName(0) {}

    virtual void finalize()
    {
        FREE_STRING(cameraNameLength, cameraName);
        FREE_STRING(targetNameLength, targetName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, cameraNameLength, cameraName, 1541);
        READ_STRING(stream, targetNameLength, targetName, 1551);
        READ_FIELD(stream, blendTime);
    }

    virtual ~CamSet()
    {
        delete[] cameraName;
        delete[] targetName;
    }

    unsigned int cameraNameLength;
    char* cameraName;
    unsigned int targetNameLength;
    char* targetName;
    int blendTime;
};

class CamToggleSniperScope : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, enable);
    }

    bool enable;
};

class ControlsSetLock : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, locked);
    }

    bool locked;
};

class CineStart : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, useSnipingTransition);
    }

    bool useSnipingTransition;
};

class CineStop : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
    }
};

class CineFadeIn : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, duration);
    }

    int duration;
};

class CineFadeOut : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, duration);
    }

    int duration;
};

class CineExplosion : public ScriptCommandPure {
public:
    CineExplosion() : objectName(0) {}

    virtual void finalize()
    {
        FREE_STRING(objectNameLength, objectName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, objectNameLength, objectName, 1583);
    }

    virtual ~CineExplosion()
    {
        delete[] objectName;
    }

    unsigned int objectNameLength;
    char* objectName;
};

class Dialog : public ScriptCommandPure {
public:
    Dialog() : speakerName(0) {}

    virtual void finalize()
    {
        FREE_STRING(speakerNameLength, speakerName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, listenAnimation);
        READ_FIELD(stream, listenDelay);
        READ_STRING(stream, speakerNameLength, speakerName, 1659);
        READ_FIELD(stream, animation);
        READ_FIELD(stream, animationDelay);
        READ_FIELD(stream, text);
        READ_FIELD(stream, duration);
    }

    virtual ~Dialog()
    {
        delete[] speakerName;
    }

    int listenAnimation;
    int listenDelay;
    unsigned int speakerNameLength;
    char* speakerName;
    int animation;
    int animationDelay;
    int text;
    int duration;
};

class GameSave : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
    }
};

class HudHighlight : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, element);
    }

    int element;
};

class ItemPlace : public ScriptCommandPure {
public:
    ItemPlace() : objectName(0) {}

    virtual void finalize()
    {
        FREE_STRING(objectNameLength, objectName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, item);
        READ_STRING(stream, objectNameLength, objectName, 1729);
    }

    virtual ~ItemPlace()
    {
        delete[] objectName;
    }

    int item;
    unsigned int objectNameLength;
    char* objectName;
};

class ItemRemoveAll : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
    }
};

class FactionStatus : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, status);
        READ_FIELD(stream, faction);
    }

    bool status;
    int faction;
};

class MissionStart : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, mission);
    }

    int mission;
};

class MissionStop : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
    }
};

class MissionObjective : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, objective);
    }

    int objective;
};

class MissionChapterEndAchievement : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, chapterID);
    }

    int chapterID;
};

class MissionStoreID : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, missionID);
    }

    int missionID;
};

class ObjectDisable : public ScriptCommandPure {
public:
    ObjectDisable() : objectName(0) {}

    virtual void finalize()
    {
        FREE_STRING(objectNameLength, objectName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, objectNameLength, objectName, 1829);
    }

    virtual ~ObjectDisable()
    {
        delete[] objectName;
    }

    unsigned int objectNameLength;
    char* objectName;
};

class ObjectEnable : public ScriptCommandPure {
public:
    ObjectEnable() : referenceName(0), objectName(0) {}

    virtual void finalize()
    {
        FREE_STRING(referenceNameLength, referenceName);
        FREE_STRING(objectNameLength, objectName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, referenceNameLength, referenceName, 1863);
        READ_STRING(stream, objectNameLength, objectName, 1873);
        READ_FIELD(stream, guard);
    }

    virtual ~ObjectEnable()
    {
        delete[] referenceName;
        delete[] objectName;
    }

    unsigned int referenceNameLength;
    char* referenceName;
    unsigned int objectNameLength;
    char* objectName;
    bool guard;
};

class ObjectMoveTo : public ScriptCommandPure {
public:
    ObjectMoveTo() : targetName(0), objectName(0) {}

    virtual void finalize()
    {
        FREE_STRING(targetNameLength, targetName);
        FREE_STRING(objectNameLength, objectName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, targetNameLength, targetName, 1911);
        READ_STRING(stream, objectNameLength, objectName, 1921);
    }

    virtual ~ObjectMoveTo()
    {
        delete[] targetName;
        delete[] objectName;
    }

    unsigned int targetNameLength;
    char* targetName;
    unsigned int objectNameLength;
    char* objectName;
};

class ObjectRelease : public ScriptCommandPure {
public:
    ObjectRelease() : objectName(0) {}

    virtual void finalize()
    {
        FREE_STRING(objectNameLength, objectName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, objectNameLength, objectName, 1980);
    }

    virtual ~ObjectRelease()
    {
        delete[] objectName;
    }

    unsigned int objectNameLength;
    char* objectName;
};

class ObjectSetBehavior : public ScriptCommandPure {
public:
    ObjectSetBehavior() : objectName(0) {}

    virtual void finalize()
    {
        FREE_STRING(objectNameLength, objectName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, behavior);
        READ_STRING(stream, objectNameLength, objectName, 2001);
    }

    virtual ~ObjectSetBehavior()
    {
        delete[] objectName;
    }

    int behavior;
    unsigned int objectNameLength;
    char* objectName;
};

class ObjectSetProperty : public ScriptCommandPure {
public:
    ObjectSetProperty() : objectName(0) {}

    virtual void finalize()
    {
        FREE_STRING(objectNameLength, objectName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, property);
        READ_STRING(stream, objectNameLength, objectName, 2070);
        READ_FIELD(stream, value);
    }

    virtual ~ObjectSetProperty()
    {
        delete[] objectName;
    }

    int property;
    unsigned int objectNameLength;
    char* objectName;
    int value;
};

class ObjectStop : public ScriptCommandPure {
public:
    ObjectStop() : objectName(0) {}

    virtual void finalize()
    {
        FREE_STRING(objectNameLength, objectName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, objectNameLength, objectName, 2108);
    }

    virtual ~ObjectStop()
    {
        delete[] objectName;
    }

    unsigned int objectNameLength;
    char* objectName;
};

class ObjectSetRandomDestination : public ScriptCommandPure {
public:
    ObjectSetRandomDestination() : objectName(0) {}

    virtual void finalize()
    {
        FREE_STRING(objectNameLength, objectName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, objectNameLength, objectName, 2091);
    }

    virtual ~ObjectSetRandomDestination()
    {
        delete[] objectName;
    }

    unsigned int objectNameLength;
    char* objectName;
};

class ObjectSetNearestWaterEdgeDestination : public ScriptCommandPure {
public:
    ObjectSetNearestWaterEdgeDestination() : objectName(0) {}

    virtual void finalize()
    {
        FREE_STRING(objectNameLength, objectName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, objectNameLength, objectName, 2018);
    }

    virtual ~ObjectSetNearestWaterEdgeDestination()
    {
        delete[] objectName;
    }

    unsigned int objectNameLength;
    char* objectName;
};

class ObjectToEscape : public ScriptCommandPure {
public:
    ObjectToEscape() : objectName(0) {}

    virtual void finalize()
    {
        FREE_STRING(objectNameLength, objectName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, highlight);
        READ_FIELD(stream, distance);
        READ_STRING(stream, objectNameLength, objectName, 2133);
    }

    virtual ~ObjectToEscape()
    {
        delete[] objectName;
    }

    bool highlight;
    int distance;
    unsigned int objectNameLength;
    char* objectName;
};

class ObjectToProtect : public ScriptCommandPure {
public:
    ObjectToProtect() : objectName(0) {}

    virtual void finalize()
    {
        FREE_STRING(objectNameLength, objectName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, distance);
        READ_STRING(stream, objectNameLength, objectName, 2154);
    }

    virtual ~ObjectToProtect()
    {
        delete[] objectName;
    }

    int distance;
    unsigned int objectNameLength;
    char* objectName;
};

class ObjectEnableCollisions : public ScriptCommandPure {
public:
    ObjectEnableCollisions() : objectName(0) {}

    virtual void finalize()
    {
        FREE_STRING(objectNameLength, objectName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, objectNameLength, objectName, 1894);
    }

    virtual ~ObjectEnableCollisions()
    {
        delete[] objectName;
    }

    unsigned int objectNameLength;
    char* objectName;
};

class ObjectDisableCollisions : public ScriptCommandPure {
public:
    ObjectDisableCollisions() : objectName(0) {}

    virtual void finalize()
    {
        FREE_STRING(objectNameLength, objectName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, objectNameLength, objectName, 1846);
    }

    virtual ~ObjectDisableCollisions()
    {
        delete[] objectName;
    }

    unsigned int objectNameLength;
    char* objectName;
};

class ObjectApplyDamage : public ScriptCommandPure {
public:
    ObjectApplyDamage() : objectName(0) {}

    virtual void finalize()
    {
        FREE_STRING(objectNameLength, objectName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, amount);
        READ_FIELD(stream, damageType);
        READ_STRING(stream, objectNameLength, objectName, 1812);
    }

    virtual ~ObjectApplyDamage()
    {
        delete[] objectName;
    }

    int amount;
    int damageType;
    unsigned int objectNameLength;
    char* objectName;
};

class ObjectSetPath : public ScriptCommandPure {
public:
    ObjectSetPath() : pathName(0), objectName(0) {}

    virtual void finalize()
    {
        FREE_STRING(pathNameLength, pathName);
        FREE_STRING(objectNameLength, objectName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, loop);
        READ_STRING(stream, pathNameLength, pathName, 2039);
        READ_STRING(stream, objectNameLength, objectName, 2049);
    }

    virtual ~ObjectSetPath()
    {
        delete[] pathName;
        delete[] objectName;
    }

    bool loop;
    unsigned int pathNameLength;
    char* pathName;
    unsigned int objectNameLength;
    char* objectName;
};

class ObjectPlaySFX : public ScriptCommandPure {
public:
    ObjectPlaySFX() : objectName(0) {}

    virtual void finalize()
    {
        FREE_STRING(objectNameLength, objectName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, sound);
        READ_STRING(stream, objectNameLength, objectName, 1942);
    }

    virtual ~ObjectPlaySFX()
    {
        delete[] objectName;
    }

    int sound;
    unsigned int objectNameLength;
    char* objectName;
};

class ObjectPlayVFX : public ScriptCommandPure {
public:
    ObjectPlayVFX() : objectName(0) {}

    virtual void finalize()
    {
        FREE_STRING(objectNameLength, objectName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, effect);
        READ_STRING(stream, objectNameLength, objectName, 1963);
    }

    virtual ~ObjectPlayVFX()
    {
        delete[] objectName;
    }

    int effect;
    unsigned int objectNameLength;
    char* objectName;
};

class PlayerSwitch : public ScriptCommandPure {
public:
    PlayerSwitch() : playerName(0) {}

    virtual void finalize()
    {
        FREE_STRING(playerNameLength, playerName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, playerNameLength, playerName, 2185);
    }

    virtual ~PlayerSwitch()
    {
        delete[] playerName;
    }

    unsigned int playerNameLength;
    char* playerName;
};

class PlayerWaitForTargetInSniperSight : public ScriptCommandPure {
public:
    PlayerWaitForTargetInSniperSight() : targetName(0) {}

    virtual void finalize()
    {
        FREE_STRING(targetNameLength, targetName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, targetNameLength, targetName, 2202);
    }

    virtual ~PlayerWaitForTargetInSniperSight()
    {
        delete[] targetName;
    }

    unsigned int targetNameLength;
    char* targetName;
};

class PlayerStorePosition : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
    }
};

class PlayerRestorePosition : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
    }
};

class PropAttach : public ScriptCommandPure {
public:
    PropAttach() : actorName(0) {}

    virtual void finalize()
    {
        FREE_STRING(actorNameLength, actorName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, prop);
        READ_STRING(stream, actorNameLength, actorName, 2223);
    }

    virtual ~PropAttach()
    {
        delete[] actorName;
    }

    int prop;
    unsigned int actorNameLength;
    char* actorName;
};

class ScriptAssign : public ScriptCommandPure {
public:
    ScriptAssign() : objectName(0), role(0) {}

    virtual void finalize()
    {
        FREE_STRING(objectNameLength, objectName);
        FREE_STRING(roleLength, role);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, objectNameLength, objectName, 2295);
        READ_STRING(stream, roleLength, role, 2305);
    }

    virtual ~ScriptAssign()
    {
        delete[] objectName;
        delete[] role;
    }

    unsigned int objectNameLength;
    char* objectName;
    unsigned int roleLength;
    char* role;
};

class ScriptLock : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, scriptID);
    }

    int scriptID;
};

class ScriptPlay : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, scriptID);
    }

    int scriptID;
};

class ScriptRewindStop : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
    }
};

class ScriptUnlock : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, scriptID);
    }

    int scriptID;
};

class StorySetWanted : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, level);
    }

    int level;
};

class StoryRaiseWanted : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, level);
    }

    int level;
};

class StoryDropWanted : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, level);
    }

    int level;
};

class StoryWaitWantedLevel : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, atLeast);
        READ_FIELD(stream, level);
    }

    bool atLeast;
    int level;
};

class StoryLockWantedLevel : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, locked);
        READ_FIELD(stream, maximum);
        READ_FIELD(stream, minimum);
    }

    bool locked;
    int maximum;
    int minimum;
};

class StoryRemAllFail : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
    }
};

class StoryTimer : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, duration);
    }

    int duration;
};

class StoryWaitEscape : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
    }
};

class StoryWait : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, duration);
    }

    int duration;
};

class StoryWaitBeaten : public ScriptCommandPure {
public:
    StoryWaitBeaten() : targetName1(0), targetName2(0), targetName3(0), targetName4(0), targetName5(0) {}

    virtual void finalize()
    {
        FREE_STRING(targetNameLength1, targetName1);
        FREE_STRING(targetNameLength2, targetName2);
        FREE_STRING(targetNameLength3, targetName3);
        FREE_STRING(targetNameLength4, targetName4);
        FREE_STRING(targetNameLength5, targetName5);
    }

    virtual void read(IStreamBase* stream)
    {
        readField(stream, type);
        READ_TEXT(stream, targetNameLength1, targetName1, 2478);
        READ_TEXT(stream, targetNameLength2, targetName2, 2488);
        READ_TEXT(stream, targetNameLength3, targetName3, 2498);
        READ_TEXT(stream, targetNameLength4, targetName4, 2508);
        READ_TEXT(stream, targetNameLength5, targetName5, 2518);
    }

    virtual ~StoryWaitBeaten()
    {
        delete[] targetName1;
        delete[] targetName2;
        delete[] targetName3;
        delete[] targetName4;
        delete[] targetName5;
    }

    unsigned int targetNameLength1;
    char* targetName1;
    unsigned int targetNameLength2;
    char* targetName2;
    unsigned int targetNameLength3;
    char* targetName3;
    unsigned int targetNameLength4;
    char* targetName4;
    unsigned int targetNameLength5;
    char* targetName5;
};

class StoryWaitCheckpoint : public ScriptCommandPure {
public:
    StoryWaitCheckpoint() : checkpointName(0) {}

    virtual void finalize()
    {
        FREE_STRING(checkpointNameLength, checkpointName);
    }

    virtual void read(IStreamBase* stream)
    {
        readField(stream, type);
        READ_TEXT(stream, checkpointNameLength, checkpointName, 2535);
        readField(stream, checkpoint);
    }

    virtual ~StoryWaitCheckpoint()
    {
        delete[] checkpointName;
    }

    unsigned int checkpointNameLength;
    char* checkpointName;
    int checkpoint;
};

class StoryWaitCheckpointVehicle : public ScriptCommandPure {
public:
    StoryWaitCheckpointVehicle() : checkpointName(0), vehicleName(0) {}

    virtual void finalize()
    {
        FREE_STRING(checkpointNameLength, checkpointName);
        FREE_STRING(vehicleNameLength, vehicleName);
    }

    virtual void read(IStreamBase* stream)
    {
        readField(stream, type);
        READ_TEXT(stream, checkpointNameLength, checkpointName, 2556);
        readField(stream, leaveVehicleText);
        readField(stream, enterVehicleText);
        READ_TEXT(stream, vehicleNameLength, vehicleName, 2574);
        readField(stream, wrongVehicleText);
    }

    virtual ~StoryWaitCheckpointVehicle()
    {
        delete[] checkpointName;
        delete[] vehicleName;
    }

    unsigned int checkpointNameLength;
    char* checkpointName;
    int leaveVehicleText;
    int enterVehicleText;
    unsigned int vehicleNameLength;
    char* vehicleName;
    int wrongVehicleText;
};

class StoryWaitKilled : public ScriptCommandPure {
public:
    StoryWaitKilled() : targetName1(0), targetName2(0), targetName3(0), targetName4(0), targetName5(0) {}

    virtual void finalize()
    {
        FREE_STRING(targetNameLength1, targetName1);
        FREE_STRING(targetNameLength2, targetName2);
        FREE_STRING(targetNameLength3, targetName3);
        FREE_STRING(targetNameLength4, targetName4);
        FREE_STRING(targetNameLength5, targetName5);
    }

    virtual void read(IStreamBase* stream)
    {
        readField(stream, type);
        READ_TEXT(stream, targetNameLength1, targetName1, 2602);
        READ_TEXT(stream, targetNameLength2, targetName2, 2612);
        READ_TEXT(stream, targetNameLength3, targetName3, 2622);
        READ_TEXT(stream, targetNameLength4, targetName4, 2632);
        READ_TEXT(stream, targetNameLength5, targetName5, 2642);
    }

    virtual ~StoryWaitKilled()
    {
        delete[] targetName1;
        delete[] targetName2;
        delete[] targetName3;
        delete[] targetName4;
        delete[] targetName5;
    }

    unsigned int targetNameLength1;
    char* targetName1;
    unsigned int targetNameLength2;
    char* targetName2;
    unsigned int targetNameLength3;
    char* targetName3;
    unsigned int targetNameLength4;
    char* targetName4;
    unsigned int targetNameLength5;
    char* targetName5;
};

class StoryWaitPhoto : public ScriptCommandPure {
public:
    StoryWaitPhoto() : targetName(0) {}

    virtual void finalize()
    {
        FREE_STRING(targetNameLength, targetName);
    }

    virtual void read(IStreamBase* stream)
    {
        readField(stream, type);
        READ_TEXT(stream, targetNameLength, targetName, 2659);
    }

    virtual ~StoryWaitPhoto()
    {
        delete[] targetName;
    }

    unsigned int targetNameLength;
    char* targetName;
};

class StoryWaitStolen : public ScriptCommandPure {
public:
    StoryWaitStolen() : vehicleName(0) {}

    virtual void finalize()
    {
        FREE_STRING(vehicleNameLength, vehicleName);
    }

    virtual void read(IStreamBase* stream)
    {
        readField(stream, type);
        READ_TEXT(stream, vehicleNameLength, vehicleName, 2676);
    }

    virtual ~StoryWaitStolen()
    {
        delete[] vehicleName;
    }

    unsigned int vehicleNameLength;
    char* vehicleName;
};

class SystemPlayMusic : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, loop);
        READ_FIELD(stream, music);
    }

    int loop;
    int music;
};

class SystemStopMusic : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, music);
    }

    int music;
};

class SystemPlaySfx : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, sound);
    }

    int sound;
};

class SystemStopSfx : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, sound);
    }

    int sound;
};

class SystemRandom : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, maximum);
        READ_FIELD(stream, minimum);
        READ_FIELD(stream, property);
    }

    int maximum;
    int minimum;
    int property;
};

class SystemRepeatRandom : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, interval);
        READ_FIELD(stream, maximum);
        READ_FIELD(stream, minimum);
    }

    int interval;
    int maximum;
    int minimum;
};

class SystemSpawnEnable : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, enable);
    }

    bool enable;
};

class SystemPreventSpawnInFrontOfVehicle : public ScriptCommandPure {
public:
    SystemPreventSpawnInFrontOfVehicle() : vehicleName(0) {}

    virtual void finalize()
    {
        FREE_STRING(vehicleNameLength, vehicleName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, prevent);
        READ_STRING(stream, vehicleNameLength, vehicleName, 2755);
    }

    virtual ~SystemPreventSpawnInFrontOfVehicle()
    {
        delete[] vehicleName;
    }

    bool prevent;
    unsigned int vehicleNameLength;
    char* vehicleName;
};

class SystemWaitForStreaming : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, waitForStreaming);
    }

    bool waitForStreaming;
};

class SystemDebug : public ScriptCommandPure {
public:
    SystemDebug() : message(0) {}

    virtual void finalize()
    {
        FREE_STRING(messageLength, message);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, messageLength, message, 2708);
    }

    virtual ~SystemDebug()
    {
        delete[] message;
    }

    unsigned int messageLength;
    char* message;
};

class RaceStart : public ScriptCommandPure {
public:
    RaceStart() : pathName(0) {}

    virtual void finalize()
    {
        FREE_STRING(pathNameLength, pathName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, pathNameLength, pathName, 2271);
    }

    virtual ~RaceStart()
    {
        delete[] pathName;
    }

    unsigned int pathNameLength;
    char* pathName;
};

class RaceAddRival : public ScriptCommandPure {
public:
    RaceAddRival() : vehicleName(0), pathName(0) {}

    virtual void finalize()
    {
        FREE_STRING(vehicleNameLength, vehicleName);
        FREE_STRING(pathNameLength, pathName);
    }

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_STRING(stream, vehicleNameLength, vehicleName, 2240);
        READ_STRING(stream, pathNameLength, pathName, 2250);
        READ_FIELD(stream, speed);
    }

    virtual ~RaceAddRival()
    {
        delete[] vehicleName;
        delete[] pathName;
    }

    unsigned int vehicleNameLength;
    char* vehicleName;
    unsigned int pathNameLength;
    char* pathName;
    int speed;
};

class RaceWaitEnded : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
    }
};

class TimeSet : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, hour);
    }

    int hour;
};

class TutorialHide : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
    }
};

class TutorialPop : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, second);
        READ_FIELD(stream, first);
    }

    int second;
    int first;
};

class TutorialShow : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, second);
        READ_FIELD(stream, first);
    }

    int second;
    int first;
};

class VarSet : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, variable);
        READ_FIELD(stream, value);
    }

    int variable;
    int value;
};

class VarWait : public ScriptCommandPure {
public:
    virtual void finalize() {}

    virtual void read(IStreamBase* stream)
    {
        READ_FIELD(stream, type);
        READ_FIELD(stream, variable);
        READ_FIELD(stream, value);
    }

    int variable;
    int value;
};

}

class IScriptCommand {
public:
    explicit IScriptCommand(Script* owner) : script(owner) {}

    virtual void setup() {}
    virtual void skip() {}
    virtual bool update(int elapsed) { return true; }
    virtual void exit() {}
    virtual void revert() {}
    virtual void suspend() {}
    virtual void resume() {}
    virtual int getType() const = 0;
    virtual void readData(IStreamBase* stream) = 0;

protected:
    Script* script;                         // +4
};

// A command is its base plus its data record at +8.
template <class T> class ScriptCommand : public IScriptCommand, public T {
public:
    explicit ScriptCommand(Script* owner) : IScriptCommand(owner), T() {}

    virtual int getType() const { return this->type; }
    virtual void readData(IStreamBase* stream) { T::read(stream); }
};

// Debug drawing is compiled out of the retail build.
static inline void debugDrawPath(const Vector3&, const Vector3&, const Vector3&)
{
}

void checkVehicleForQuickFix()
{
    Vehicle* vehicle = Player::s_player->vehicle;
    if (vehicle && vehicle->getHealth() < 10)
        vehicle->repair(true);
}

namespace ScriptCommands {

bool UpdateCheckpoint(Checkpoint* checkpoint, bool reached);

class ActorAttack : public ScriptCommand<Data::ActorAttack> {
public:
    explicit ActorAttack(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void revert();

private:
    int reputation;
};

class ActorDie : public ScriptCommand<Data::ActorDie> {
public:
    explicit ActorDie(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorGoTo : public ScriptCommand<Data::ActorGoTo> {
public:
    explicit ActorGoTo(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorStartHurdle : public ScriptCommand<Data::ActorStartHurdle> {
public:
    explicit ActorStartHurdle(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorUpdateHurdle : public ScriptCommand<Data::ActorUpdateHurdle> {
public:
    explicit ActorUpdateHurdle(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorStartClimb : public ScriptCommand<Data::ActorStartClimb> {
public:
    explicit ActorStartClimb(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorExitClimb : public ScriptCommand<Data::ActorExitClimb> {
public:
    explicit ActorExitClimb(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorDrive : public ScriptCommand<Data::ActorDrive> {
public:
    explicit ActorDrive(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorGetIn : public ScriptCommand<Data::ActorGetIn> {
public:
    explicit ActorGetIn(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
};

class ActorGetOut : public ScriptCommand<Data::ActorGetOut> {
public:
    explicit ActorGetOut(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
};

class ActorDriveBad : public ScriptCommand<Data::ActorDriveBad> {
public:
    explicit ActorDriveBad(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual bool update(int elapsed);
    virtual void revert();
    virtual void suspend();
    virtual void resume();

private:
    Vehicle* target;
    float distance;
    int count;
    float accumulated;
    float previous;
    float slideTotal;
    float wantedTotal;
    int wantedLevel;
};

class ActorDriveRecklessly : public ScriptCommand<Data::ActorDriveRecklessly> {
public:
    explicit ActorDriveRecklessly(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorDriveTo : public ScriptCommand<Data::ActorDriveTo> {
public:
    explicit ActorDriveTo(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
};

class ActorSail : public ScriptCommand<Data::ActorSail> {
public:
    explicit ActorSail(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorSteerTowardDeepWater : public ScriptCommand<Data::ActorSteerTowardDeepWater> {
public:
    explicit ActorSteerTowardDeepWater(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorAllowCatchup : public ScriptCommand<Data::ActorAllowCatchup> {
public:
    explicit ActorAllowCatchup(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorDriveWell : public ScriptCommand<Data::ActorDriveWell> {
public:
    explicit ActorDriveWell(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorApproachIntersection : public ScriptCommand<Data::ActorApproachIntersection> {
public:
    explicit ActorApproachIntersection(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorCorrectCrash : public ScriptCommand<Data::ActorCorrectCrash> {
public:
    explicit ActorCorrectCrash(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorStopForObject : public ScriptCommand<Data::ActorStopForObject> {
public:
    explicit ActorStopForObject(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorPitManeuver : public ScriptCommand<Data::ActorPitManeuver> {
public:
    explicit ActorPitManeuver(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorCutoffManeuver : public ScriptCommand<Data::ActorCutoffManeuver> {
public:
    explicit ActorCutoffManeuver(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorBumpManeuver : public ScriptCommand<Data::ActorBumpManeuver> {
public:
    explicit ActorBumpManeuver(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorCopStop : public ScriptCommand<Data::ActorCopStop> {
public:
    explicit ActorCopStop(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorFollow : public ScriptCommand<Data::ActorFollow> {
public:
    explicit ActorFollow(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void revert();
};

class ActorFollowPath : public ScriptCommand<Data::ActorFollowPath> {
public:
    explicit ActorFollowPath(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
    virtual void revert();
};

class ActorFollowTarget : public ScriptCommand<Data::ActorFollowTarget> {
public:
    explicit ActorFollowTarget(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorRunTo : public ScriptCommand<Data::ActorRunTo> {
public:
    explicit ActorRunTo(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
};

class ActorSetAnim : public ScriptCommand<Data::ActorSetAnim> {
public:
    explicit ActorSetAnim(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorSetAnim2 : public ScriptCommand<Data::ActorSetAnim2> {
public:
    explicit ActorSetAnim2(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
};

class ActorSetMood : public ScriptCommand<Data::ActorSetMood> {
public:
    explicit ActorSetMood(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorSetWeapon : public ScriptCommand<Data::ActorSetWeapon> {
public:
    explicit ActorSetWeapon(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void revert();

    void setWeapon(Character* actor, int weapon, bool select);
    void restorePreviousWeapon(Character* actor, int slot);
    void removeWeapon(Character* actor, int slot);

private:
    int previousWeapon;
};

class ActorShutdown : public ScriptCommand<Data::ActorShutdown> {
public:
    explicit ActorShutdown(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorSpyTarget : public ScriptCommand<Data::ActorSpyTarget> {
public:
    explicit ActorSpyTarget(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorStayWithin : public ScriptCommand<Data::ActorStayWithin> {
public:
    explicit ActorStayWithin(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorArrestTarget : public ScriptCommand<Data::ActorArrestTarget> {
public:
    explicit ActorArrestTarget(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual bool update(int elapsed);
};

class ActorUpdateVehicleInteraction : public ScriptCommand<Data::ActorUpdateVehicleInteraction> {
public:
    explicit ActorUpdateVehicleInteraction(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorWaitAndSet : public ScriptCommand<Data::ActorWaitAndSet> {
public:
    explicit ActorWaitAndSet(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual bool update(int elapsed);

private:
    int timer;
};

class ActorWaitCurrentAnimAndSet : public ScriptCommand<Data::ActorWaitCurrentAnimAndSet> {
public:
    explicit ActorWaitCurrentAnimAndSet(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorWalkTo : public ScriptCommand<Data::ActorWalkTo> {
public:
    explicit ActorWalkTo(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
};

class ActorKnockOut : public ScriptCommand<Data::ActorKnockOut> {
public:
    explicit ActorKnockOut(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual bool update(int elapsed);
};

class ActorDown : public ScriptCommand<Data::ActorDown> {
public:
    explicit ActorDown(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorStunned : public ScriptCommand<Data::ActorStunned> {
public:
    explicit ActorStunned(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorSetTargetDestination : public ScriptCommand<Data::ActorSetTargetDestination> {
public:
    explicit ActorSetTargetDestination(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorRaiseWeapon : public ScriptCommand<Data::ActorRaiseWeapon> {
public:
    explicit ActorRaiseWeapon(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorLowerWeapon : public ScriptCommand<Data::ActorLowerWeapon> {
public:
    explicit ActorLowerWeapon(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorMeleeHit : public ScriptCommand<Data::ActorMeleeHit> {
public:
    explicit ActorMeleeHit(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorMeleeKick : public ScriptCommand<Data::ActorMeleeKick> {
public:
    explicit ActorMeleeKick(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorMeleeFlinch : public ScriptCommand<Data::ActorMeleeFlinch> {
public:
    explicit ActorMeleeFlinch(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorMeleeAttack : public ScriptCommand<Data::ActorMeleeAttack> {
public:
    explicit ActorMeleeAttack(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorShoot : public ScriptCommand<Data::ActorShoot> {
public:
    explicit ActorShoot(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorStopShooting : public ScriptCommand<Data::ActorStopShooting> {
public:
    explicit ActorStopShooting(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorStartBurst : public ScriptCommand<Data::ActorStartBurst> {
public:
    explicit ActorStartBurst(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorReload : public ScriptCommand<Data::ActorReload> {
public:
    explicit ActorReload(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorReloadWeapon : public ScriptCommand<Data::ActorReloadWeapon> {
public:
    explicit ActorReloadWeapon(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorEquipWeapon : public ScriptCommand<Data::ActorEquipWeapon> {
public:
    explicit ActorEquipWeapon(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorEquipMeleeWeapon : public ScriptCommand<Data::ActorEquipMeleeWeapon> {
public:
    explicit ActorEquipMeleeWeapon(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorUnequipWeapon : public ScriptCommand<Data::ActorUnequipWeapon> {
public:
    explicit ActorUnequipWeapon(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorAcquireTarget : public ScriptCommand<Data::ActorAcquireTarget> {
public:
    explicit ActorAcquireTarget(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void revert();
};

class ActorReposition : public ScriptCommand<Data::ActorReposition> {
public:
    explicit ActorReposition(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorCombat : public ScriptCommand<Data::ActorCombat> {
public:
    explicit ActorCombat(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorRun : public ScriptCommand<Data::ActorRun> {
public:
    explicit ActorRun(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorWalk : public ScriptCommand<Data::ActorWalk> {
public:
    explicit ActorWalk(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorStop : public ScriptCommand<Data::ActorStop> {
public:
    explicit ActorStop(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorMove : public ScriptCommand<Data::ActorMove> {
public:
    explicit ActorMove(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorFaceTarget : public ScriptCommand<Data::ActorFaceTarget> {
public:
    explicit ActorFaceTarget(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorSearchForWanted : public ScriptCommand<Data::ActorSearchForWanted> {
public:
    explicit ActorSearchForWanted(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorGuard : public ScriptCommand<Data::ActorGuard> {
public:
    explicit ActorGuard(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorWaitGetIn : public ScriptCommand<Data::ActorWaitGetIn> {
public:
    explicit ActorWaitGetIn(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
};

class ActorWaitGetOut : public ScriptCommand<Data::ActorWaitGetOut> {
public:
    explicit ActorWaitGetOut(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual bool update(int elapsed);
};

class ActorWaitStop : public ScriptCommand<Data::ActorWaitStop> {
public:
    explicit ActorWaitStop(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
};

class ActorTakeCover : public ScriptCommand<Data::ActorTakeCover> {
public:
    explicit ActorTakeCover(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorLeaveCover : public ScriptCommand<Data::ActorLeaveCover> {
public:
    explicit ActorLeaveCover(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ActorSneakFrom : public ScriptCommand<Data::ActorSneakFrom> {
public:
    explicit ActorSneakFrom(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void revert();

private:
    IMissionCondition* condition;
};

class ActorCanFight : public ScriptCommand<Data::ActorCanFight> {
public:
    explicit ActorCanFight(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class VehicleDestroy : public ScriptCommand<Data::VehicleDestroy> {
public:
    explicit VehicleDestroy(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
};

class VehicleDriveTo : public ScriptCommand<Data::VehicleDriveTo> {
public:
    explicit VehicleDriveTo(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
};

class VehicleSetSpeed : public ScriptCommand<Data::VehicleSetSpeed> {
public:
    explicit VehicleSetSpeed(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class VehicleChasePlayer : public ScriptCommand<Data::VehicleChasePlayer> {
public:
    explicit VehicleChasePlayer(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void revert();
};

class VehicleStartChase : public ScriptCommand<Data::VehicleStartChase> {
public:
    explicit VehicleStartChase(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class VehicleStopChase : public ScriptCommand<Data::VehicleStopChase> {
public:
    explicit VehicleStopChase(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class VehicleSetLock : public ScriptCommand<Data::VehicleSetLock> {
public:
    explicit VehicleSetLock(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void revert();
};

class VehicleBounce : public ScriptCommand<Data::VehicleBounce> {
public:
    explicit VehicleBounce(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class CamDefault : public ScriptCommand<Data::CamDefault> {
public:
    explicit CamDefault(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
};

class CamSet : public ScriptCommand<Data::CamSet> {
public:
    explicit CamSet(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
};

class CamToggleSniperScope : public ScriptCommand<Data::CamToggleSniperScope> {
public:
    explicit CamToggleSniperScope(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ControlsSetLock : public ScriptCommand<Data::ControlsSetLock> {
public:
    explicit ControlsSetLock(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class CineStart : public ScriptCommand<Data::CineStart> {
public:
    explicit CineStart(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual bool update(int elapsed);

    bool canStartCinematic();
};

class CineStop : public ScriptCommand<Data::CineStop> {
public:
    explicit CineStop(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
};

class CineFadeIn : public ScriptCommand<Data::CineFadeIn> {
public:
    explicit CineFadeIn(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);

    void init();
};

class CineFadeOut : public ScriptCommand<Data::CineFadeOut> {
public:
    explicit CineFadeOut(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);

    void init();
};

class CineExplosion : public ScriptCommand<Data::CineExplosion> {
public:
    explicit CineExplosion(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class Dialog : public ScriptCommand<Data::Dialog> {
public:
    explicit Dialog(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);

    void soundCompleted(int time);
    void computeTextTime(int textID);
    static void endSoundCallback();
    void setListenAnimation();
    void end();

private:
    int soundId;
    int displayTime;
    int textTime;
    int channel;
    int soundTime;
    bool soundDone;
    bool listening;
};

class GameSave : public ScriptCommand<Data::GameSave> {
public:
    explicit GameSave(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class HudHighlight : public ScriptCommand<Data::HudHighlight> {
public:
    explicit HudHighlight(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
};

class ItemPlace : public ScriptCommand<Data::ItemPlace> {
public:
    explicit ItemPlace(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void revert();
};

class ItemRemoveAll : public ScriptCommand<Data::ItemRemoveAll> {
public:
    explicit ItemRemoveAll(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class FactionStatus : public ScriptCommand<Data::FactionStatus> {
public:
    explicit FactionStatus(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void revert();
};

class MissionStart : public ScriptCommand<Data::MissionStart> {
public:
    explicit MissionStart(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);

    int getMissionID();
};

class MissionStop : public ScriptCommand<Data::MissionStop> {
public:
    explicit MissionStop(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class MissionObjective : public ScriptCommand<Data::MissionObjective> {
public:
    explicit MissionObjective(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class MissionChapterEndAchievement : public ScriptCommand<Data::MissionChapterEndAchievement> {
public:
    explicit MissionChapterEndAchievement(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();

    int getChapterID();
};

class MissionStoreID : public ScriptCommand<Data::MissionStoreID> {
public:
    explicit MissionStoreID(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();

    int getMissionID();
};

class ObjectDisable : public ScriptCommand<Data::ObjectDisable> {
public:
    explicit ObjectDisable(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void revert();
};

class ObjectEnable : public ScriptCommand<Data::ObjectEnable> {
public:
    explicit ObjectEnable(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void revert();
};

class ObjectMoveTo : public ScriptCommand<Data::ObjectMoveTo> {
public:
    explicit ObjectMoveTo(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
};

class ObjectRelease : public ScriptCommand<Data::ObjectRelease> {
public:
    explicit ObjectRelease(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ObjectSetBehavior : public ScriptCommand<Data::ObjectSetBehavior> {
public:
    explicit ObjectSetBehavior(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void revert();

private:
    const Behavior* previous;
};

class ObjectSetProperty : public ScriptCommand<Data::ObjectSetProperty> {
public:
    explicit ObjectSetProperty(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ObjectStop : public ScriptCommand<Data::ObjectStop> {
public:
    explicit ObjectStop(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ObjectSetRandomDestination : public ScriptCommand<Data::ObjectSetRandomDestination> {
public:
    explicit ObjectSetRandomDestination(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ObjectSetNearestWaterEdgeDestination : public ScriptCommand<Data::ObjectSetNearestWaterEdgeDestination> {
public:
    explicit ObjectSetNearestWaterEdgeDestination(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ObjectToEscape : public ScriptCommand<Data::ObjectToEscape> {
public:
    explicit ObjectToEscape(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void revert();
};

class ObjectToProtect : public ScriptCommand<Data::ObjectToProtect> {
public:
    explicit ObjectToProtect(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void revert();
};

class ObjectEnableCollisions : public ScriptCommand<Data::ObjectEnableCollisions> {
public:
    explicit ObjectEnableCollisions(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ObjectDisableCollisions : public ScriptCommand<Data::ObjectDisableCollisions> {
public:
    explicit ObjectDisableCollisions(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ObjectApplyDamage : public ScriptCommand<Data::ObjectApplyDamage> {
public:
    explicit ObjectApplyDamage(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ObjectSetPath : public ScriptCommand<Data::ObjectSetPath> {
public:
    explicit ObjectSetPath(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
    virtual void revert();

private:
    Character* follower;
};

class ObjectPlaySFX : public ScriptCommand<Data::ObjectPlaySFX> {
public:
    explicit ObjectPlaySFX(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ObjectPlayVFX : public ScriptCommand<Data::ObjectPlayVFX> {
public:
    explicit ObjectPlayVFX(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class PlayerStorePosition : public ScriptCommand<Data::PlayerStorePosition> {
public:
    explicit PlayerStorePosition(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class PlayerRestorePosition : public ScriptCommand<Data::PlayerRestorePosition> {
public:
    explicit PlayerRestorePosition(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class PlayerSwitch : public ScriptCommand<Data::PlayerSwitch> {
public:
    explicit PlayerSwitch(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class PlayerWaitForTargetInSniperSight : public ScriptCommand<Data::PlayerWaitForTargetInSniperSight> {
public:
    explicit PlayerWaitForTargetInSniperSight(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual bool update(int elapsed);
    virtual void revert();

private:
    LevelObject* target;
};

class PropAttach : public ScriptCommand<Data::PropAttach> {
public:
    explicit PropAttach(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void revert();
};

class ScriptAssign : public ScriptCommand<Data::ScriptAssign> {
public:
    explicit ScriptAssign(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ScriptLock : public ScriptCommand<Data::ScriptLock> {
public:
    explicit ScriptLock(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ScriptPlay : public ScriptCommand<Data::ScriptPlay> {
public:
    explicit ScriptPlay(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ScriptRewindStop : public ScriptCommand<Data::ScriptRewindStop> {
public:
    explicit ScriptRewindStop(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class ScriptUnlock : public ScriptCommand<Data::ScriptUnlock> {
public:
    explicit ScriptUnlock(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class StorySetWanted : public ScriptCommand<Data::StorySetWanted> {
public:
    explicit StorySetWanted(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class StoryRaiseWanted : public ScriptCommand<Data::StoryRaiseWanted> {
public:
    explicit StoryRaiseWanted(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class StoryDropWanted : public ScriptCommand<Data::StoryDropWanted> {
public:
    explicit StoryDropWanted(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class StoryWaitWantedLevel : public ScriptCommand<Data::StoryWaitWantedLevel> {
public:
    explicit StoryWaitWantedLevel(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual bool update(int elapsed);
};

class StoryLockWantedLevel : public ScriptCommand<Data::StoryLockWantedLevel> {
public:
    explicit StoryLockWantedLevel(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void revert();
};

class StoryRemAllFail : public ScriptCommand<Data::StoryRemAllFail> {
public:
    explicit StoryRemAllFail(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class StoryTimer : public ScriptCommand<Data::StoryTimer> {
public:
    explicit StoryTimer(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();

private:
    int remaining;
};

class StoryWaitEscape : public ScriptCommand<Data::StoryWaitEscape> {
public:
    explicit StoryWaitEscape(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual bool update(int elapsed);

    void clean();
    bool hasEscapedFrom(const LevelObject& object, int distance) const;
};

class StoryWait : public ScriptCommand<Data::StoryWait> {
public:
    explicit StoryWait(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual bool update(int elapsed);

private:
    int remaining;
};

class StoryWaitBeaten : public ScriptCommand<Data::StoryWaitBeaten> {
public:
    explicit StoryWaitBeaten(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual bool update(int elapsed);

    void addTarget(const char* name);
};

class StoryWaitCheckpoint : public ScriptCommand<Data::StoryWaitCheckpoint> {
public:
    explicit StoryWaitCheckpoint(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
    virtual void revert();
    virtual void suspend();
    virtual void resume();

    const char* getCheckpointName() const;
};

class StoryWaitCheckpointVehicle : public ScriptCommand<Data::StoryWaitCheckpointVehicle> {
public:
    explicit StoryWaitCheckpointVehicle(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual bool update(int elapsed);
    virtual void revert();
};

class StoryWaitKilled : public ScriptCommand<Data::StoryWaitKilled> {
public:
    explicit StoryWaitKilled(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual bool update(int elapsed);
    virtual void revert();

    void removeTarget(const char* name);
    void addTarget(const char* name);
};

class StoryWaitPhoto : public ScriptCommand<Data::StoryWaitPhoto> {
public:
    explicit StoryWaitPhoto(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual bool update(int elapsed);
    virtual void revert();

    void end();

private:
    int timer;
    int clip;
    bool taken;
};

class StoryWaitStolen : public ScriptCommand<Data::StoryWaitStolen> {
public:
    explicit StoryWaitStolen(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
    virtual void revert();
};

class SystemPlayMusic : public ScriptCommand<Data::SystemPlayMusic> {
public:
    explicit SystemPlayMusic(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual bool update(int elapsed);
    virtual void revert();
};

class SystemStopMusic : public ScriptCommand<Data::SystemStopMusic> {
public:
    explicit SystemStopMusic(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual bool update(int elapsed);
};

class SystemPlaySfx : public ScriptCommand<Data::SystemPlaySfx> {
public:
    explicit SystemPlaySfx(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual bool update(int elapsed);
    virtual void revert();
};

class SystemStopSfx : public ScriptCommand<Data::SystemStopSfx> {
public:
    explicit SystemStopSfx(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual bool update(int elapsed);
};

class SystemRandom : public ScriptCommand<Data::SystemRandom> {
public:
    explicit SystemRandom(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class SystemRepeatRandom : public ScriptCommand<Data::SystemRepeatRandom> {
public:
    explicit SystemRepeatRandom(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual bool update(int elapsed);

private:
    int timer;
};

class SystemSpawnEnable : public ScriptCommand<Data::SystemSpawnEnable> {
public:
    explicit SystemSpawnEnable(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class SystemPreventSpawnInFrontOfVehicle : public ScriptCommand<Data::SystemPreventSpawnInFrontOfVehicle> {
public:
    explicit SystemPreventSpawnInFrontOfVehicle(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void revert();
};

class SystemWaitForStreaming : public ScriptCommand<Data::SystemWaitForStreaming> {
public:
    explicit SystemWaitForStreaming(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);

    static int s_elapsed;
    static int s_numCollIter;

private:
    bool started;
};

class SystemDebug : public ScriptCommand<Data::SystemDebug> {
public:
    explicit SystemDebug(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class RaceStart : public ScriptCommand<Data::RaceStart> {
public:
    explicit RaceStart(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual bool update(int elapsed);
    virtual void revert();
};

class RaceAddRival : public ScriptCommand<Data::RaceAddRival> {
public:
    explicit RaceAddRival(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class RaceWaitEnded : public ScriptCommand<Data::RaceWaitEnded> {
public:
    explicit RaceWaitEnded(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
};

class TimeSet : public ScriptCommand<Data::TimeSet> {
public:
    explicit TimeSet(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class TutorialHide : public ScriptCommand<Data::TutorialHide> {
public:
    explicit TutorialHide(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class TutorialPop : public ScriptCommand<Data::TutorialPop> {
public:
    explicit TutorialPop(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class TutorialShow : public ScriptCommand<Data::TutorialShow> {
public:
    explicit TutorialShow(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class VarSet : public ScriptCommand<Data::VarSet> {
public:
    explicit VarSet(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
};

class VarWait : public ScriptCommand<Data::VarWait> {
public:
    explicit VarWait(Script* owner);
    static IScriptCommand* create(Script* owner);

    virtual void setup();
    virtual bool update(int elapsed);

    void setVariableId();
};

ActorAttack::ActorAttack(Script* owner) : ScriptCommand<Data::ActorAttack>(owner)
{
}

void ActorAttack::revert()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    LevelObject* target = script->findObject(targetName);
    actor->aiSetTarget(0);
    if (target) {
        if (actor->isPlayer())
            return;
        if (GameObjectManager::isCharacter(target))
            FactionsManager::getInstance()->setReputationLevel(
                actor->faction, static_cast<Character*>(target)->faction, reputation);
        actor->target = 0;
        actor->setProperty(111, 0);
        actor->attackMode = 0;
    }
}

void ActorAttack::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    LevelObject* target = script->findObject(targetName);
    if (target) {
        actor->aiSetTarget(target);
        if (!actor->isPlayer()) {
            if (GameObjectManager::isCharacter(target)) {
                Character* other = static_cast<Character*>(target);
                reputation = FactionsManager::getInstance()->getReputationLevel(actor->faction, other->faction);
                FactionsManager::getInstance()->lowerReputation(actor->faction, other->faction);
            }
            actor->attackMode = mode;
        }
        actor->target = target;
        actor->setProperty(111, 1);
    } else {
        actor->aiSetTarget(0);
        actor->target = target;
        actor->setProperty(111, 0);
    }
}

IScriptCommand* ActorAttack::create(Script* owner)
{
    return new (scriptCommandsFile, 117, 1) ActorAttack(owner);
}

ActorDie::ActorDie(Script* owner) : ScriptCommand<Data::ActorDie>(owner)
{
}

void ActorDie::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    script->target = actor;
    if (actor->isDying() && !actor->animator.isCurrentMainAnimation(74) && !actor->animator.isCurrentMainAnimation(89)
        && !actor->animator.isCurrentMainAnimation(72)) {
        actor->stateFlags &= ~0x2000u;
        actor->stateFlags |= 0x4000;
    } else if (!actor->isMarkedDead() && !actor->isDying()) {
        actor->die(silent, instant);
    }
}

IScriptCommand* ActorDie::create(Script* owner)
{
    return new (scriptCommandsFile, 179, 1) ActorDie(owner);
}

ActorFollow::ActorFollow(Script* owner) : ScriptCommand<Data::ActorFollow>(owner)
{
}

void ActorFollow::revert()
{
    LevelObject* object = script->findObject(actorName);
    Character* actor;
    if (GameObjectManager::isCharacter(object))
        actor = static_cast<Character*>(object);
    else if (GameObjectManager::isVehicle(object))
        actor = static_cast<Vehicle*>(object)->driver;
    else
        actor = 0;
    actor->followTarget = 0;
    actor->stateFlags &= ~0x1000000u;
}

void ActorFollow::setup()
{
    LevelObject* object = script->findObject(actorName);
    Character* actor;
    if (GameObjectManager::isCharacter(object))
        actor = static_cast<Character*>(object);
    else if (GameObjectManager::isVehicle(object))
        actor = static_cast<Vehicle*>(object)->driver;
    else
        actor = 0;
    actor->followTarget = script->findObject(targetName);
    if (actor->followTarget)
        actor->stateFlags |= 0x1000000;
    else
        actor->aiSetDestination(0);
}

IScriptCommand* ActorFollow::create(Script* owner)
{
    return new (scriptCommandsFile, 207, 1) ActorFollow(owner);
}

ActorFollowPath::ActorFollowPath(Script* owner) : ScriptCommand<Data::ActorFollowPath>(owner)
{
}

void ActorFollowPath::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    script->target = actor;
    if (!actor->avoidTraffic) {
        Vector3 waypoint;
        if (!actor->nextWaypoint(waypoint))
            actor->clearFollowPath();
        else
            actor->setDestination(waypoint, actor->isInAVehicle() ? 500 : 100);
    } else {
        Vector3 current;
        Vector3 next;
        if (!actor->currentWaypoint(current) || !actor->getNextWaypoint(next))
            return;
        Vector3 position = actor->GetPosition();
        Vector3 from = current;
        Vector3 to = next;
        position.Z = from.Z = to.Z = 0.0f;
        if ((to - position).getLengthSQ() < (to - from).getLengthSQ()) {
            actor->nextWaypoint(next);
            actor->setDestination(next, actor->isInAVehicle() ? 500 : 100);
        }
    }
}

void ActorFollowPath::revert()
{
    static_cast<Character*>(script->findObject(actorName))->followPathIndex = -1;
}

void ActorFollowPath::skip()
{
    Character* actor = static_cast<Character*>(script->target);
    if (actor->followPathPaused)
        return;
    Vector3 waypoint;
    if (!actor->nextWaypoint(waypoint))
        return;
    if (actor->isInVehicle())
        actor->getVehicle()->SetPosition(waypoint);
    else
        actor->SetPosition(waypoint);
}

IScriptCommand* ActorFollowPath::create(Script* owner)
{
    return new (scriptCommandsFile, 258, 1) ActorFollowPath(owner);
}

ActorFollowTarget::ActorFollowTarget(Script* owner) : ScriptCommand<Data::ActorFollowTarget>(owner)
{
}

void ActorFollowTarget::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    LevelObject* target = actor->followTarget;
    if (actor->getVehicle()) {
        if (actor->isEnteringVehicle())
            return;
        Vehicle* vehicle = actor->getVehicle();
        Vector3 destination = target->GetPosition();
        actor->setDestination(destination, 100);
        Vector3 offset = destination - actor->GetPosition();
        float maxSpeed = vehicle->getMaxSpeed();
        float factor = (offset.getLengthSQ() - 360000.0f) / 1080000.0f;
        factor = glitch::core::clamp(factor, 0.0f, 1.0f);
        if (factor < 0.25f && vehicle->getSpeed() < 2.0f)
            vehicle->setTargetSpeed(0.0f);
        else
            vehicle->setTargetSpeed(factor * maxSpeed);
    } else {
        actor->aiSetDestination(target);
    }
}

IScriptCommand* ActorFollowTarget::create(Script* owner)
{
    return new (scriptCommandsFile, 339, 1) ActorFollowTarget(owner);
}

ActorGoTo::ActorGoTo(Script* owner) : ScriptCommand<Data::ActorGoTo>(owner)
{
}

void ActorGoTo::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    actor->checkDestination();
    if (actor->isInVehicle())
        return;
    if (!ScriptManager::getInstance()->isInCinematic()) {
        if (!actor->isProgressingTowardDestination())
            actor->setProperty(112, 0);
        if (actor->isCurrentPlayer() && actor->running)
            actor->setMoveAnimation(1.0f, true);
    }
    actor->turnToward(actor->destination, false);
    if (!actor->hasReachedDestination())
        return;
    actor->Stop();
    if (actor->aiGetDestination()
        && LevelObject::s_type[actor->aiGetDestination()->typeIndex] == 14)
        actor->SetRotation(actor->aiGetDestination()->GetRotation());
}

IScriptCommand* ActorGoTo::create(Script* owner)
{
    return new (scriptCommandsFile, 388, 1) ActorGoTo(owner);
}

ActorStartHurdle::ActorStartHurdle(Script* owner) : ScriptCommand<Data::ActorStartHurdle>(owner)
{
}

void ActorStartHurdle::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    actor->removeCollisions();
    actor->setAnimation2(82, 1.0f, false, 6, 125, 0);
}

IScriptCommand* ActorStartHurdle::create(Script* owner)
{
    return new (scriptCommandsFile, 439, 1) ActorStartHurdle(owner);
}

ActorUpdateHurdle::ActorUpdateHurdle(Script* owner) : ScriptCommand<Data::ActorUpdateHurdle>(owner)
{
}

void ActorUpdateHurdle::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    if (actor->animator.isMainAnimationEnded()) {
        actor->resetCollisions();
        actor->hurdling = false;
        actor->setAnimation2(83, 1.0f, false, 6, 125, 0);
    }
}

IScriptCommand* ActorUpdateHurdle::create(Script* owner)
{
    return new (scriptCommandsFile, 455, 1) ActorUpdateHurdle(owner);
}

ActorStartClimb::ActorStartClimb(Script* owner) : ScriptCommand<Data::ActorStartClimb>(owner)
{
}

void ActorStartClimb::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    actor->removeCollisions();
    actor->setAnimation2(actor->climbHigh ? 36 : 34 + (actor->climbLow != 0), 1.0f, false, 6, 125, 0);
}

IScriptCommand* ActorStartClimb::create(Script* owner)
{
    return new (scriptCommandsFile, 475, 1) ActorStartClimb(owner);
}

ActorExitClimb::ActorExitClimb(Script* owner) : ScriptCommand<Data::ActorExitClimb>(owner)
{
}

void ActorExitClimb::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    actor->resetCollisions();
    actor->exitingClimb = true;
    Vector3 position = actor->sceneNode->getPosition();
    position.Z = actor->getBoundingBox().Z;
    actor->sceneNode->setPosition(position);
    actor->shadow->setPosition(Vector3());
    actor->setAnimation2(83, 1.0f, false, 1, 0, 0);
    actor->setAnimation2(91, 1.0f, false, 1, 0, 0);
    actor->unknown3a8 = true;
    actor->unknown3a9 = true;
}

IScriptCommand* ActorExitClimb::create(Script* owner)
{
    return new (scriptCommandsFile, 492, 1) ActorExitClimb(owner);
}

ActorDrive::ActorDrive(Script* owner) : ScriptCommand<Data::ActorDrive>(owner)
{
}

void ActorDrive::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    Vector3 destination(actor->driveDestination);
    actor->drive(destination);
}

IScriptCommand* ActorDrive::create(Script* owner)
{
    return new (scriptCommandsFile, 519, 1) ActorDrive(owner);
}

ActorGetIn::ActorGetIn(Script* owner) : ScriptCommand<Data::ActorGetIn>(owner)
{
}

void ActorGetIn::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    Vehicle* vehicle = static_cast<Vehicle*>(script->findObject(vehicleName));
    if (instant)
        actor->vehicleExitMode = 1;
    else
        actor->vehicleExitMode = 2;
    actor->initDriving(vehicle);
    actor->driveFast = driveFast;
}

void ActorGetIn::skip()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    Vehicle* vehicle = static_cast<Vehicle*>(script->findObject(vehicleName));
    if (instant)
        actor->vehicleExitMode = 1;
    else
        actor->vehicleExitMode = 2;
    signed char objectType = LevelObject::s_type[actor->typeIndex];
    if (objectType == LevelObject::TYPE_CHARACTER)
        actor->moveToVehicle(vehicle);
    else if (objectType == LevelObject::TYPE_PLAYER)
        static_cast<Player*>(actor)->moveTo(vehicle);
    actor->driveFast = driveFast;
}

IScriptCommand* ActorGetIn::create(Script* owner)
{
    return new (scriptCommandsFile, 534, 1) ActorGetIn(owner);
}

ActorGetOut::ActorGetOut(Script* owner) : ScriptCommand<Data::ActorGetOut>(owner)
{
}

void ActorGetOut::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    if (actor->getVehicle()) {
        if (instant)
            actor->vehicleExitMode = 1;
        else
            actor->vehicleExitMode = 2;
        if (actor->isCurrentPlayer()) {
            Player::s_player->stopDriving(instant);
        } else {
            actor->stopDriving();
            actor->setTaggedVehicle(0);
        }
    }
}

void ActorGetOut::skip()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    if (actor->getVehicle()) {
        if (instant)
            actor->vehicleExitMode = 1;
        else
            actor->vehicleExitMode = 2;
        actor->moveOutOfVehicle(true);
    }
}

IScriptCommand* ActorGetOut::create(Script* owner)
{
    return new (scriptCommandsFile, 591, 1) ActorGetOut(owner);
}

ActorDriveBad::ActorDriveBad(Script* owner) : ScriptCommand<Data::ActorDriveBad>(owner)
{
}

bool ActorDriveBad::update(int elapsed)
{
    Vehicle* vehicle = Player::s_player->getVehicle();
    // Inferred: `current` and `moving` are locals of their own, because retail keeps them in other registers than the
    // pointers they start with.
    Vehicle* current = vehicle;
    if (!vehicle) {
        current = target;
    } else if (vehicle != target) {
        target = vehicle;
        distance = 1000.0f;
        count = vehicle->getHealth();
        accumulated = 0.0f;
        previous = 0.0f;
        wantedLevel = WantedLevelManager::getInstance()->level;
        CHudManager::s_hudManager->showSpyGauge(true);
        ScriptManager::getInstance()->objectiveText =
            StoryManager::getInstance()->mission->getLastObjectiveText();
        current = target;
    }
    if (!current)
        return false;
    CHudManager* hud = CHudManager::s_hudManager;
    if (Player::s_player->getVehicle() != target) {
        if (StoryManager::getInstance()->mission->getLastObjectiveText()
            != ScriptManager::getInstance()->getVehicleReturnStringID(target)) {
            ScriptManager::getInstance()->returnToVehicle(*target);
            hud->showSpyGauge(false);
        }
        return false;
    }
    if (target != Player::s_player->getVehicle())
        return false;
    // The results of these two calls are not used in retail either.
    StoryManager::getInstance()->mission->getLastObjectiveText();
    ScriptManager::getInstance();
    if (StoryManager::getInstance()->mission->getLastObjectiveText()
        != ScriptManager::getInstance()->objectiveText) {
        ScriptManager::getInstance()->returnedToVehicle(*target);
        hud->showSpyGauge(true);
        count = target->getHealth();
    }
    int health = target->getHealth();
    if (health != count) {
        if (health < count) {
            float points = (count - health) * 5;
            if (points > 0.0f)
                distance -= points;
        }
        count = health;
    }
    Vehicle* crashed = target;
    Vehicle* moving = crashed;
    if (crashed->crashFlags & 2) {
        crashed->crashFlags &= ~2;
        distance -= 20.0f;
        moving = target;
    }
    if (moving->getSpeed() > 75.0f) {
        float points = (elapsed * 25) / 1000.0f;
        if (points > 0.0f) {
            accumulated += points;
            distance -= points;
        }
    } else if (accumulated > 0.0f) {
        accumulated = 0.0f;
    }
    bool airborne;
    if (!target->hasAWheelDown()) {
        float points = (elapsed * 50) / 1000.0f;
        airborne = true;
        if (points > 0.0f) {
            previous += points;
            distance -= points;
        }
    } else {
        airborne = false;
        if (previous > 0.0f)
            previous = 0.0f;
    }
    if (target->slide > 0.0f) {
        float points = (elapsed * 50) / 1000.0f;
        if (points > 0.0f) {
            slideTotal += points;
            distance -= points;
        }
    } else if (slideTotal > 0.0f) {
        slideTotal = 0.0f;
    }
    int level = WantedLevelManager::getInstance()->getLevel();
    if (level != 0) {
        float points = (elapsed * 10) / 1000.0f;
        if (points > 0.0f) {
            wantedTotal += points;
            distance += (elapsed * 10) / -1000.0f;
        }
    } else if (wantedTotal > 0.0f) {
        wantedTotal = 0.0f;
    }
    if (wantedLevel != level) {
        if (wantedLevel < level) {
            float points = (level - wantedLevel) * 100;
            if (points > 0.0f)
                distance -= points;
        }
        wantedLevel = level;
    }
    if (distance < 0.0f)
        distance = 0.0f;
    hud->spyGauge->setPercentage(distance / 1000.0f);
    if ((!airborne && distance <= 0.0f) || ScriptManager::getInstance()->areBlockingCommandsSkipped()) {
        hud->showSpyGauge(false);
        ScriptManager::getInstance()->objectiveText = -1;
        return true;
    }
    return false;
}

void ActorDriveBad::setup()
{
    target = 0;
    distance = 1000.0f;
    count = 0;
    accumulated = 0.0f;
    previous = 0.0f;
    wantedLevel = WantedLevelManager::getInstance()->level;
    CHudManager* hud = CHudManager::s_hudManager;
    hud->useDriveBadBGInSpyGauge();
    hud->showSpyGauge(true);
    ScriptManager::getInstance()->objectiveText =
        StoryManager::getInstance()->mission->getLastObjectiveText();
}

void ActorDriveBad::revert()
{
    CHudManager::displayOnMinimap(target, false, true);
    CHudManager::s_hudManager->showSpyGauge(false);
}

void ActorDriveBad::suspend()
{
    CHudManager::s_hudManager->showSpyGauge(false);
}

void ActorDriveBad::resume()
{
    CHudManager::s_hudManager->showSpyGauge(true);
}

IScriptCommand* ActorDriveBad::create(Script* owner)
{
    return new (scriptCommandsFile, 650, 1) ActorDriveBad(owner);
}

ActorDriveRecklessly::ActorDriveRecklessly(Script* owner) : ScriptCommand<Data::ActorDriveRecklessly>(owner)
{
}

void ActorDriveRecklessly::setup()
{
    static_cast<Character*>(script->findObject(actorName))->setDriveRecklessly(enable);
}

IScriptCommand* ActorDriveRecklessly::create(Script* owner)
{
    return new (scriptCommandsFile, 856, 1) ActorDriveRecklessly(owner);
}

ActorDriveTo::ActorDriveTo(Script* owner) : ScriptCommand<Data::ActorDriveTo>(owner)
{
}

void ActorDriveTo::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    LevelObject* target = script->findObject(targetName);
    if (target)
        actor->aiSetDestination(target);
    actor->stateFlags &= ~0x200000u;
    actor->stateFlags &= ~0x400000u;
    actor->stateFlags |= 0x800000;
}

void ActorDriveTo::skip()
{
    Character* actor = static_cast<Character*>(script->target);
    LevelObject* destination = actor->aiGetDestination();
    actor->teleportTo(destination);
}

IScriptCommand* ActorDriveTo::create(Script* owner)
{
    return new (scriptCommandsFile, 870, 1) ActorDriveTo(owner);
}

ActorSail::ActorSail(Script* owner) : ScriptCommand<Data::ActorSail>(owner)
{
}

void ActorSail::setup()
{
    Character* actor = static_cast<Character*>(script->target);
    if ((actor->stateFlags & 4) || actor->sailPath) {
        Vector3 destination(actor->driveDestination);
        actor->drive(destination);
    } else {
        actor->sail();
    }
}

IScriptCommand* ActorSail::create(Script* owner)
{
    return new (scriptCommandsFile, 904, 1) ActorSail(owner);
}

ActorSteerTowardDeepWater::ActorSteerTowardDeepWater(Script* owner) : ScriptCommand<Data::ActorSteerTowardDeepWater>(owner)
{
}

void ActorSteerTowardDeepWater::setup()
{
    static_cast<Character*>(script->target)->steerTowardDeepWater();
}

IScriptCommand* ActorSteerTowardDeepWater::create(Script* owner)
{
    return new (scriptCommandsFile, 927, 1) ActorSteerTowardDeepWater(owner);
}

ActorAllowCatchup::ActorAllowCatchup(Script* owner) : ScriptCommand<Data::ActorAllowCatchup>(owner)
{
}

void ActorAllowCatchup::setup()
{
    static_cast<Character*>(script->target)->allowCatchup();
}

IScriptCommand* ActorAllowCatchup::create(Script* owner)
{
    return new (scriptCommandsFile, 943, 1) ActorAllowCatchup(owner);
}

ActorDriveWell::ActorDriveWell(Script* owner) : ScriptCommand<Data::ActorDriveWell>(owner)
{
}

void ActorDriveWell::setup()
{
    if (Player::s_player->getVehicle()) {
        Mission* mission = StoryManager::getInstance()->mission;
        mission->registerCondition(new (scriptCommandsFile, 971, 1)
            MissionConditionDriveWell(Player::s_player->getVehicle()));
    }
}

IScriptCommand* ActorDriveWell::create(Script* owner)
{
    return new (scriptCommandsFile, 960, 1) ActorDriveWell(owner);
}

ActorApproachIntersection::ActorApproachIntersection(Script* owner) : ScriptCommand<Data::ActorApproachIntersection>(owner)
{
}

void ActorApproachIntersection::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    if (actor->getVehicle()->getSpeed() > 0.0f)
        actor->slowToStop();
    else if (!SpawnZone::GetChasedVehicle())
        actor->setProperty(85, 0);
}

IScriptCommand* ActorApproachIntersection::create(Script* owner)
{
    return new (scriptCommandsFile, 976, 1) ActorApproachIntersection(owner);
}

ActorCorrectCrash::ActorCorrectCrash(Script* owner) : ScriptCommand<Data::ActorCorrectCrash>(owner)
{
}

void ActorCorrectCrash::setup()
{
    static_cast<Character*>(script->findObject(actorName))->correctCrash();
}

IScriptCommand* ActorCorrectCrash::create(Script* owner)
{
    return new (scriptCommandsFile, 1000, 1) ActorCorrectCrash(owner);
}

ActorStopForObject::ActorStopForObject(Script* owner) : ScriptCommand<Data::ActorStopForObject>(owner)
{
}

void ActorStopForObject::setup()
{
    static_cast<Character*>(script->findObject(actorName))->stopForObject();
}

IScriptCommand* ActorStopForObject::create(Script* owner)
{
    return new (scriptCommandsFile, 1016, 1) ActorStopForObject(owner);
}

ActorPitManeuver::ActorPitManeuver(Script* owner) : ScriptCommand<Data::ActorPitManeuver>(owner)
{
}

void ActorPitManeuver::setup()
{
    static_cast<Character*>(script->findObject(actorName))->pitManeuver();
}

IScriptCommand* ActorPitManeuver::create(Script* owner)
{
    return new (scriptCommandsFile, 1032, 1) ActorPitManeuver(owner);
}

ActorCutoffManeuver::ActorCutoffManeuver(Script* owner) : ScriptCommand<Data::ActorCutoffManeuver>(owner)
{
}

void ActorCutoffManeuver::setup()
{
    static_cast<Character*>(script->findObject(actorName))->cutoffManeuver();
}

IScriptCommand* ActorCutoffManeuver::create(Script* owner)
{
    return new (scriptCommandsFile, 1048, 1) ActorCutoffManeuver(owner);
}

ActorBumpManeuver::ActorBumpManeuver(Script* owner) : ScriptCommand<Data::ActorBumpManeuver>(owner)
{
}

void ActorBumpManeuver::setup()
{
    static_cast<Character*>(script->findObject(actorName))->bumpManeuver();
}

IScriptCommand* ActorBumpManeuver::create(Script* owner)
{
    return new (scriptCommandsFile, 1064, 1) ActorBumpManeuver(owner);
}

ActorCopStop::ActorCopStop(Script* owner) : ScriptCommand<Data::ActorCopStop>(owner)
{
}

void ActorCopStop::setup()
{
    static_cast<Character*>(script->findObject(actorName))->copStop();
}

IScriptCommand* ActorCopStop::create(Script* owner)
{
    return new (scriptCommandsFile, 1080, 1) ActorCopStop(owner);
}

ActorWalkTo::ActorWalkTo(Script* owner) : ScriptCommand<Data::ActorWalkTo>(owner)
{
}

void ActorWalkTo::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    LevelObject* target = script->findObject(targetName);
    if (target)
        actor->aiSetDestination(target);
    actor->stateFlags &= ~0x400000u;
    actor->stateFlags &= ~0x800000u;
    actor->stateFlags |= 0x200000;
}

void ActorWalkTo::skip()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    LevelObject* destination = actor->aiGetDestination();
    actor->aiSetDestination(0);
    actor->teleportTo(destination);
}

IScriptCommand* ActorWalkTo::create(Script* owner)
{
    return new (scriptCommandsFile, 1096, 1) ActorWalkTo(owner);
}

ActorRunTo::ActorRunTo(Script* owner) : ScriptCommand<Data::ActorRunTo>(owner)
{
}

void ActorRunTo::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    LevelObject* target = script->findObject(targetName);
    if (target)
        actor->aiSetDestination(target);
    actor->stateFlags &= ~0x200000u;
    actor->stateFlags &= ~0x800000u;
    actor->stateFlags |= 0x400000;
}

void ActorRunTo::skip()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    LevelObject* target = script->findObject(targetName);
    actor->teleportTo(target);
}

IScriptCommand* ActorRunTo::create(Script* owner)
{
    return new (scriptCommandsFile, 1128, 1) ActorRunTo(owner);
}

ActorSetAnim::ActorSetAnim(Script* owner) : ScriptCommand<Data::ActorSetAnim>(owner)
{
}

void ActorSetAnim::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    if (ScriptManager::getInstance()->isInCinematic()) {
        ScriptManager::getInstance()->removeRandomAnimation(actor);
        if (random)
            ScriptManager::getInstance()->addRandomAnimation(actor, animation, 3);
    }
    actor->setAnimation2(animation, speed, false, 7, 125, 0);
}

IScriptCommand* ActorSetAnim::create(Script* owner)
{
    return new (scriptCommandsFile, 1159, 1) ActorSetAnim(owner);
}

ActorSetAnim2::ActorSetAnim2(Script* owner) : ScriptCommand<Data::ActorSetAnim2>(owner)
{
}

void ActorSetAnim2::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    actor->setAnimation2(firstAnimation, 1.0f, false, 7, 125, 0);
    actor->setNextAnimation2(animation, 1.0f, false, 7, 125);
}

void ActorSetAnim2::skip()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    actor->setAnimation2(animation, 1.0f, false, 7, 125, 0);
}

IScriptCommand* ActorSetAnim2::create(Script* owner)
{
    return new (scriptCommandsFile, 1181, 1) ActorSetAnim2(owner);
}

ActorSetMood::ActorSetMood(Script* owner) : ScriptCommand<Data::ActorSetMood>(owner)
{
}

void ActorSetMood::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    AnimationManager* manager = AnimationManager::getInstance();
    manager->switchAnimations(actor->animator, manager->getAnimationSet(animationSet));
}

IScriptCommand* ActorSetMood::create(Script* owner)
{
    return new (scriptCommandsFile, 1201, 1) ActorSetMood(owner);
}

ActorSetWeapon::ActorSetWeapon(Script* owner) : ScriptCommand<Data::ActorSetWeapon>(owner)
{
}

// The test never fails where it is used and leaves no instruction. It keeps the setAmmo call out
// of the first block of its branch, so GCC does not predict the branch by that call.
static inline Player* checkedPlayer(Player* player)
{
    if (!player)
        return 0;
    return player;
}

// Gives the actor the weapon. A player with a clip count (`unknown8`) ends up with that many clips
// of ammunition, or with two clips less than before if that is more.
void ActorSetWeapon::setWeapon(Character* actor, int slot, bool select)
{
    if (actor->getPreviousWeapon() == -1)
        actor->setPreviousWeapon(actor->getWeapon()->getWeaponType());
    if (actor->isPlayer()) {
        Player* player = static_cast<Player*>(actor);
        WeaponManager* manager = WeaponManager::s_weaponManager;
        manager->unlockWeapon(slot, *player->getWeaponInfos(), select);
        player->setWeapon(slot);
        if (unknown8 > 0) {
            Weapon* listed = manager->getWeaponInList(slot, *player->getWeaponInfos());
            int ammo = manager->getAmmo(listed->getAmmoType(), *player->getWeaponInfos());
            int clipSize = player->getWeapon()->getClipSize();
            int spareClips = ammo / clipSize - 2;
            if (spareClips < unknown8) {
                const int ammoType = listed->getAmmoType();
                Player* current = Player::s_player;
                manager->setAmmo(ammoType, unknown8 * clipSize, *current->getWeaponInfos());
            } else {
                Player* owner = checkedPlayer(player);
                manager->setAmmo(listed->getAmmoType(), ammo - 2 * clipSize, *owner->getWeaponInfos());
            }
        }
    } else {
        actor->setWeapon(slot);
        actor->changeWeapon(slot);
    }
}

void ActorSetWeapon::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    previousWeapon = actor->getWeapon()->getWeaponType();
    if (weapon > 0) {
        setWeapon(actor, weapon, true);
    } else if (weapon == 0) {
        setWeapon(actor, 1, true);
        WeaponManager::s_weaponManager->lockAllWeapons(*static_cast<Player*>(actor)->getWeaponInfos());
    } else {
        removeWeapon(actor, -weapon);
    }
}

void ActorSetWeapon::removeWeapon(Character* actor, int slot)
{
    if (actor->isPlayer() && slot != 1) {
        Player* player = static_cast<Player*>(actor);
        WeaponManager::s_weaponManager->lockWeapon(slot, *player->getWeaponInfos());
        player->delockTarget();
    }
    restorePreviousWeapon(actor, slot);
    actor->lowerWeapon(true);
}

void ActorSetWeapon::restorePreviousWeapon(Character* actor, int slot)
{
    int previous = actor->getPreviousWeapon();
    if (previous == -1) {
        setWeapon(actor, 1, true);
    } else if (actor->getWeapon()->getWeaponType() == slot) {
        setWeapon(actor, previous, false);
    }
    actor->setPreviousWeapon(-1);
}

void ActorSetWeapon::revert()
{
    static_cast<Character*>(script->findObject(actorName))->setWeapon(previousWeapon);
}

IScriptCommand* ActorSetWeapon::create(Script* owner)
{
    return new (scriptCommandsFile, 1216, 1) ActorSetWeapon(owner);
}

ActorShutdown::ActorShutdown(Script* owner) : ScriptCommand<Data::ActorShutdown>(owner)
{
}

void ActorShutdown::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    if ((actor->stateFlags & 0x400) && actor->getVehicle())
        actor->getVehicle()->brake(1.0f);
}

IScriptCommand* ActorShutdown::create(Script* owner)
{
    return new (scriptCommandsFile, 1320, 1) ActorShutdown(owner);
}

ActorSpyTarget::ActorSpyTarget(Script* owner) : ScriptCommand<Data::ActorSpyTarget>(owner)
{
}

void ActorSpyTarget::setup()
{
    LevelObject* object = script->findObject(targetName);
    Mission* mission = StoryManager::getInstance()->mission;
    mission->registerCondition(new (scriptCommandsFile, 1346, 1)
        MissionConditionStayBetween(object, minimum, maximum));
}

IScriptCommand* ActorSpyTarget::create(Script* owner)
{
    return new (scriptCommandsFile, 1336, 1) ActorSpyTarget(owner);
}

ActorStayWithin::ActorStayWithin(Script* owner) : ScriptCommand<Data::ActorStayWithin>(owner)
{
}

void ActorStayWithin::setup()
{
    LevelObject* object = script->findObject(targetName);
    Mission* mission = StoryManager::getInstance()->mission;
    mission->registerCondition(new (scriptCommandsFile, 1359, 1)
        MissionConditionStayWithin(object, minimum, maximum));
}

IScriptCommand* ActorStayWithin::create(Script* owner)
{
    return new (scriptCommandsFile, 1349, 1) ActorStayWithin(owner);
}

ActorArrestTarget::ActorArrestTarget(Script* owner) : ScriptCommand<Data::ActorArrestTarget>(owner)
{
}

void ActorArrestTarget::setup()
{
    script->target = script->findObject(actorName);
}

bool ActorArrestTarget::update(int elapsed)
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    LevelObject* target = actor->target;
    Player* player = Player::s_player;
    if (target == player) {
        if (player->targetLocked) {
            player->arresting = false;
        } else {
            player->_SetTarget(0, true);
            player->arresting = true;
        }
        actor->playSFX(8);
    }
    return true;
}

IScriptCommand* ActorArrestTarget::create(Script* owner)
{
    return new (scriptCommandsFile, 1363, 1) ActorArrestTarget(owner);
}

ActorUpdateVehicleInteraction::ActorUpdateVehicleInteraction(Script* owner) : ScriptCommand<Data::ActorUpdateVehicleInteraction>(owner)
{
}

void ActorUpdateVehicleInteraction::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    Vehicle* vehicle = static_cast<Vehicle*>(script->findObject(vehicleName));
    actor->aiSetVehicle(vehicle);
    actor->running = false;
    actor->setVehicle(vehicle);
    switch (interaction) {
    case 0:
        if (actor->isCurrentPlayer() && actor->getWeapon()) {
            actor->lowerWeapon(true);
            Player::s_player->previousWeapon = actor->getWeapon()->getWeaponType();
        }
        actor->openVehicleDoor(vehicle->isLeftDoor(actor->vehicleExitMode));
        break;
    case 1:
        actor->throwOutDriver(vehicle->isLeftDoor(actor->vehicleExitMode));
        if (actor->isCurrentPlayer() && vehicle->driver->canFightPlayer())
            vehicle->driver->setCanFight(true);
        break;
    case 2:
        if (actor->isCurrentPlayer()) {
            if (actor->getWeapon()->getWeaponType() != 1) {
                actor->lowerWeapon(true);
                Player::s_player->previousWeapon = actor->getWeapon()->getWeaponType();
            }
            Application::GetInstance()->controlManager->lock();
        }
        if (actor->isPlayer())
            actor->setWeapon(1);
        else
            actor->changeWeapon(1);
        actor->enterVehicle(vehicle->isLeftDoor(actor->vehicleExitMode), true, false);
        break;
    case 3:
        actor->closeVehicleDoorFromInside(vehicle->isLeftDoor(actor->vehicleExitMode));
        break;
    case 4: {
        int door = vehicle->getOpenedDoors();
        if (door)
            actor->closeVehicleDoorFromInside(vehicle->isLeftDoor(door));
        if (actor->isCurrentPlayer())
            vehicle->setProperty(144, 1);
        break;
    }
    case 5:
        if (actor->isCurrentPlayer())
            Application::GetInstance()->controlManager->unlock();
        actor->vehicleExitMode = 0;
        if (actor->isCurrentPlayer()) {
            if (vehicle->driver) {
                vehicle->addPassenger(vehicle->driver);
                vehicle->driver->initAsPassenger();
            }
        } else if (vehicle->driver) {
            actor->initAsPassenger();
            vehicle->addPassenger(actor);
            break;
        }
        actor->drive();
        vehicle->startDriving();
        break;
    case 6:
        actor->thrownOutOfVehicle(vehicle->isLeftDoor(actor->vehicleExitMode));
        if (actor->isEnteringVehicle())
            vehicle->removePassenger(actor);
        break;
    case 7:
        if (actor->isPlayer())
            actor->setWeapon(1);
        else
            actor->changeWeapon(1);
        vehicle->openDoor(vehicle->isLeftDoor(actor->vehicleExitMode));
        break;
    case 8:
        if (actor->isCurrentPlayer())
            Application::GetInstance()->controlManager->lock();
        actor->ejectFromVehicle(vehicle->isLeftDoor(actor->vehicleExitMode));
        if (actor->isEnteringVehicle())
            vehicle->removePassenger(actor);
        break;
    case 9:
        actor->getOutOfVehicle(vehicle->isLeftDoor(actor->vehicleExitMode), true);
        actor->show(false);
        break;
    case 10:
        vehicle->closeDoor(vehicle->isLeftDoor(actor->vehicleExitMode));
        if (vehicle->isLeftDoor(actor->vehicleExitMode))
            actor->setAnimation2(24, 1.0f, false, 6, 125, 0);
        else
            actor->setAnimation2(25, 1.0f, false, 6, 125, 0);
        break;
    case 11:
        actor->finishedStopDriving();
        vehicle->setProperty(144, 0);
        actor->vehicleExitMode = 0;
        break;
    }
}

IScriptCommand* ActorUpdateVehicleInteraction::create(Script* owner)
{
    return new (scriptCommandsFile, 1387, 1) ActorUpdateVehicleInteraction(owner);
}

ActorWaitAndSet::ActorWaitAndSet(Script* owner) : ScriptCommand<Data::ActorWaitAndSet>(owner), timer(-9999)
{
}

void ActorWaitAndSet::setup()
{
}

bool ActorWaitAndSet::update(int elapsed)
{
    if (timer == -9999)
        timer = delay;
    timer -= elapsed;
    if (timer <= 0) {
        script->target->setProperty(property, value);
        timer = -9999;
    }
    return true;
}

IScriptCommand* ActorWaitAndSet::create(Script* owner)
{
    return new (scriptCommandsFile, 1573, 1) ActorWaitAndSet(owner);
}

ActorWaitCurrentAnimAndSet::ActorWaitCurrentAnimAndSet(Script* owner) : ScriptCommand<Data::ActorWaitCurrentAnimAndSet>(owner)
{
}

void ActorWaitCurrentAnimAndSet::setup()
{
    Character* actor = static_cast<Character*>(script->target);
    if (subAnimation) {
        if (actor->animator.isSubAnimationEnded()) {
            actor->setProperty(property, value);
            actor->updateSubAnimation();
        }
    } else if (actor->animator.isMainAnimationEnded()) {
        actor->setProperty(property, value);
    }
}

IScriptCommand* ActorWaitCurrentAnimAndSet::create(Script* owner)
{
    return new (scriptCommandsFile, 1603, 1) ActorWaitCurrentAnimAndSet(owner);
}

ActorKnockOut::ActorKnockOut(Script* owner) : ScriptCommand<Data::ActorKnockOut>(owner)
{
}

void ActorKnockOut::setup()
{
    static_cast<Character*>(script->target)->knockOut();
}

bool ActorKnockOut::update(int elapsed)
{
    return true;
}

IScriptCommand* ActorKnockOut::create(Script* owner)
{
    return new (scriptCommandsFile, 1632, 1) ActorKnockOut(owner);
}

ActorDown::ActorDown(Script* owner) : ScriptCommand<Data::ActorDown>(owner)
{
}

void ActorDown::setup()
{
    Character* actor = static_cast<Character*>(script->target);
    if (actor->knockedDown)
        return;
    unsigned int downTime = actor->knockDownTime;
    unsigned int now = Application::GetInstance()->device->timer->getRealTime();
    if ((actor->isCurrentPlayer() && now >= downTime + 500) || now >= downTime + 2000)
        actor->getUp();
}

IScriptCommand* ActorDown::create(Script* owner)
{
    return new (scriptCommandsFile, 1649, 1) ActorDown(owner);
}

ActorStunned::ActorStunned(Script* owner) : ScriptCommand<Data::ActorStunned>(owner)
{
}

void ActorStunned::setup()
{
    unsigned int stunTime = static_cast<Character*>(script->target)->stunTime;
    if (Application::GetInstance()->device->timer->getRealTime() >= stunTime + 2000)
        static_cast<Character*>(script->target)->stunTime = 0;
}

IScriptCommand* ActorStunned::create(Script* owner)
{
    return new (scriptCommandsFile, 1671, 1) ActorStunned(owner);
}

ActorSetTargetDestination::ActorSetTargetDestination(Script* owner) : ScriptCommand<Data::ActorSetTargetDestination>(owner)
{
}

void ActorSetTargetDestination::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    actor->aiSetDestination(actor->target);
}

IScriptCommand* ActorSetTargetDestination::create(Script* owner)
{
    return new (scriptCommandsFile, 1688, 1) ActorSetTargetDestination(owner);
}

ActorRaiseWeapon::ActorRaiseWeapon(Script* owner) : ScriptCommand<Data::ActorRaiseWeapon>(owner)
{
}

void ActorRaiseWeapon::setup()
{
    static_cast<Character*>(script->findObject(actorName))->drawWeapon();
}

IScriptCommand* ActorRaiseWeapon::create(Script* owner)
{
    return new (scriptCommandsFile, 1703, 1) ActorRaiseWeapon(owner);
}

ActorLowerWeapon::ActorLowerWeapon(Script* owner) : ScriptCommand<Data::ActorLowerWeapon>(owner)
{
}

void ActorLowerWeapon::setup()
{
    static_cast<Character*>(script->findObject(actorName))->leaveCombat();
}

IScriptCommand* ActorLowerWeapon::create(Script* owner)
{
    return new (scriptCommandsFile, 1718, 1) ActorLowerWeapon(owner);
}

ActorMeleeHit::ActorMeleeHit(Script* owner) : ScriptCommand<Data::ActorMeleeHit>(owner)
{
}

void ActorMeleeHit::setup()
{
    static_cast<Character*>(script->findObject(actorName))->meleeHit();
}

IScriptCommand* ActorMeleeHit::create(Script* owner)
{
    return new (scriptCommandsFile, 1733, 1) ActorMeleeHit(owner);
}

ActorMeleeKick::ActorMeleeKick(Script* owner) : ScriptCommand<Data::ActorMeleeKick>(owner)
{
}

void ActorMeleeKick::setup()
{
    static_cast<Character*>(script->findObject(actorName))->meleeKick();
}

IScriptCommand* ActorMeleeKick::create(Script* owner)
{
    return new (scriptCommandsFile, 1748, 1) ActorMeleeKick(owner);
}

ActorMeleeFlinch::ActorMeleeFlinch(Script* owner) : ScriptCommand<Data::ActorMeleeFlinch>(owner)
{
}

void ActorMeleeFlinch::setup()
{
    static_cast<Character*>(script->findObject(actorName))->meleeFlinch();
}

IScriptCommand* ActorMeleeFlinch::create(Script* owner)
{
    return new (scriptCommandsFile, 1763, 1) ActorMeleeFlinch(owner);
}

ActorMeleeAttack::ActorMeleeAttack(Script* owner) : ScriptCommand<Data::ActorMeleeAttack>(owner)
{
}

void ActorMeleeAttack::setup()
{
    static_cast<Character*>(script->findObject(actorName))->meleeAttack();
}

IScriptCommand* ActorMeleeAttack::create(Script* owner)
{
    return new (scriptCommandsFile, 1778, 1) ActorMeleeAttack(owner);
}

ActorShoot::ActorShoot(Script* owner) : ScriptCommand<Data::ActorShoot>(owner)
{
}

void ActorShoot::setup()
{
    static_cast<Character*>(script->findObject(actorName))->useWeapon(true);
}

IScriptCommand* ActorShoot::create(Script* owner)
{
    return new (scriptCommandsFile, 1793, 1) ActorShoot(owner);
}

ActorStopShooting::ActorStopShooting(Script* owner) : ScriptCommand<Data::ActorStopShooting>(owner)
{
}

void ActorStopShooting::setup()
{
    static_cast<Character*>(script->findObject(actorName))->stopShooting();
}

IScriptCommand* ActorStopShooting::create(Script* owner)
{
    return new (scriptCommandsFile, 1808, 1) ActorStopShooting(owner);
}

ActorStartBurst::ActorStartBurst(Script* owner) : ScriptCommand<Data::ActorStartBurst>(owner)
{
}

void ActorStartBurst::setup()
{
    static_cast<Character*>(script->findObject(actorName))->startBurst();
}

IScriptCommand* ActorStartBurst::create(Script* owner)
{
    return new (scriptCommandsFile, 1823, 1) ActorStartBurst(owner);
}

ActorReload::ActorReload(Script* owner) : ScriptCommand<Data::ActorReload>(owner)
{
}

void ActorReload::setup()
{
    static_cast<Character*>(script->findObject(actorName))->reloadWeapon();
}

IScriptCommand* ActorReload::create(Script* owner)
{
    return new (scriptCommandsFile, 1838, 1) ActorReload(owner);
}

ActorReloadWeapon::ActorReloadWeapon(Script* owner) : ScriptCommand<Data::ActorReloadWeapon>(owner)
{
}

void ActorReloadWeapon::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    if (actor->getWeapon())
        actor->getWeapon()->reload(actor->getWeaponInfos());
}

IScriptCommand* ActorReloadWeapon::create(Script* owner)
{
    return new (scriptCommandsFile, 1853, 1) ActorReloadWeapon(owner);
}

ActorEquipWeapon::ActorEquipWeapon(Script* owner) : ScriptCommand<Data::ActorEquipWeapon>(owner)
{
}

void ActorEquipWeapon::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    if (actor->isPlayer())
        static_cast<Player*>(actor)->equipBestWeapon();
    else
        actor->changeWeapon(actor->weaponIndex);
}

IScriptCommand* ActorEquipWeapon::create(Script* owner)
{
    return new (scriptCommandsFile, 1871, 1) ActorEquipWeapon(owner);
}

ActorEquipMeleeWeapon::ActorEquipMeleeWeapon(Script* owner) : ScriptCommand<Data::ActorEquipMeleeWeapon>(owner)
{
}

void ActorEquipMeleeWeapon::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    if (actor->isPlayer())
        static_cast<Player*>(actor)->equipBestMeleeWeapon();
    else if (WeaponManager::isMeleeWeapon(actor->weaponIndex))
        actor->changeWeapon(actor->weaponIndex);
    else
        actor->changeWeapon(1);
}

IScriptCommand* ActorEquipMeleeWeapon::create(Script* owner)
{
    return new (scriptCommandsFile, 1893, 1) ActorEquipMeleeWeapon(owner);
}

ActorUnequipWeapon::ActorUnequipWeapon(Script* owner) : ScriptCommand<Data::ActorUnequipWeapon>(owner)
{
}

void ActorUnequipWeapon::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    if (actor->isPlayer())
        actor->setWeapon(1);
    else
        actor->changeWeapon(1);
}

IScriptCommand* ActorUnequipWeapon::create(Script* owner)
{
    return new (scriptCommandsFile, 1922, 1) ActorUnequipWeapon(owner);
}

ActorAcquireTarget::ActorAcquireTarget(Script* owner) : ScriptCommand<Data::ActorAcquireTarget>(owner)
{
}

void ActorAcquireTarget::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    if (GameObjectManager::isCop(actor) && WantedLevelManager::getInstance()->level > 0) {
        actor->aiSetTarget(Player::s_player);
        actor->target = Player::s_player;
        return;
    }
    Character* target = actor->getAttackableTarget();
    actor->aiSetTarget(target);
    actor->target = target;
    if (!target)
        actor->setProperty(111, 0);
}

void ActorAcquireTarget::revert()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    actor->aiSetTarget(0);
    actor->target = 0;
}

IScriptCommand* ActorAcquireTarget::create(Script* owner)
{
    return new (scriptCommandsFile, 1944, 1) ActorAcquireTarget(owner);
}

ActorReposition::ActorReposition(Script* owner) : ScriptCommand<Data::ActorReposition>(owner)
{
}

void ActorReposition::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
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

IScriptCommand* ActorReposition::create(Script* owner)
{
    return new (scriptCommandsFile, 1982, 1) ActorReposition(owner);
}

ActorCombat::ActorCombat(Script* owner) : ScriptCommand<Data::ActorCombat>(owner)
{
}

void ActorCombat::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    if (!actor->target)
        actor->setProperty(3, 0);
}

IScriptCommand* ActorCombat::create(Script* owner)
{
    return new (scriptCommandsFile, 2003, 1) ActorCombat(owner);
}

ActorRun::ActorRun(Script* owner) : ScriptCommand<Data::ActorRun>(owner)
{
}

void ActorRun::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    if (fast)
        actor->setAnimation2(123, 1.0f, false, 6, 125, 0);
    else
        actor->setAnimation2(3, 1.0f, false, 6, 125, 0);
}

IScriptCommand* ActorRun::create(Script* owner)
{
    return new (scriptCommandsFile, 2021, 1) ActorRun(owner);
}

ActorWalk::ActorWalk(Script* owner) : ScriptCommand<Data::ActorWalk>(owner)
{
}

void ActorWalk::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    if (slow)
        actor->setAnimation2(164, 1.0f, false, 6, 125, 0);
    else
        actor->setAnimation2(5, 1.0f, false, 6, 125, 0);
}

IScriptCommand* ActorWalk::create(Script* owner)
{
    return new (scriptCommandsFile, 2043, 1) ActorWalk(owner);
}

ActorStop::ActorStop(Script* owner) : ScriptCommand<Data::ActorStop>(owner)
{
}

void ActorStop::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    if (!actor->isInAVehicle())
        actor->setAnimation2(83, 1.0f, false, 6, 125, 0);
}

IScriptCommand* ActorStop::create(Script* owner)
{
    return new (scriptCommandsFile, 2065, 1) ActorStop(owner);
}

ActorMove::ActorMove(Script* owner) : ScriptCommand<Data::ActorMove>(owner)
{
}

void ActorMove::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    actor->move(angle * 0.017453292f, speed);
}

IScriptCommand* ActorMove::create(Script* owner)
{
    return new (scriptCommandsFile, 2083, 1) ActorMove(owner);
}

ActorFaceTarget::ActorFaceTarget(Script* owner) : ScriptCommand<Data::ActorFaceTarget>(owner)
{
}

void ActorFaceTarget::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    LevelObject* target = actor->target;
    if (target) {
        actor->aim(false);
        if (!aimOnly) {
            Vector3 position = target->GetPosition();
            actor->turnToward(position, false);
        }
    }
}

IScriptCommand* ActorFaceTarget::create(Script* owner)
{
    return new (scriptCommandsFile, 2098, 1) ActorFaceTarget(owner);
}

ActorSearchForWanted::ActorSearchForWanted(Script* owner) : ScriptCommand<Data::ActorSearchForWanted>(owner)
{
}

void ActorSearchForWanted::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    if (LevelObject* target = actor->target) {
        Vector3 position = target->GetPosition();
        actor->setDestination(position, 100);
    }
}

IScriptCommand* ActorSearchForWanted::create(Script* owner)
{
    return new (scriptCommandsFile, 2121, 1) ActorSearchForWanted(owner);
}

ActorGuard::ActorGuard(Script* owner) : ScriptCommand<Data::ActorGuard>(owner)
{
}

void ActorGuard::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    if (ScriptManager::getInstance()->isInCinematic())
        return;
    if (Character* intruder = actor->detectIntruder())
        actor->target = intruder;
}

IScriptCommand* ActorGuard::create(Script* owner)
{
    return new (scriptCommandsFile, 2140, 1) ActorGuard(owner);
}

ActorWaitGetIn::ActorWaitGetIn(Script* owner) : ScriptCommand<Data::ActorWaitGetIn>(owner)
{
}

bool ActorWaitGetIn::update(int elapsed)
{
    Character* actor = static_cast<Character*>(script->target);
    Vehicle* vehicle = script->findVehicle(vehicleName);
    if (actor->getVehicle() != vehicle)
        return false;
    if (actor == vehicle->getDriver())
        return true;
    if (!(actor->stateFlags & 0x2000000))
        return false;
    return actor->getVehicle() != 0;
}

void ActorWaitGetIn::setup()
{
    script->target = script->findObject(actorName);
}

void ActorWaitGetIn::skip()
{
    Character* actor = static_cast<Character*>(script->target);
    Vehicle* vehicle = static_cast<Vehicle*>(script->findObject(vehicleName));
    vehicle->closeAllDoors();
    actor->moveToVehicle(vehicle);
    actor->vehicleEntryState = 0;
    vehicle->mobilize();
}

IScriptCommand* ActorWaitGetIn::create(Script* owner)
{
    return new (scriptCommandsFile, 2162, 1) ActorWaitGetIn(owner);
}

ActorWaitGetOut::ActorWaitGetOut(Script* owner) : ScriptCommand<Data::ActorWaitGetOut>(owner)
{
}

void ActorWaitGetOut::setup()
{
    script->target = script->findObject(actorName);
}

bool ActorWaitGetOut::update(int elapsed)
{
    return (static_cast<Character*>(script->target)->stateFlags >> 16) & 1;
}

IScriptCommand* ActorWaitGetOut::create(Script* owner)
{
    return new (scriptCommandsFile, 2195, 1) ActorWaitGetOut(owner);
}

ActorWaitStop::ActorWaitStop(Script* owner) : ScriptCommand<Data::ActorWaitStop>(owner)
{
}

void ActorWaitStop::skip()
{
    Character* actor = static_cast<Character*>(script->target);
    if (actor->aiGetDestination()) {
        actor->moveTo(actor->aiGetDestination()->GetPosition());
        actor->aiSetDestination(0);
    }
}

void ActorWaitStop::setup()
{
    script->target = script->findObject(actorName);
}

bool ActorWaitStop::update(int elapsed)
{
    Character* actor = static_cast<Character*>(script->target);
    return (actor->isPlayer() ? actor->isStopped() : actor->hasReachedDestination()) && actor->sailPath == 0;
}

IScriptCommand* ActorWaitStop::create(Script* owner)
{
    return new (scriptCommandsFile, 2214, 1) ActorWaitStop(owner);
}

ActorTakeCover::ActorTakeCover(Script* owner) : ScriptCommand<Data::ActorTakeCover>(owner)
{
}

void ActorTakeCover::setup()
{
    static_cast<Character*>(script->findObject(actorName))->takeCover();
}

IScriptCommand* ActorTakeCover::create(Script* owner)
{
    return new (scriptCommandsFile, 2250, 1) ActorTakeCover(owner);
}

ActorLeaveCover::ActorLeaveCover(Script* owner) : ScriptCommand<Data::ActorLeaveCover>(owner)
{
}

void ActorLeaveCover::setup()
{
    static_cast<Character*>(script->findObject(actorName))->leaveCover();
}

IScriptCommand* ActorLeaveCover::create(Script* owner)
{
    return new (scriptCommandsFile, 2265, 1) ActorLeaveCover(owner);
}

ActorSneakFrom::ActorSneakFrom(Script* owner) : ScriptCommand<Data::ActorSneakFrom>(owner)
{
}

void ActorSneakFrom::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    condition = new (scriptCommandsFile, 2291, 1) MissionConditionSneakFrom(actor, flag);
    StoryManager::getInstance()->mission->registerCondition(condition);
}

void ActorSneakFrom::revert()
{
    StoryManager::getInstance()->mission->removeCondition(condition);
}

IScriptCommand* ActorSneakFrom::create(Script* owner)
{
    return new (scriptCommandsFile, 2281, 1) ActorSneakFrom(owner);
}

ActorCanFight::ActorCanFight(Script* owner) : ScriptCommand<Data::ActorCanFight>(owner)
{
}

void ActorCanFight::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    actor->setCanFight(canFight);
    actor->setCanFightPlayer(canFightPlayer);
}

IScriptCommand* ActorCanFight::create(Script* owner)
{
    return new (scriptCommandsFile, 2300, 1) ActorCanFight(owner);
}

VehicleDestroy::VehicleDestroy(Script* owner) : ScriptCommand<Data::VehicleDestroy>(owner)
{
}

void VehicleDestroy::setup()
{
    LevelObject* object = script->findObject(vehicleName);
    script->target = object;
}

void VehicleDestroy::skip()
{
    static_cast<Vehicle*>(script->target)->explode(false, false);
}

bool VehicleDestroy::update(int elapsed)
{
    static_cast<Vehicle*>(script->target)->explode(true, true);
    return true;
}

IScriptCommand* VehicleDestroy::create(Script* owner)
{
    return new (scriptCommandsFile, 2318, 1) VehicleDestroy(owner);
}

VehicleDriveTo::VehicleDriveTo(Script* owner) : ScriptCommand<Data::VehicleDriveTo>(owner)
{
}

void VehicleDriveTo::setup()
{
    Vehicle* vehicle = static_cast<Vehicle*>(script->findObject(vehicleName));
    script->target = vehicle;
    LevelObject* path = script->findObject(pathName);
    Character* driver = vehicle->driver;
    if (!driver) {
        driver = GameObjectManager::s_gom->spawnNPCInVehicle(vehicle, -1);
        driver->getAIController()->setBehavior(BehaviorManager::NOPATH);
    }
    if (ScriptManager::debugOn) {
        Vector3 start = path->GetPosition();
        Vector3 middle = path->GetPosition();
        Vector3 end = path->GetPosition();
        debugDrawPath(start, middle, end);
    }
    driver->aiSetDestination(path);
    driver->stateFlags &= ~0x600000u;
    driver->stateFlags |= 0x800000u;
}

void VehicleDriveTo::skip()
{
    Vehicle* vehicle = static_cast<Vehicle*>(script->target);
    Character* driver = vehicle->driver;
    vehicle->moveTo(driver->aiGetDestination());
}

IScriptCommand* VehicleDriveTo::create(Script* owner)
{
    return new (scriptCommandsFile, 2346, 1) VehicleDriveTo(owner);
}

VehicleSetSpeed::VehicleSetSpeed(Script* owner) : ScriptCommand<Data::VehicleSetSpeed>(owner)
{
}

void VehicleSetSpeed::setup()
{
    Vehicle* vehicle = static_cast<Vehicle*>(script->findObject(vehicleName));
    const float metresPerSecond = static_cast<float>(speed) * 1000.0f / 3600.0f;
    vehicle->vehicleFlags |= 0x20000000;
    vehicle->targetSpeed = metresPerSecond;
}

IScriptCommand* VehicleSetSpeed::create(Script* owner)
{
    return new (scriptCommandsFile, 2386, 1) VehicleSetSpeed(owner);
}

VehicleChasePlayer::VehicleChasePlayer(Script* owner) : ScriptCommand<Data::VehicleChasePlayer>(owner)
{
}

void VehicleChasePlayer::setup()
{
    Character* driver = static_cast<Character*>(script->findObject(driverName));
    Vehicle* vehicle = static_cast<Vehicle*>(script->findObject(vehicleName));
    Player* player = Player::s_player;
    if (!driver->isEnabled()) {
        driver->enable();
        driver->initInVehicle(vehicle);
    }
    driver->aiSetDestination(0);
    driver->avoidTraffic = false;
    driver->chasing = true;
    driver->aiSetTarget(player);
    driver->target = player;
    driver->followTarget = 0;
    driver->setProperty(118, 1);
    driver->setProperty(96, 1);
    driver->setDriveRecklessly(true);
}

void VehicleChasePlayer::revert()
{
    script->findObject(driverName)->disable();
}

IScriptCommand* VehicleChasePlayer::create(Script* owner)
{
    return new (scriptCommandsFile, 2402, 1) VehicleChasePlayer(owner);
}

VehicleStartChase::VehicleStartChase(Script* owner) : ScriptCommand<Data::VehicleStartChase>(owner)
{
}

void VehicleStartChase::setup()
{
    Character* driver = static_cast<Character*>(script->findObject(driverName));
    if (!driver->isCurrentPlayer() && driver->target && driver->chasing) {
        script->findObject(vehicleName);
        driver->aiSetTarget(driver->target);
        driver->setProperty(96, 1);
        driver->setDriveRecklessly(true);
    }
}

IScriptCommand* VehicleStartChase::create(Script* owner)
{
    return new (scriptCommandsFile, 2443, 1) VehicleStartChase(owner);
}

VehicleStopChase::VehicleStopChase(Script* owner) : ScriptCommand<Data::VehicleStopChase>(owner)
{
}

void VehicleStopChase::setup()
{
    Vehicle* vehicle = static_cast<Vehicle*>(script->findObject(vehicleName));
    if (Character* driver = vehicle->driver)
        driver->avoidTraffic = false;
    vehicle->stopChase();
}

IScriptCommand* VehicleStopChase::create(Script* owner)
{
    return new (scriptCommandsFile, 2465, 1) VehicleStopChase(owner);
}

VehicleSetLock::VehicleSetLock(Script* owner) : ScriptCommand<Data::VehicleSetLock>(owner)
{
}

void VehicleSetLock::setup()
{
    if (locked) {
        Vehicle* vehicle = static_cast<Vehicle*>(script->findObject(vehicleName));
        ScriptManager::getInstance()->setLockedVehicle(vehicle);
    } else {
        ScriptManager::getInstance()->setLockedVehicle(0);
    }
}

void VehicleSetLock::revert()
{
    ScriptManager::getInstance()->setLockedVehicle(0);
}

IScriptCommand* VehicleSetLock::create(Script* owner)
{
    return new (scriptCommandsFile, 2486, 1) VehicleSetLock(owner);
}

VehicleBounce::VehicleBounce(Script* owner) : ScriptCommand<Data::VehicleBounce>(owner)
{
}

void VehicleBounce::setup()
{
    Vehicle* vehicle = static_cast<Vehicle*>(script->findObject(vehicleName));
    for (int i = 0; i < vehicle->getWheelCount(); ++i) {
        VehicleWheel* wheel = vehicle->getWheel(i);
        if (i < vehicle->getWheelCount() / 2)
            wheel->bounce = static_cast<float>(frontBounce);
        else
            wheel->bounce = static_cast<float>(rearBounce);
    }
}

IScriptCommand* VehicleBounce::create(Script* owner)
{
    return new (scriptCommandsFile, 2513, 1) VehicleBounce(owner);
}

CamDefault::CamDefault(Script* owner) : ScriptCommand<Data::CamDefault>(owner)
{
}

void CamDefault::setup()
{
    CameraManager::getInstance()->target = 0;
    Vehicle* vehicle = Player::s_player->getVehicle();
    if (vehicle && vehicle->isEnabled() && Player::s_player->isInAVehicle()) {
        if (GameObjectManager::isHelicopter(vehicle))
            CameraManager::getInstance()->enterMode(2, vehicle, 0.1f, 0);
        else
            CameraManager::getInstance()->enterMode(1, vehicle, 0.1f, 0);
        return;
    }
    CameraManager::getInstance()->enterMode(0, Player::s_player, blendTime / 1000.0f, 0);
}

void CamDefault::skip()
{
    CameraManager::getInstance()->target = 0;
    Vehicle* vehicle = Player::s_player->getVehicle();
    if (vehicle && vehicle->isEnabled() && Player::s_player->isInAVehicle()) {
        if (GameObjectManager::isHelicopter(vehicle))
            CameraManager::getInstance()->enterMode(2, vehicle, 0, 0);
        else
            CameraManager::getInstance()->enterMode(1, vehicle, 0, 0);
        return;
    }
    CameraManager::getInstance()->enterMode(0, Player::s_player, 0, 0);
}

IScriptCommand* CamDefault::create(Script* owner)
{
    return new (scriptCommandsFile, 2537, 1) CamDefault(owner);
}

CamSet::CamSet(Script* owner) : ScriptCommand<Data::CamSet>(owner)
{
}

void CamSet::setup()
{
    script->target = script->findObject(cameraName);
    CameraTarget* camera = static_cast<CameraTarget*>(script->target);
    LevelObject* target = script->findObject(targetName);
    CameraManager::getInstance()->target = camera;
    CameraManager::getInstance()->enterMode(3, target, blendTime / 1000.0f, 0);
}

void CamSet::skip()
{
    CameraTarget* camera = static_cast<CameraTarget*>(script->target);
    CameraManager::getInstance()->target = camera;
    CameraManager::getInstance()->enterMode(3, 0, 0.0f, 0);
}

IScriptCommand* CamSet::create(Script* owner)
{
    return new (scriptCommandsFile, 2587, 1) CamSet(owner);
}

CamToggleSniperScope::CamToggleSniperScope(Script* owner) : ScriptCommand<Data::CamToggleSniperScope>(owner)
{
}

void CamToggleSniperScope::setup()
{
    CHudManager::s_hudManager->toggleSnipingScope(enable);
}

IScriptCommand* CamToggleSniperScope::create(Script* owner)
{
    return new (scriptCommandsFile, 2614, 1) CamToggleSniperScope(owner);
}

ControlsSetLock::ControlsSetLock(Script* owner) : ScriptCommand<Data::ControlsSetLock>(owner)
{
}

void ControlsSetLock::setup()
{
    if (locked)
        Application::GetInstance()->controlManager->lock();
    else
        Application::GetInstance()->controlManager->unlock();
}

IScriptCommand* ControlsSetLock::create(Script* owner)
{
    return new (scriptCommandsFile, 2630, 1) ControlsSetLock(owner);
}

CineStart::CineStart(Script* owner) : ScriptCommand<Data::CineStart>(owner)
{
}

void CineStart::setup()
{
    ScriptManager::s_useSnipingTransition = useSnipingTransition;
}

bool CineStart::canStartCinematic()
{
    if (!Player::s_player->getProperty(36))
        return false;
    if (Application::GetInstance()->controlManager->isInTransition())
        return false;
    return MenuManager::getInstance()->activeMenu == 0;
}

bool CineStart::update(int elapsed)
{
    bool started = false;
    if (canStartCinematic()) {
        checkVehicleForQuickFix();
        ScriptManager::getInstance()->setState(ScriptManager::STATE_STARTING);
        script->cinematicActive = true;
        started = true;
    }
    return started;
}

IScriptCommand* CineStart::create(Script* owner)
{
    return new (scriptCommandsFile, 2656, 1) CineStart(owner);
}

CineStop::CineStop(Script* owner) : ScriptCommand<Data::CineStop>(owner)
{
}

void CineStop::setup()
{
    if (ScriptManager::getInstance()->state == ScriptManager::STATE_PLAYING) {
        script->cinematicActive = false;
        ScriptManager::getInstance()->setState(ScriptManager::STATE_STOPPING);
    }
}

void CineStop::skip()
{
    ScriptManager::getInstance()->setState(ScriptManager::STATE_STOPPING);
    ScriptManager::getInstance()->setState(ScriptManager::STATE_NONE);
}

bool CineStop::update(int elapsed)
{
    return ScriptManager::getInstance()->state == ScriptManager::STATE_NONE;
}

IScriptCommand* CineStop::create(Script* owner)
{
    return new (scriptCommandsFile, 2706, 1) CineStop(owner);
}

CineFadeIn::CineFadeIn(Script* owner) : ScriptCommand<Data::CineFadeIn>(owner)
{
}

void CineFadeIn::setup()
{
}

void CineFadeIn::skip()
{
    init();
}

void CineFadeIn::init()
{
    if (!ScriptManager::getInstance()->isInCinematic() && !StateMachine::s_isInMainMenu) {
        Application::GetInstance()->controlManager->unlock();
        CHudManager::s_hudManager->show();
    }
    ScriptManager::s_fadeTime = -999;
    ScriptManager::s_fadeIntensity = -999;
    StoryManager::getInstance()->missionResumeFadeOut();
}

bool CineFadeIn::update(int elapsed)
{
    if (duration > 0) {
        if (ScriptManager::s_fadeTime == -999) {
            Application::GetInstance()->controlManager->lock();
            ScriptManager::s_fadeIntensity = 255;
            ScriptManager::s_fadeTime = duration;
            return false;
        }
        if (ScriptManager::s_fadeTime > 0) {
            Application::GetInstance()->controlManager->lock();
            ScriptManager::s_fadeTime -= elapsed;
            ScriptManager::s_fadeIntensity = ScriptManager::s_fadeTime * 255 / duration;
            return false;
        }
        if (!ScriptManager::getInstance()->isInCinematic())
            Application::GetInstance()->controlManager->unlock();
        ScriptManager::s_fadeTime = -999;
        ScriptManager::s_fadeIntensity = -999;
        StoryManager::getInstance()->missionResumeFadeOut();
        return true;
    }
    init();
    return true;
}

IScriptCommand* CineFadeIn::create(Script* owner)
{
    return new (scriptCommandsFile, 2734, 1) CineFadeIn(owner);
}

CineFadeOut::CineFadeOut(Script* owner) : ScriptCommand<Data::CineFadeOut>(owner)
{
}

void CineFadeOut::setup()
{
    CHudManager::s_hudManager->hide();
}

void CineFadeOut::skip()
{
    init();
}

void CineFadeOut::init()
{
    if (!ScriptManager::getInstance()->isInCinematic())
        Application::GetInstance()->controlManager->unlock();
    ScriptManager::s_fadeIntensity = 255;
    ScriptManager::s_fadeTime = -999;
    StoryManager::getInstance()->missionSkipFadeOut();
}

bool CineFadeOut::update(int elapsed)
{
    if (duration <= 0) {
        init();
        return true;
    }
    if (ScriptManager::s_fadeIntensity == -999) {
        Application::GetInstance()->controlManager->lock();
        ScriptManager::s_fadeIntensity = 0;
        ScriptManager::s_fadeTime = duration;
        return false;
    }
    if (ScriptManager::s_fadeTime > 0) {
        Application::GetInstance()->controlManager->lock();
        ScriptManager::s_fadeTime -= elapsed;
        ScriptManager::s_fadeIntensity =
            (ScriptManager::s_fadeTime - ScriptManager::s_fadeTime * 256) / duration + 255;
        return false;
    }
    if (!ScriptManager::getInstance()->isInCinematic() && !StateMachine::s_isInMainMenu) {
        Application::GetInstance()->controlManager->unlock();
        CHudManager::s_hudManager->show();
    }
    ScriptManager::s_fadeIntensity = 255;
    ScriptManager::s_fadeTime = -999;
    StoryManager::getInstance()->missionSkipFadeOut();
    return true;
}

IScriptCommand* CineFadeOut::create(Script* owner)
{
    return new (scriptCommandsFile, 2807, 1) CineFadeOut(owner);
}

CineExplosion::CineExplosion(Script* owner) : ScriptCommand<Data::CineExplosion>(owner)
{
}

void CineExplosion::setup()
{
    LevelObject* object = script->findObject(objectName);
    Vector3 position = object->GetPosition();
    Vector3 scale(1.0f, 1.0f, 1.0f);
    Explosion::drawExplosion(1, position, scale);
    SoundManager::getInstance()->fireAndForget(286, 0, false, 0);
}

IScriptCommand* CineExplosion::create(Script* owner)
{
    return new (scriptCommandsFile, 2882, 1) CineExplosion(owner);
}

Dialog::Dialog(Script* owner) : ScriptCommand<Data::Dialog>(owner), soundId(-1), channel(-1), soundDone(true)
{
}

void Dialog::setup()
{
    end();
    ScriptManager* manager = ScriptManager::getInstance();
    MenuManager* menu = MenuManager::getInstance();
    Character* speaker = 0;
    int nameID = -1;
    if (speakerName[0]) {
        speaker = static_cast<Character*>(script->findObject(speakerName));
        nameID = speaker->getNameStrID();
    }
    script->target = speaker;
    manager->setCurrentDialog(reinterpret_cast< ::IScriptCommand*>(this));
    int height = -1;
    menu->setText(MenuManager::TEXT_DIALOG, text, &height);
    manager->setAnimBarsDown(ECinematics_hud::ANIM_DOWN);
    manager->setAnimBarsUp(ECinematics_hud::ANIM_UP);
    MenuManager::eText nameText = MenuManager::TEXT_DIALOG_NAME;
    if (320 - height < menu->dialogLimit) {
        manager->setAnimBarsDown(ECinematics_hud::ANIM_DOWN_HIGH);
        manager->setAnimBarsUp(ECinematics_hud::ANIM_UP_HIGH);
        nameText = MenuManager::TEXT_DIALOG_NAME_HIGH;
    }
    menu->setText(nameText, nameID, 0);
    menu->showDialogArrow();
    displayTime = duration;
    computeTextTime(text);
    soundTime = 0;
    soundId = ScriptManager::getInstance()->getDialogSound(text);
    soundDone = soundId < 0;
    currentScriptSound = soundId;
    currentScriptSoundCompleted = false;
    if (speaker) {
        ScriptManager::getInstance()->removeRandomAnimation(speaker);
        if (animation != -1 && !(speaker->stateFlags & 1) && !speaker->isInAVehicle()) {
            if (animationDelay != 0)
                ScriptManager::getInstance()->addRandomAnimation(speaker, animation, -animationDelay);
            else
                speaker->setAnimation2(animation, 1.0f, false, 7, 300, 0);
        }
    }
    if (soundId >= 0)
        channel = SoundManager::getInstance()->playEx(soundId, 0, false, 1.0f, 0, false, 1.0f,
                                                      endSoundCallback);
    listening = false;
}

void Dialog::skip()
{
    end();
    MenuManager* menu = MenuManager::getInstance();
    menu->setText(MenuManager::TEXT_DIALOG, -1, 0);
    menu->hideDialogArrow();
}

bool Dialog::update(int elapsed)
{
    Character* speaker = static_cast<Character*>(script->target);
    Application::GetInstance();
    AnimationManager::getInstance();
    ScriptManager* manager = ScriptManager::getInstance();
    MenuManager* menu = MenuManager::getInstance();
    soundTime -= elapsed;
    displayTime -= elapsed;
    textTime -= elapsed;
    if (manager->screenPressed && manager->canSkipDialog()) {
        end();
        manager->setCanSkipDialog(false);
    }
    int index = animation >= 0
        ? AnimationManager::getInstance()->getAnimation(speaker->animator, animation)
        : -1;
    int done = animationDelay;
    if (speaker) {
        if (index >= 0 && done == 0) {
            bool sub = !AnimationManager::isSubAnimation(index);
            bool current = speaker->animator.isCurrentAnimation(animation, sub);
            bool ended = speaker->animator.isAnimationEnded(sub);
            animationDelay = current && ended;
        }
        if (done == 0 && !listening)
            setListenAnimation();
    }
    bool finished = ((currentScriptSoundCompleted || currentScriptSound == -1) && textTime <= 0
                     && displayTime <= 0)
        || manager->screenPressed;
    if (finished) {
        manager->setAnimBarsDown(ECinematics_hud::ANIM_DOWN);
        manager->setAnimBarsUp(ECinematics_hud::ANIM_UP);
        displayTime = -1;
        menu->setText(MenuManager::TEXT_DIALOG, -1, 0);
        menu->hideDialogArrow();
        MenuManager::getInstance()->setText(MenuManager::TEXT_DIALOG_NAME, -1, 0);
        MenuManager::getInstance()->setText(MenuManager::TEXT_DIALOG_NAME_HIGH, -1, 0);
        if (!listening)
            setListenAnimation();
        return true;
    }
    return false;
}

void Dialog::soundCompleted(int time)
{
    soundTime = time;
    soundDone = true;
}

void Dialog::computeTextTime(int textID)
{
    textTime = strlen(Application::GetInstance()->strings->getString(textID)) * 50;
}

void Dialog::endSoundCallback()
{
    Dialog* dialog = ScriptManager::getInstance()->getCurrentDialog();
    dialog->soundTime = static_cast<int>(static_cast<float>(-dialog->soundTime) * 0.1f);
    dialog->soundCompleted(dialog->soundTime);
}

void Dialog::setListenAnimation()
{
    Character* listener = static_cast<Character*>(script->target);
    if (!listener || listening)
        return;
    if (listener->stateFlags & 1)
        return;
    if (listener->isInAVehicle())
        return;
    ScriptManager::getInstance()->removeRandomAnimation(listener);
    if (listenAnimation != -1) {
        if (listenDelay != 0)
            ScriptManager::getInstance()->addRandomAnimation(listener, listenAnimation, -listenDelay);
        else
            listener->setAnimation2(listenAnimation, 1.0f, false, 7, 300, 0);
    }
    listening = true;
}

void Dialog::end()
{
    if (!soundDone && soundId >= 0
        && SoundManager::getInstance()->isSoundPlaying(soundId, channel)) {
        SoundManager::getInstance()->stop(soundId, channel, 0.0f);
    }
    soundDone = true;
    displayTime = -1;
    soundTime = -1;
    textTime = -1;
    channel = -1;
    soundId = -1;
    MenuManager::getInstance()->setText(MenuManager::TEXT_DIALOG_NAME, -1, 0);
    MenuManager::getInstance()->setText(MenuManager::TEXT_DIALOG_NAME_HIGH, -1, 0);
}

IScriptCommand* Dialog::create(Script* owner)
{
    return new (scriptCommandsFile, 2898, 1) Dialog(owner);
}

GameSave::GameSave(Script* owner) : ScriptCommand<Data::GameSave>(owner)
{
}

void GameSave::setup()
{
    SaveGame save;
    save.MiniSaveSave(script, StoryManager::getInstance()->mission);
}

IScriptCommand* GameSave::create(Script* owner)
{
    return new (scriptCommandsFile, 3120, 1) GameSave(owner);
}

HudHighlight::HudHighlight(Script* owner) : ScriptCommand<Data::HudHighlight>(owner)
{
}

void HudHighlight::setup()
{
}

void HudHighlight::skip()
{
}

bool HudHighlight::update(int elapsed)
{
    if (StoryManager::getInstance()->flags & 1)
        CHudManager::s_hudManager->blink(element);
    return true;
}

IScriptCommand* HudHighlight::create(Script* owner)
{
    return new (scriptCommandsFile, 3138, 1) HudHighlight(owner);
}

ItemPlace::ItemPlace(Script* owner) : ScriptCommand<Data::ItemPlace>(owner)
{
}

void ItemPlace::setup()
{
    LevelObject* object = script->findObject(objectName);
    Item::place(item, object->GetPosition());
}

void ItemPlace::revert()
{
    Item::removeAllPlacedItems();
}

IScriptCommand* ItemPlace::create(Script* owner)
{
    return new (scriptCommandsFile, 3168, 1) ItemPlace(owner);
}

ItemRemoveAll::ItemRemoveAll(Script* owner) : ScriptCommand<Data::ItemRemoveAll>(owner)
{
}

void ItemRemoveAll::setup()
{
    Item::removeAllPlacedItems();
}

IScriptCommand* ItemRemoveAll::create(Script* owner)
{
    return new (scriptCommandsFile, 3187, 1) ItemRemoveAll(owner);
}

FactionStatus::FactionStatus(Script* owner) : ScriptCommand<Data::FactionStatus>(owner)
{
}

void FactionStatus::setup()
{
    FactionsManager::getInstance()->setFactionStatus(faction, status);
}

void FactionStatus::revert()
{
    FactionsManager::getInstance()->setFactionStatus(faction, true);
}

IScriptCommand* FactionStatus::create(Script* owner)
{
    return new (scriptCommandsFile, 3203, 1) FactionStatus(owner);
}

MissionStart::MissionStart(Script* owner) : ScriptCommand<Data::MissionStart>(owner)
{
}

void MissionStart::setup()
{
    SaveGame save;
    save.MiniSaveErase();
    ScriptManager::getInstance()->missionScript = script;
    if (Player::s_player->getVehicle() && CHudManager::s_hudManager->radio->playing)
        SoundManager::getInstance()->stopRadio();
    checkVehicleForQuickFix();
    Player::switchPlayer(Player::s_defaultPlayer);
    MenuManager::getInstance()->forceCloseTutorial();
    ScriptManager::getInstance()->missionStarted = 1;
    GS3DStuff::streamingInit();
}

void MissionStart::skip()
{
    StoryManager::getInstance()->missionStart(mission, 0, true);
    ScriptManager::getInstance()->freezeRunningScripts(script, Player::CONTEXT_ANY, -1);
}

bool MissionStart::update(int elapsed)
{
    int state = StoryManager::getInstance()->mission->getState();
    switch (state) {
    case 0: {
        StoryManager* story = StoryManager::getInstance();
        int id = mission;
        int checkpoint = -(ScriptManager::getInstance()->areBlockingCommandsSkipped() == 0);
        story->missionStart(id, checkpoint, false);
        ScriptManager::getInstance()->freezeRunningScripts(script, Player::CONTEXT_ANY, -1);
        return false;
    }
    case 3:
    case 4:
        ScriptManager::getInstance()->WaitForStreaming(true);
        return true;
    }
    return false;
}

int MissionStart::getMissionID()
{
    return mission;
}

IScriptCommand* MissionStart::create(Script* owner)
{
    return new (scriptCommandsFile, 3224, 1) MissionStart(owner);
}

MissionStop::MissionStop(Script* owner) : ScriptCommand<Data::MissionStop>(owner)
{
}

void MissionStop::setup()
{
    StoryManager::getInstance()->missionStop();
    ScriptManager::getInstance()->setSaveOnScriptEnd(script);
    ScriptManager::getInstance()->unlockFrozenScripts();
    SaveGame save;
    save.MiniSaveErase();
    ScriptManager::getInstance()->missionScript = 0;
}

IScriptCommand* MissionStop::create(Script* owner)
{
    return new (scriptCommandsFile, 3286, 1) MissionStop(owner);
}

MissionObjective::MissionObjective(Script* owner) : ScriptCommand<Data::MissionObjective>(owner)
{
}

void MissionObjective::setup()
{
    StoryManager::getInstance()->missionObjective(objective, false);
}

IScriptCommand* MissionObjective::create(Script* owner)
{
    return new (scriptCommandsFile, 3304, 1) MissionObjective(owner);
}

MissionChapterEndAchievement::MissionChapterEndAchievement(Script* owner) : ScriptCommand<Data::MissionChapterEndAchievement>(owner)
{
}

void MissionChapterEndAchievement::setup()
{
    AchievementManager::s_achievementManager->recordEndChapter(getChapterID());
}

int MissionChapterEndAchievement::getChapterID()
{
    return chapterID;
}

IScriptCommand* MissionChapterEndAchievement::create(Script* owner)
{
    return new (scriptCommandsFile, 3317, 1) MissionChapterEndAchievement(owner);
}

MissionStoreID::MissionStoreID(Script* owner) : ScriptCommand<Data::MissionStoreID>(owner)
{
}

void MissionStoreID::setup()
{
}

void MissionStoreID::skip()
{
}

int MissionStoreID::getMissionID()
{
    return missionID;
}

IScriptCommand* MissionStoreID::create(Script* owner)
{
    return new (scriptCommandsFile, 3335, 1) MissionStoreID(owner);
}

ObjectDisable::ObjectDisable(Script* owner) : ScriptCommand<Data::ObjectDisable>(owner)
{
}

void ObjectDisable::setup()
{
    script->target = script->findObject(objectName);
    script->target->disable();
}

void ObjectDisable::revert()
{
    script->findObject(objectName)->enable();
}

IScriptCommand* ObjectDisable::create(Script* owner)
{
    return new (scriptCommandsFile, 3359, 1) ObjectDisable(owner);
}

ObjectEnable::ObjectEnable(Script* owner) : ScriptCommand<Data::ObjectEnable>(owner)
{
}

void ObjectEnable::setup()
{
    LevelObject* object = script->findObject(objectName);
    script->target = object;
    LevelObject* reference = script->findObject(referenceName);
    if (object->isEnabled() && (object->flags & 0x800))
        object->disable();
    object->flags &= ~0x800;
    object->enable();
    object->SetRotation(reference->GetRotation());
    object->SetPosition(reference->GetPosition());
    object->physics->Init(reference->GetMatID(), reference->GetTriID(), object->GetPosition());
    if (GameObjectManager::isCharacter(object) && static_cast<Character*>(object)->guardRadius > 0.0f)
        static_cast<Character*>(object)->setGuardZone(reference->GetPosition(), reference->GetRotation());
    if (GameObjectManager::isCharacter(object))
        static_cast<Character*>(object)->guarding = guard;
}

void ObjectEnable::revert()
{
    LevelObject* object = script->findObject(objectName);
    if (GameObjectManager::isVehicle(object) && !object->isDead()
        && object == Player::s_player->getVehicle() && Player::s_player->isInAVehicle()) {
        object->flags |= 0x800;
        return;
    }
    object->disable();
    if (GameObjectManager::isCharacter(object))
        static_cast<Character*>(object)->guarding = false;
}

IScriptCommand* ObjectEnable::create(Script* owner)
{
    return new (scriptCommandsFile, 3381, 1) ObjectEnable(owner);
}

ObjectMoveTo::ObjectMoveTo(Script* owner) : ScriptCommand<Data::ObjectMoveTo>(owner)
{
}

void ObjectMoveTo::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(objectName));
    script->target = actor;
    LevelObject* destination = script->findObject(targetName);
    if (GameObjectManager::isCharacter(actor)) {
        if (GameObjectManager::isVehicle(destination) && destination == actor->getVehicle()) {
            actor->aiSetDestination(0);
            return;
        }
        actor->reparentToWorld();
        actor->leaveCover();
        actor->physics->ResetPlaneGrounds();
        if (actor->getVehicle())
            actor->moveOutOfVehicle(true);
        actor->vehicleEntryState = 0;
    }
    if (LevelObject::s_type[actor->typeIndex] == 8 && GameObjectManager::isVehicle(destination)) {
        actor->moveToVehicle(static_cast<Vehicle*>(destination));
    } else {
        Vector3 from = actor->GetPosition();
        Vector3 to = destination->GetPosition();
        from.Z = to.Z = 0.0f;
        double distance = sqrt((from - to).getLengthSQ());
        if (GameObjectManager::isCharacter(actor) && static_cast<float>(distance) <= 20.0f
            && !actor->isInAVehicle() && !actor->isDead()) {
            Vector3 front = destination->GetFront();
            actor->setTurnDirection(Vector3(-front.X, -front.Y, -front.Z));
            actor->startTurn(8.0f);
        } else {
            if (GameObjectManager::isCharacter(actor) && actor->isCurrentPlayer()
                && static_cast<Player*>(actor)->vehicle)
                actor->parkVehicle(destination->GetPosition(), false);
            static_cast<LevelObject*>(actor)->moveTo(destination);
        }
    }
    actor->aiSetDestination(0);
    if (actor->isPlayer() && actor->getWeapon()->getWeaponType() == 4) {
        actor->setWeapon(1);
        WeaponManager::s_weaponManager->lockWeapon(4, *Player::s_player->getWeaponInfos());
    }
}

void ObjectMoveTo::skip()
{
    LevelObject* object = script->findObject(objectName);
    if (object && GameObjectManager::isCharacter(object)) {
        Character* character = static_cast<Character*>(object);
        if (!character->turning)
            return;
        character->setAnimation2(83, 1.0f, false, 6, 125, 0);
        character->resetTurning(true);
    }
}

IScriptCommand* ObjectMoveTo::create(Script* owner)
{
    return new (scriptCommandsFile, 3449, 1) ObjectMoveTo(owner);
}

ObjectRelease::ObjectRelease(Script* owner) : ScriptCommand<Data::ObjectRelease>(owner)
{
}

void ObjectRelease::setup()
{
    script->target = script->findObject(objectName);
    script->target->flags |= 0x800;
}

IScriptCommand* ObjectRelease::create(Script* owner)
{
    return new (scriptCommandsFile, 3542, 1) ObjectRelease(owner);
}

ObjectSetBehavior::ObjectSetBehavior(Script* owner) : ScriptCommand<Data::ObjectSetBehavior>(owner)
{
}

void ObjectSetBehavior::setup()
{
    LevelObject* object = script->findObject(objectName);
    AIController* controller;
    if (GameObjectManager::isCharacter(object)) {
        controller = static_cast<Character*>(object)->getAIController();
    } else {
        if (!GameObjectManager::isVehicle(object))
            return;
        Character* driver = static_cast<Vehicle*>(object)->driver;
        if (!driver)
            return;
        controller = driver->getAIController();
    }
    if (controller) {
        previous = controller->getBehavior();
        controller->setBehavior(BehaviorManager::getInstance()->getBehavior(behavior));
    }
}

void ObjectSetBehavior::revert()
{
    LevelObject* object = script->findObject(objectName);
    AIController* controller = 0;
    if (GameObjectManager::isCharacter(object)) {
        controller = static_cast<Character*>(object)->getAIController();
    } else if (GameObjectManager::isVehicle(object)) {
        Character* driver = static_cast<Vehicle*>(object)->driver;
        if (driver)
            controller = driver->getAIController();
    }
    if (controller)
        controller->setBehavior(previous);
}

IScriptCommand* ObjectSetBehavior::create(Script* owner)
{
    return new (scriptCommandsFile, 3559, 1) ObjectSetBehavior(owner);
}

ObjectSetProperty::ObjectSetProperty(Script* owner) : ScriptCommand<Data::ObjectSetProperty>(owner)
{
}

void ObjectSetProperty::setup()
{
    script->target->setProperty(property, value);
}

IScriptCommand* ObjectSetProperty::create(Script* owner)
{
    return new (scriptCommandsFile, 3615, 1) ObjectSetProperty(owner);
}

ObjectStop::ObjectStop(Script* owner) : ScriptCommand<Data::ObjectStop>(owner)
{
}

void ObjectStop::setup()
{
    script->findObject(objectName)->Stop();
}

IScriptCommand* ObjectStop::create(Script* owner)
{
    return new (scriptCommandsFile, 3627, 1) ObjectStop(owner);
}

ObjectSetRandomDestination::ObjectSetRandomDestination(Script* owner) : ScriptCommand<Data::ObjectSetRandomDestination>(owner)
{
}

void ObjectSetRandomDestination::setup()
{
    LevelObject* object = script->findObject(objectName);
    if (LevelObject::s_type[object->typeIndex] == LevelObject::TYPE_CHARACTER
        && !static_cast<Character*>(object)->avoidTraffic)
        static_cast<Character*>(object)->setRandomDestination();
}

IScriptCommand* ObjectSetRandomDestination::create(Script* owner)
{
    return new (scriptCommandsFile, 3639, 1) ObjectSetRandomDestination(owner);
}

ObjectSetNearestWaterEdgeDestination::ObjectSetNearestWaterEdgeDestination(Script* owner) : ScriptCommand<Data::ObjectSetNearestWaterEdgeDestination>(owner)
{
}

void ObjectSetNearestWaterEdgeDestination::setup()
{
    LevelObject* object = script->findObject(objectName);
    if (LevelObject::s_type[object->typeIndex] != LevelObject::TYPE_CHARACTER)
        return;
    static int materials[5] = {
        PhysicAttributes::MATERIAL_TYPE_ROAD,
        PhysicAttributes::MATERIAL_TYPE_SIDEWALK,
        PhysicAttributes::MATERIAL_TYPE_PARK,
        PhysicAttributes::MATERIAL_TYPE_BUILDING_BASE,
        PhysicAttributes::MATERIAL_TYPE_INTERSECTION,
    };
    Vector3 best;
    float bestDistance = -1.0f;
    for (int i = 0; i < 5; i++) {
        unsigned short found;
        Vector3 destination;
        destination = PhysicAttributes::GetRandomDestination(materials[i], found, object->GetPosition(),
                                                             0.0f, 0.0f);
        float distance = (destination - object->GetPosition()).getLengthSQ();
        if (bestDistance == -1.0f || bestDistance > distance) {
            best = destination;
            bestDistance = distance;
        }
    }
    static_cast<Character*>(object)->setDestination(best, 100);
}

IScriptCommand* ObjectSetNearestWaterEdgeDestination::create(Script* owner)
{
    return new (scriptCommandsFile, 3662, 1) ObjectSetNearestWaterEdgeDestination(owner);
}

ObjectToEscape::ObjectToEscape(Script* owner) : ScriptCommand<Data::ObjectToEscape>(owner)
{
}

void ObjectToEscape::setup()
{
    LevelObject* object = script->findObject(objectName);
    if (highlight && !object->isHiddenFromHud()) {
        if (LevelObject::s_type[object->typeIndex] == LevelObject::TYPE_CHARACTER) {
            object->showHighlight(2);
            if (Vehicle* vehicle = static_cast<Character*>(object)->getVehicle()) {
                if (vehicle->canShowHighlight())
                    vehicle->showHighlight(2);
            }
        } else {
            object->showHighlight(2);
        }
        CHudManager::displayOnMinimap(object, true, true);
    }
    StoryManager::getInstance()->addEscapeTarget(object, distance);
}

void ObjectToEscape::revert()
{
    LevelObject* object = script->findObject(objectName);
    if (highlight) {
        object->showHighlight(-1);
        CHudManager::displayOnMinimap(object, false, true);
    }
    StoryManager::getInstance()->removeEscapeTarget(object);
}

IScriptCommand* ObjectToEscape::create(Script* owner)
{
    return new (scriptCommandsFile, 3706, 1) ObjectToEscape(owner);
}

ObjectToProtect::ObjectToProtect(Script* owner) : ScriptCommand<Data::ObjectToProtect>(owner)
{
}

void ObjectToProtect::setup()
{
    LevelObject* object = script->findObject(objectName);
    StoryManager::getInstance()->addProtectTarget(object, distance);
}

void ObjectToProtect::revert()
{
    LevelObject* object = script->findObject(objectName);
    StoryManager::getInstance()->removeProtectTarget(object);
}

IScriptCommand* ObjectToProtect::create(Script* owner)
{
    return new (scriptCommandsFile, 3748, 1) ObjectToProtect(owner);
}

ObjectEnableCollisions::ObjectEnableCollisions(Script* owner) : ScriptCommand<Data::ObjectEnableCollisions>(owner)
{
}

void ObjectEnableCollisions::setup()
{
    LevelObject* object = script->findObject(objectName);
    if (GameObjectManager::isCharacter(object))
        static_cast<Character*>(object)->resetCollisions();
}

IScriptCommand* ObjectEnableCollisions::create(Script* owner)
{
    return new (scriptCommandsFile, 3771, 1) ObjectEnableCollisions(owner);
}

ObjectDisableCollisions::ObjectDisableCollisions(Script* owner) : ScriptCommand<Data::ObjectDisableCollisions>(owner)
{
}

void ObjectDisableCollisions::setup()
{
    LevelObject* object = script->findObject(objectName);
    if (GameObjectManager::isCharacter(object))
        static_cast<Character*>(object)->removeCollisions();
}

IScriptCommand* ObjectDisableCollisions::create(Script* owner)
{
    return new (scriptCommandsFile, 3790, 1) ObjectDisableCollisions(owner);
}

ObjectApplyDamage::ObjectApplyDamage(Script* owner) : ScriptCommand<Data::ObjectApplyDamage>(owner)
{
}

void ObjectApplyDamage::setup()
{
    script->findObject(objectName)->applyDamage(amount, damageType, 0);
}

IScriptCommand* ObjectApplyDamage::create(Script* owner)
{
    return new (scriptCommandsFile, 3809, 1) ObjectApplyDamage(owner);
}

ObjectSetPath::ObjectSetPath(Script* owner) : ScriptCommand<Data::ObjectSetPath>(owner)
{
}

void ObjectSetPath::setup()
{
    LevelObject* object = script->findObject(objectName);
    const Path* path = reinterpret_cast<const Path*>(script->findObject(pathName));
    follower = 0;
    Character* driver;
    if (GameObjectManager::isCharacter(object)) {
        driver = static_cast<Character*>(object);
        follower = driver;
    } else if (GameObjectManager::isVehicle(object)) {
        Vehicle* vehicle = static_cast<Vehicle*>(object);
        driver = vehicle->driver;
        if (!driver)
            driver = GameObjectManager::s_gom->spawnNPCInVehicle(vehicle, -1);
        vehicle->setSpeed();
        driver->setTaggedVehicle(vehicle);
    }
    if (path)
        driver->setFollowPath(path, loop, 0);
    else
        driver->clearFollowPath();
    driver->aiSetDestination(0);
}

void ObjectSetPath::skip()
{
    LevelObject* object = script->findObject(objectName);
    if (object && GameObjectManager::isCharacter(object)
        && static_cast<Character*>(object)->isCurrentPlayer()) {
        static_cast<Character*>(object)->clearFollowPath();
        object->aiSetDestination(0);
    }
}

void ObjectSetPath::revert()
{
    if (follower) {
        follower->clearFollowPath();
        follower->aiSetDestination(0);
    }
}

IScriptCommand* ObjectSetPath::create(Script* owner)
{
    return new (scriptCommandsFile, 3824, 1) ObjectSetPath(owner);
}

ObjectPlaySFX::ObjectPlaySFX(Script* owner) : ScriptCommand<Data::ObjectPlaySFX>(owner)
{
}

void ObjectPlaySFX::setup()
{
    script->findObject(objectName)->playSFX(sound);
}

IScriptCommand* ObjectPlaySFX::create(Script* owner)
{
    return new (scriptCommandsFile, 3893, 1) ObjectPlaySFX(owner);
}

ObjectPlayVFX::ObjectPlayVFX(Script* owner) : ScriptCommand<Data::ObjectPlayVFX>(owner)
{
}

void ObjectPlayVFX::setup()
{
    LevelObject* object = script->findObject(objectName);
    if (GameObjectManager::isCharacter(object))
        static_cast<Character*>(object)->shout(effect);
    else
        object->playSFX(effect);
}

IScriptCommand* ObjectPlayVFX::create(Script* owner)
{
    return new (scriptCommandsFile, 3908, 1) ObjectPlayVFX(owner);
}

PlayerSwitch::PlayerSwitch(Script* owner) : ScriptCommand<Data::PlayerSwitch>(owner)
{
}

void PlayerSwitch::setup()
{
    Player::switchPlayer(static_cast<Player*>(script->findObject(playerName)));
}

IScriptCommand* PlayerSwitch::create(Script* owner)
{
    return new (scriptCommandsFile, 3930, 1) PlayerSwitch(owner);
}

PlayerWaitForTargetInSniperSight::PlayerWaitForTargetInSniperSight(Script* owner) : ScriptCommand<Data::PlayerWaitForTargetInSniperSight>(owner)
{
}

void PlayerWaitForTargetInSniperSight::setup()
{
    target = script->findObject(targetName);
    target->showHighlight(0);
    CHudManager::displayOnMinimap(target, true, true);
}

bool PlayerWaitForTargetInSniperSight::update(int elapsed)
{
    if (target != Player::s_player->getTargetInSniperScope())
        return false;
    target->showHighlight(-1);
    CHudManager::displayOnMinimap(target, false, true);
    return true;
}

void PlayerWaitForTargetInSniperSight::revert()
{
    target->showHighlight(-1);
    CHudManager::displayOnMinimap(target, false, true);
}

IScriptCommand* PlayerWaitForTargetInSniperSight::create(Script* owner)
{
    return new (scriptCommandsFile, 3944, 1) PlayerWaitForTargetInSniperSight(owner);
}

PlayerStorePosition::PlayerStorePosition(Script* owner) : ScriptCommand<Data::PlayerStorePosition>(owner)
{
}

void PlayerStorePosition::setup()
{
    Player::s_player->storePosition();
}

IScriptCommand* PlayerStorePosition::create(Script* owner)
{
    return new (scriptCommandsFile, 3976, 1) PlayerStorePosition(owner);
}

PlayerRestorePosition::PlayerRestorePosition(Script* owner) : ScriptCommand<Data::PlayerRestorePosition>(owner)
{
}

void PlayerRestorePosition::setup()
{
    Player::s_player->restorePosition();
}

IScriptCommand* PlayerRestorePosition::create(Script* owner)
{
    return new (scriptCommandsFile, 3988, 1) PlayerRestorePosition(owner);
}

PropAttach::PropAttach(Script* owner) : ScriptCommand<Data::PropAttach>(owner)
{
}

void PropAttach::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    const Prop* attached = ScriptManager::getInstance()->getProp(prop);
    if (prop >= 0)
        actor->attachProp(attached);
    else
        actor->detachProp();
}

void PropAttach::revert()
{
    static_cast<Character*>(script->findObject(actorName))->detachProp();
}

IScriptCommand* PropAttach::create(Script* owner)
{
    return new (scriptCommandsFile, 4000, 1) PropAttach(owner);
}

ScriptAssign::ScriptAssign(Script* owner) : ScriptCommand<Data::ScriptAssign>(owner)
{
}

void ScriptAssign::setup()
{
    LevelObject* object = script->findObject(objectName);
    if (strcmp(role, subjectRole) == 0) {
        script->target = object;
        return;
    }
    LevelObject* subject = script->target;
    if (!subject)
        return;
    if (strcmp(role, sourceRole) == 0) {
        subject->aiSetSource(object);
    } else if (strcmp(role, destinationRole) == 0) {
        if (strcmp(objectName, coverRole) == 0) {
            if (GameObjectManager::isCharacter(subject)) {
                Character* character = static_cast<Character*>(subject);
                character->setDestination(character->getCoverDestination(), 31);
            }
        } else {
            subject->aiSetDestination(object);
        }
    } else if (strcmp(role, guardZoneRole) == 0) {
        subject->aiSetDestination(object);
    } else if (strcmp(role, coverRole) == 0) {
        if (GameObjectManager::isCharacter(subject)) {
            Character* character = static_cast<Character*>(subject);
            character->setDestination(character->getCoverDestination(), 31);
        }
    } else if (strcmp(role, "Target") == 0) {
        subject->aiSetTarget(object);
    } else if (strcmp(role, attackTargetRole) == 0) {
        if (GameObjectManager::isCharacter(subject))
            static_cast<Character*>(subject)->target = object;
    } else if (strcmp(role, vehicleRole) == 0) {
        if (GameObjectManager::isCharacter(object))
            subject->aiSetVehicle(static_cast<Character*>(object)->getVehicle());
        else
            subject->aiSetVehicle(object);
    }
}

IScriptCommand* ScriptAssign::create(Script* owner)
{
    return new (scriptCommandsFile, 4028, 1) ScriptAssign(owner);
}

ScriptLock::ScriptLock(Script* owner) : ScriptCommand<Data::ScriptLock>(owner)
{
}

void ScriptLock::setup()
{
    ScriptManager::getInstance()->getScript(scriptID, Script::TYPE_MISSION)->lock();
}

IScriptCommand* ScriptLock::create(Script* owner)
{
    return new (scriptCommandsFile, 4102, 1) ScriptLock(owner);
}

ScriptPlay::ScriptPlay(Script* owner) : ScriptCommand<Data::ScriptPlay>(owner)
{
}

void ScriptPlay::setup()
{
    script->playScript(scriptID);
}

IScriptCommand* ScriptPlay::create(Script* owner)
{
    return new (scriptCommandsFile, 4116, 1) ScriptPlay(owner);
}

ScriptRewindStop::ScriptRewindStop(Script* owner) : ScriptCommand<Data::ScriptRewindStop>(owner)
{
}

void ScriptRewindStop::setup()
{
    if (StoryManager::getInstance()->mission->getState() != 4) {
        SaveGame save;
        if (save.MiniSaveExists())
            save.MiniSaveLoad();
    }
}

IScriptCommand* ScriptRewindStop::create(Script* owner)
{
    return new (scriptCommandsFile, 4128, 1) ScriptRewindStop(owner);
}

ScriptUnlock::ScriptUnlock(Script* owner) : ScriptCommand<Data::ScriptUnlock>(owner)
{
}

void ScriptUnlock::setup()
{
    ScriptManager::getInstance()->getScript(scriptID, Script::TYPE_MISSION)->run();
}

IScriptCommand* ScriptUnlock::create(Script* owner)
{
    return new (scriptCommandsFile, 4147, 1) ScriptUnlock(owner);
}

StorySetWanted::StorySetWanted(Script* owner) : ScriptCommand<Data::StorySetWanted>(owner)
{
}

void StorySetWanted::setup()
{
    WantedLevelManager::getInstance()->forceWantedLevel(level);
}

IScriptCommand* StorySetWanted::create(Script* owner)
{
    return new (scriptCommandsFile, 4161, 1) StorySetWanted(owner);
}

StoryRaiseWanted::StoryRaiseWanted(Script* owner) : ScriptCommand<Data::StoryRaiseWanted>(owner)
{
}

void StoryRaiseWanted::setup()
{
    WantedLevelManager* manager = WantedLevelManager::getInstance();
    if (level > manager->level)
        manager->forceWantedLevel(level);
}

IScriptCommand* StoryRaiseWanted::create(Script* owner)
{
    return new (scriptCommandsFile, 4174, 1) StoryRaiseWanted(owner);
}

StoryDropWanted::StoryDropWanted(Script* owner) : ScriptCommand<Data::StoryDropWanted>(owner)
{
}

void StoryDropWanted::setup()
{
    WantedLevelManager* manager = WantedLevelManager::getInstance();
    if (level < manager->level)
        manager->forceWantedLevel(level);
}

IScriptCommand* StoryDropWanted::create(Script* owner)
{
    return new (scriptCommandsFile, 4191, 1) StoryDropWanted(owner);
}

StoryWaitWantedLevel::StoryWaitWantedLevel(Script* owner) : ScriptCommand<Data::StoryWaitWantedLevel>(owner)
{
}

void StoryWaitWantedLevel::setup()
{
}

bool StoryWaitWantedLevel::update(int elapsed)
{
    if (atLeast) {
        const int current = WantedLevelManager::getInstance()->level;
        return current >= level;
    }
    const int current = WantedLevelManager::getInstance()->level;
    return level >= current;
}

IScriptCommand* StoryWaitWantedLevel::create(Script* owner)
{
    return new (scriptCommandsFile, 4208, 1) StoryWaitWantedLevel(owner);
}

StoryLockWantedLevel::StoryLockWantedLevel(Script* owner) : ScriptCommand<Data::StoryLockWantedLevel>(owner)
{
}

void StoryLockWantedLevel::setup()
{
    ScriptManager::getInstance()->lockWantedLevel(minimum, maximum, locked);
}

void StoryLockWantedLevel::revert()
{
    ScriptManager::getInstance()->lockWantedLevel(minimum, maximum, false);
}

IScriptCommand* StoryLockWantedLevel::create(Script* owner)
{
    return new (scriptCommandsFile, 4232, 1) StoryLockWantedLevel(owner);
}

StoryRemAllFail::StoryRemAllFail(Script* owner) : ScriptCommand<Data::StoryRemAllFail>(owner)
{
}

void StoryRemAllFail::setup()
{
    StoryManager::getInstance()->clearFailConditions();
}

IScriptCommand* StoryRemAllFail::create(Script* owner)
{
    return new (scriptCommandsFile, 4249, 1) StoryRemAllFail(owner);
}

StoryTimer::StoryTimer(Script* owner) : ScriptCommand<Data::StoryTimer>(owner)
{
}

void StoryTimer::setup()
{
    remaining = duration;
    Mission* mission = StoryManager::getInstance()->mission;
    mission->registerCondition(new (scriptCommandsFile, 4272, 1) MissionConditionBeQuick(remaining));
}

IScriptCommand* StoryTimer::create(Script* owner)
{
    return new (scriptCommandsFile, 4262, 1) StoryTimer(owner);
}

StoryWaitEscape::StoryWaitEscape(Script* owner) : ScriptCommand<Data::StoryWaitEscape>(owner)
{
}

void StoryWaitEscape::setup()
{
}

bool StoryWaitEscape::hasEscapedFrom(const LevelObject& object, int distance) const
{
    Player* player = Player::s_player;
    Vector3 position;
    if (player->isInAVehicle())
        position = player->getVehicle()->GetPosition();
    else
        position = player->GetPosition();
    Vector3 offset = position - object.GetPosition();
    if (GameObjectManager::isVehicle(&object)) {
        if (static_cast<const Vehicle&>(object).sunk)
            return true;
        return static_cast<float>(distance * distance) < offset.getLengthSQ();
    }
    return object.isDead() || static_cast<float>(distance * distance) < offset.getLengthSQ();
}

bool StoryWaitEscape::update(int elapsed)
{
    bool escaped = true;
    for (EscapeEntry* it = StoryManager::getInstance()->getEscapeList().begin(),
                    * end = StoryManager::getInstance()->getEscapeList().end();
         it != end; ++it) {
        LevelObject* object = it->object;
        if (!hasEscapedFrom(*object, it->distance)) {
            escaped = false;
        } else if (object->isDead() && object->isHiddenFromHud()) {
            object->showHighlight(-1);
            CHudManager::displayOnMinimap(object, false, true);
        }
    }
    if (escaped)
        clean();
    return escaped;
}

void StoryWaitEscape::clean()
{
    for (EscapeEntry* it = StoryManager::getInstance()->getEscapeList().begin(),
                    * end = StoryManager::getInstance()->getEscapeList().end();
         it != end; ++it) {
        LevelObject* object = it->object;
        object->showHighlight(-1);
        CHudManager::displayOnMinimap(object, false, true);
    }
    StoryManager::getInstance()->clearEscapeList();
}

IScriptCommand* StoryWaitEscape::create(Script* owner)
{
    return new (scriptCommandsFile, 4276, 1) StoryWaitEscape(owner);
}

StoryWait::StoryWait(Script* owner) : ScriptCommand<Data::StoryWait>(owner)
{
}

void StoryWait::setup()
{
    remaining = -1;
}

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

IScriptCommand* StoryWait::create(Script* owner)
{
    return new (scriptCommandsFile, 4389, 1) StoryWait(owner);
}

StoryWaitBeaten::StoryWaitBeaten(Script* owner) : ScriptCommand<Data::StoryWaitBeaten>(owner)
{
}

void StoryWaitBeaten::setup()
{
    addTarget(targetName1);
    addTarget(targetName2);
    addTarget(targetName3);
    addTarget(targetName4);
    addTarget(targetName5);
}

bool StoryWaitBeaten::update(int elapsed)
{
    StoryManager* story = StoryManager::getInstance();
    story->updateHitList(false);
    return story->getNumHitTargets() == 0;
}

void StoryWaitBeaten::addTarget(const char* name)
{
    if (*reinterpret_cast<const signed char*>(name)) {
        LevelObject* object = script->findObject(name);
        StoryManager::getInstance()->addHitTarget(object);
        if (LevelObject::s_type[object->typeIndex] == LevelObject::TYPE_CHARACTER)
            static_cast<NPC*>(object)->tagForKill(true);
        else if (GameObjectManager::isVehicle(object))
            static_cast<Vehicle*>(object)->tagForKill(true);
    }
}

IScriptCommand* StoryWaitBeaten::create(Script* owner)
{
    return new (scriptCommandsFile, 4419, 1) StoryWaitBeaten(owner);
}

StoryWaitCheckpoint::StoryWaitCheckpoint(Script* owner) : ScriptCommand<Data::StoryWaitCheckpoint>(owner)
{
}

void StoryWaitCheckpoint::setup()
{
    script->target = script->findObject(checkpointName);
    script->target->enable();
    if (checkpoint >= 0)
        static_cast<Character*>(script->target)->checkpoint = checkpoint;
}

void StoryWaitCheckpoint::skip()
{
    LevelObject* object = script->target;
    if (object->isEnabled())
        object->disable();
    Player::s_player->teleportTo(object);
    ScriptManager::getInstance()->objectiveText = -1;
    CHudManager::displayOnMinimap(object, false, true);
}

inline bool isType(const LevelObject* object, LevelObject::Type type)
{
    return LevelObject::s_type[object->typeIndex] == type;
}

// Inferred from the block order: the constructors below start behind the label of an inlined base constructor, so
// their calls do not count for the branch estimates.
struct CheckpointNotice {
    CheckpointNotice() {}
};

// Shows the checkpoint on the minimap. The constructor ends the block, so the message test after it stays one test.
struct CheckpointMarker : CheckpointNotice {
    CheckpointMarker(LevelObject* object, bool visible, bool blink)
    {
        CHudManager::displayOnMinimap(object, visible, blink);
    }
};

// Inferred: as int comparisons the two flags are joined in one condition, which expand splits into two jumps again.
static inline bool isSet(int first, int second)
{
    return first != 0 && second != 0;
}

enum { CHECKPOINT_MISSED, CHECKPOINT_REACHED, CHECKPOINT_REFUSED };

// Whether the player may use the checkpoint now; `text` gets the message for a refusal. Inferred: a separate
// function that is inlined after the branches are estimated, which retail's block order shows. `levelChecked` tells
// whether the wanted-level check was reached.
static int canReachCheckpoint(Checkpoint* checkpoint, int metatype, bool inside, const bool& completes, int& text,
                              bool& levelChecked)
{
    bool complete = completes;
    bool allowed = true;
    switch (metatype) {
    case 44:
        allowed = Player::s_player->isInAVehicle();
        if (!allowed && inside) {
            text = 12314;
            return CHECKPOINT_REFUSED;
        }
        break;
    case 57:
        allowed = !Player::s_player->isInAVehicle();
        if (!allowed && inside) {
            text = 12315;
            return CHECKPOINT_REFUSED;
        }
        break;
    }
    if (!inside || !allowed) {
        text = -1;
        return CHECKPOINT_MISSED;
    }
    if (Player::s_player->hurdling || Player::s_player->climbing)
        return CHECKPOINT_MISSED;
    if (!complete)
        return CHECKPOINT_REACHED;
    levelChecked = true;
    int minimum = checkpoint->minimumWantedLevel;
    int maximum = checkpoint->maximumWantedLevel;
    int level = WantedLevelManager::getInstance()->level;
    const bool inRange = (maximum == -1 || maximum >= level) && (minimum == -1 || minimum <= level);
    if (!inRange)
        text = minimum > level ? 12313 : maximum < level ? 12312 : -1;
    return inRange;
}

// Returns whether the player reached the checkpoint. With `complete` set, reaching it also
// completes the objective; otherwise the caller decides what happens.
bool UpdateCheckpoint(Checkpoint* checkpoint, bool complete)
{
    LevelObject* object = Player::s_player;
    if (Player::s_player->isInAVehicle())
        object = Player::s_player->getVehicle();
    float distance = (object->GetPosition() - checkpoint->GetPosition()).getLength();
    bool result = false;
    if (!isType(checkpoint, LevelObject::TYPE_SHOP)) {
        int text = -1;
        int metatype = checkpoint->GetMetatype();
        bool inside = checkpoint->radius > distance;
        bool levelChecked = false;
        if (canReachCheckpoint(checkpoint, metatype, inside, complete, text, levelChecked) == CHECKPOINT_REACHED) {
            if (!complete) {
                CHudManager::displayOnMinimap(checkpoint, true, true);
                return true;
            }
            CHudManager::displayOnMinimap(checkpoint, false, true);
            const int stopsPlayer = checkpoint->stopsPlayer;
            if (stopsPlayer > 0)
                Player::s_player->Stop();
            if (!isType(checkpoint, LevelObject::TYPE_SHOP) && !isType(checkpoint, LevelObject::TYPE_CHECKPOINT))
                checkpoint->disable();
            ScriptManager::getInstance()->message(-1);
            result = true;
        } else {
            // Inferred from the code, not from any name or string: retail has the minimap call and the message test
            // twice, once for a failed wanted-level check and once for the other refusals. The optimizer joins the
            // two copies only after register allocation.
            if (levelChecked) {
                CheckpointMarker marker(checkpoint, true, true);
                if (text == -1)
                    goto done;
            } else {
                CheckpointMarker marker(checkpoint, true, true);
                if (text == -1)
                    goto done;
            }
            CheckpointNotice notice;
            ScriptManager::getInstance()->message(text);
        }
    done:;
    } else {
        Shop* shop = static_cast<Shop*>(checkpoint);
        shop->unlock();
        result = shop->triggered();
    }
    if (isSet(result, complete)) {
        ScriptManager::getInstance()->objectiveText = -1;
        Player::s_player->unknown710 = 0;
        Player::s_player->unknown700 = 0;
    }
    return result;
}

bool StoryWaitCheckpoint::update(int elapsed)
{
    return UpdateCheckpoint(reinterpret_cast<Checkpoint*>(script->target), true);
}

void StoryWaitCheckpoint::revert()
{
    if (LevelObject::s_type[script->findObject(checkpointName)->typeIndex] != LevelObject::TYPE_CHECKPOINT) {
        LevelObject* object = script->findObject(checkpointName);
        object->disable();
        CHudManager::displayOnMinimap(object, false, true);
    }
}

void StoryWaitCheckpoint::suspend()
{
    LevelObject* object = script->findObject(checkpointName);
    CHudManager::displayOnMinimap(object, false, true);
    object->disable();
}

void StoryWaitCheckpoint::resume()
{
    LevelObject* object = script->findObject(checkpointName);
    CHudManager::displayOnMinimap(object, true, true);
    object->enable();
}

const char* StoryWaitCheckpoint::getCheckpointName() const
{
    return checkpointName;
}

IScriptCommand* StoryWaitCheckpoint::create(Script* owner)
{
    return new (scriptCommandsFile, 4462, 1) StoryWaitCheckpoint(owner);
}

StoryWaitCheckpointVehicle::StoryWaitCheckpointVehicle(Script* owner) : ScriptCommand<Data::StoryWaitCheckpointVehicle>(owner)
{
}

void StoryWaitCheckpointVehicle::setup()
{
    script->target = script->findObject(checkpointName);
    script->target->enable();
}

bool StoryWaitCheckpointVehicle::update(int elapsed)
{
    Checkpoint* checkpoint = reinterpret_cast<Checkpoint*>(script->target);
    unsigned int length = strlen(vehicleName);
    Vehicle* vehicle = Player::s_player->getVehicle();
    bool rightVehicle;
    if (!vehicle)
        rightVehicle = false;
    else if (length <= 1)
        rightVehicle = true;
    else if (!vehicle->name)
        rightVehicle = false;
    else
        rightVehicle = strcmp(vehicle->name, vehicleName) == 0;

    if (UpdateCheckpoint(checkpoint, false)) {
        if (rightVehicle) {
            UpdateCheckpoint(checkpoint, true);
            return true;
        }
        if (ScriptManager::getInstance()->objectiveText != wrongVehicleText) {
            StoryManager::getInstance()->missionObjective(wrongVehicleText, false);
            ScriptManager::getInstance()->objectiveText = wrongVehicleText;
        }
        return false;
    }
    if (vehicle) {
        if (ScriptManager::getInstance()->objectiveText != -1) {
            ScriptManager::getInstance()->objectiveText = -1;
            StoryManager::getInstance()->missionObjective(leaveVehicleText, false);
        }
        return false;
    }
    if (ScriptManager::getInstance()->objectiveText == -1) {
        ScriptManager* manager = ScriptManager::getInstance();
        manager->objectiveText = StoryManager::getInstance()->mission->getLastObjectiveText();
        StoryManager::getInstance()->missionObjective(enterVehicleText, false);
        return false;
    }
    if (ScriptManager::getInstance()->objectiveText == wrongVehicleText)
        ScriptManager::getInstance()->objectiveText = -1;
    return false;
}

void StoryWaitCheckpointVehicle::revert()
{
    if (LevelObject::s_type[script->findObject(checkpointName)->typeIndex] != LevelObject::TYPE_CHECKPOINT) {
        LevelObject* object = script->findObject(checkpointName);
        object->disable();
        CHudManager::displayOnMinimap(object, false, true);
    }
}

IScriptCommand* StoryWaitCheckpointVehicle::create(Script* owner)
{
    return new (scriptCommandsFile, 4630, 1) StoryWaitCheckpointVehicle(owner);
}

StoryWaitKilled::StoryWaitKilled(Script* owner) : ScriptCommand<Data::StoryWaitKilled>(owner)
{
}

void StoryWaitKilled::setup()
{
    addTarget(targetName1);
    addTarget(targetName2);
    addTarget(targetName3);
    addTarget(targetName4);
    addTarget(targetName5);
}

bool StoryWaitKilled::update(int elapsed)
{
    StoryManager* story = StoryManager::getInstance();
    story->updateHitList(true);
    return story->getNumHitTargets() == 0;
}

void StoryWaitKilled::revert()
{
    removeTarget(targetName1);
    removeTarget(targetName2);
    removeTarget(targetName3);
    removeTarget(targetName4);
    removeTarget(targetName5);
}

void StoryWaitKilled::addTarget(const char* name)
{
    if (*reinterpret_cast<const signed char*>(name)) {
        LevelObject* object = script->findObject(name);
        StoryManager::getInstance()->addHitTarget(object);
        if (LevelObject::s_type[object->typeIndex] == LevelObject::TYPE_CHARACTER)
            static_cast<NPC*>(object)->tagForKill(true);
        else if (GameObjectManager::isVehicle(object))
            static_cast<Vehicle*>(object)->tagForKill(true);
    }
}

void StoryWaitKilled::removeTarget(const char* name)
{
    if (*reinterpret_cast<const signed char*>(name)) {
        LevelObject* object = script->findObject(name);
        StoryManager::getInstance()->removeHitTarget(object);
        if (LevelObject::s_type[object->typeIndex] == LevelObject::TYPE_CHARACTER)
            static_cast<NPC*>(object)->tagForKill(false);
        else if (GameObjectManager::isVehicle(object))
            static_cast<Vehicle*>(object)->tagForKill(false);
    }
}

IScriptCommand* StoryWaitKilled::create(Script* owner)
{
    return new (scriptCommandsFile, 4714, 1) StoryWaitKilled(owner);
}

StoryWaitPhoto::StoryWaitPhoto(Script* owner) : ScriptCommand<Data::StoryWaitPhoto>(owner)
{
}

bool StoryWaitPhoto::update(int elapsed)
{
    Weapon* weapon = Player::s_player->getWeapon();
    timer -= elapsed;
    Character* object = static_cast<Character*>(script->target);
    if (!taken) {
        if (weapon && weapon->getWeaponType() == 15 && clip != weapon->getClip()) {
            timer = 2000;
            if (object->hasPhotoFlag(0x40000))
                MenuManager::getInstance()->setText(MenuManager::TEXT_PHOTO, 12386, 0);
            else if (object->hasPhotoFlag(0x20000))
                MenuManager::getInstance()->setText(MenuManager::TEXT_PHOTO, 12389, 0);
            else if (object->hasPhotoFlag(0x80000))
                MenuManager::getInstance()->setText(MenuManager::TEXT_PHOTO, 12387, 0);
            else if (object->hasPhotoFlag(0x100000))
                MenuManager::getInstance()->setText(MenuManager::TEXT_PHOTO, 12388, 0);
            else
                MenuManager::getInstance()->setText(MenuManager::TEXT_PHOTO, 12385, 0);
            clip = weapon->getClip();
        }
        if (object->hasPhotoFlag(0x10000)) {
            timer = 2000;
            MenuManager::getInstance()->setText(MenuManager::TEXT_PHOTO, 12384, 0);
            taken = true;
            end();
        }
    }
    if (timer > 0)
        return false;
    MenuManager::getInstance()->setText(MenuManager::TEXT_PHOTO, -1, 0);
    if (taken)
        return true;
    timer = 2000;
    return false;
}

void StoryWaitPhoto::setup()
{
    LevelObject* object = script->findObject(targetName);
    script->target = object;
    object->showHighlight(0);
    CHudManager::displayOnMinimap(object, true, true);
    clip = Player::s_player->getWeapon()->getClip();
    taken = false;
    timer = 2000;
}

void StoryWaitPhoto::revert()
{
    end();
}

void StoryWaitPhoto::end()
{
    LevelObject* object = script->findObject(targetName);
    object->showHighlight(-1);
    CHudManager::displayOnMinimap(object, false, true);
    MenuManager::getInstance()->setText(MenuManager::TEXT_PHOTO, -1, 0);
    if (Player::s_player->isInSnipingHUD()) {
        Application::GetInstance()->controlManager->exitSniping(true, false);
        CameraManager::getInstance()->enterMode(0, Player::s_player, 0, 0);
    }
}

IScriptCommand* StoryWaitPhoto::create(Script* owner)
{
    return new (scriptCommandsFile, 4781, 1) StoryWaitPhoto(owner);
}

StoryWaitStolen::StoryWaitStolen(Script* owner) : ScriptCommand<Data::StoryWaitStolen>(owner)
{
}

void StoryWaitStolen::setup()
{
    script->target = script->findObject(vehicleName);
}

void StoryWaitStolen::skip()
{
    CHudManager::displayOnMinimap(script->target, false, true);
}

bool StoryWaitStolen::update(int elapsed)
{
    LevelObject* target = script->target;
    if (Player::s_player->getVehicle() && Player::s_player->getVehicle()->name
        && strcmp(Player::s_player->getVehicle()->name, target->name) == 0) {
        target->showHighlight(-1);
        CHudManager::displayOnMinimap(target, false, true);
        return Player::s_player->isSeatedInVehicle();
    }
    target->showHighlight(1);
    CHudManager::displayOnMinimap(target, true, true);
    return false;
}

void StoryWaitStolen::revert()
{
    LevelObject* object = script->findObject(vehicleName);
    object->showHighlight(-1);
    CHudManager::displayOnMinimap(object, false, true);
}

IScriptCommand* StoryWaitStolen::create(Script* owner)
{
    return new (scriptCommandsFile, 4879, 1) StoryWaitStolen(owner);
}

SystemPlayMusic::SystemPlayMusic(Script* owner) : ScriptCommand<Data::SystemPlayMusic>(owner)
{
}

bool SystemPlayMusic::update(int elapsed)
{
    SoundManager* manager = SoundManager::getInstance();
    const bool looping = loop == 1;
    const int id = music;
    manager->scriptPlayback = true;
    manager->playEx(id, 0, looping, 1.0f, 0, true, 1.0f, 0);
    manager->scriptPlayback = false;
    return true;
}

void SystemPlayMusic::revert()
{
    SoundManager::getInstance()->stop(music, -1, 1000.0f);
}

IScriptCommand* SystemPlayMusic::create(Script* owner)
{
    return new (scriptCommandsFile, 4934, 1) SystemPlayMusic(owner);
}

SystemStopMusic::SystemStopMusic(Script* owner) : ScriptCommand<Data::SystemStopMusic>(owner)
{
}

bool SystemStopMusic::update(int elapsed)
{
    SoundManager::getInstance()->stop(music, -1, 1000.0f);
    return true;
}

IScriptCommand* SystemStopMusic::create(Script* owner)
{
    return new (scriptCommandsFile, 4958, 1) SystemStopMusic(owner);
}

SystemPlaySfx::SystemPlaySfx(Script* owner) : ScriptCommand<Data::SystemPlaySfx>(owner)
{
}

bool SystemPlaySfx::update(int elapsed)
{
    SoundManager* manager = SoundManager::getInstance();
    const int id = sound;
    manager->scriptPlayback = true;
    manager->playEx(id, 0, false, 1.0f, 0, true, 1.0f, 0);
    manager->scriptPlayback = false;
    return true;
}

void SystemPlaySfx::revert()
{
    SoundManager::getInstance()->stop(sound, -1, 500.0f);
}

IScriptCommand* SystemPlaySfx::create(Script* owner)
{
    return new (scriptCommandsFile, 4977, 1) SystemPlaySfx(owner);
}

SystemStopSfx::SystemStopSfx(Script* owner) : ScriptCommand<Data::SystemStopSfx>(owner)
{
}

bool SystemStopSfx::update(int elapsed)
{
    SoundManager::getInstance()->stop(sound, -1, 500.0f);
    return true;
}

IScriptCommand* SystemStopSfx::create(Script* owner)
{
    return new (scriptCommandsFile, 5002, 1) SystemStopSfx(owner);
}

SystemRandom::SystemRandom(Script* owner) : ScriptCommand<Data::SystemRandom>(owner)
{
}

void SystemRandom::setup()
{
    int value = lrand48();
    LevelObject* object = script->target;
    object->setProperty(property, value % (maximum - minimum) + minimum);
}

IScriptCommand* SystemRandom::create(Script* owner)
{
    return new (scriptCommandsFile, 5021, 1) SystemRandom(owner);
}

SystemRepeatRandom::SystemRepeatRandom(Script* owner) : ScriptCommand<Data::SystemRepeatRandom>(owner)
{
}

void SystemRepeatRandom::setup()
{
}

bool SystemRepeatRandom::update(int elapsed)
{
    timer -= elapsed * 10;
    if (timer <= 0) {
        int value = lrand48();
        LevelObject* object = script->target;
        object->setProperty(12, value % (maximum - minimum) + minimum);
        timer = interval;
    }
    return true;
}

IScriptCommand* SystemRepeatRandom::create(Script* owner)
{
    return new (scriptCommandsFile, 5034, 1) SystemRepeatRandom(owner);
}

SystemSpawnEnable::SystemSpawnEnable(Script* owner) : ScriptCommand<Data::SystemSpawnEnable>(owner)
{
}

void SystemSpawnEnable::setup()
{
    SpawnZone::EnableSpawns(enable);
}

IScriptCommand* SystemSpawnEnable::create(Script* owner)
{
    return new (scriptCommandsFile, 5062, 1) SystemSpawnEnable(owner);
}

SystemPreventSpawnInFrontOfVehicle::SystemPreventSpawnInFrontOfVehicle(Script* owner) : ScriptCommand<Data::SystemPreventSpawnInFrontOfVehicle>(owner)
{
}

void SystemPreventSpawnInFrontOfVehicle::setup()
{
    Vehicle* vehicle = static_cast<Vehicle*>(script->findObject(vehicleName));
    if (prevent)
        SpawnZone::SetChasedVehicle(vehicle);
    else
        SpawnZone::SetChasedVehicle(0);
}

void SystemPreventSpawnInFrontOfVehicle::revert()
{
    SpawnZone::SetChasedVehicle(0);
}

IScriptCommand* SystemPreventSpawnInFrontOfVehicle::create(Script* owner)
{
    return new (scriptCommandsFile, 5074, 1) SystemPreventSpawnInFrontOfVehicle(owner);
}

SystemWaitForStreaming::SystemWaitForStreaming(Script* owner) : ScriptCommand<Data::SystemWaitForStreaming>(owner)
{
}

int SystemWaitForStreaming::s_elapsed;
int SystemWaitForStreaming::s_numCollIter;

void SystemWaitForStreaming::setup()
{
    s_elapsed = 0;
    started = true;
    if (waitForStreaming)
        ScriptManager::getInstance()->WaitForStreaming(true);
}

void SystemWaitForStreaming::skip()
{
    if (s_numCollIter) {
        g_collisionIterations = s_numCollIter;
        s_numCollIter = 0;
    }
}

bool SystemWaitForStreaming::update(int elapsed)
{
    bool done;
    if (!started && GS3DStuff::IsAllStreamingDone()) {
        g_forceStreamingSleep = true;
        if (s_numCollIter) {
            g_collisionIterations = s_numCollIter;
            s_numCollIter = 0;
        }
        done = true;
        if (s_elapsed > 2999)
            ScriptManager::getInstance()->hideLoading();
    } else {
        g_forceStreamingSleep = false;
        if (!s_numCollIter) {
            s_numCollIter = g_collisionIterations;
            g_collisionIterations = 1500;
        }
        if (s_elapsed > 2999)
            ScriptManager::getInstance()->showLoading();
        else
            s_elapsed += elapsed;
        glf::Thread::Sleep(16);
        done = false;
    }
    started = false;
    return done;
}

IScriptCommand* SystemWaitForStreaming::create(Script* owner)
{
    return new (scriptCommandsFile, 5100, 1) SystemWaitForStreaming(owner);
}

SystemDebug::SystemDebug(Script* owner) : ScriptCommand<Data::SystemDebug>(owner)
{
}

void SystemDebug::setup()
{
}

IScriptCommand* SystemDebug::create(Script* owner)
{
    return new (scriptCommandsFile, 5173, 1) SystemDebug(owner);
}

RaceStart::RaceStart(Script* owner) : ScriptCommand<Data::RaceStart>(owner)
{
}

// The flag comes from an if/else with the running countdown first: that order of the arms decides
// which copy of the start test GCC keeps, and with it the register of `elapsed`.
bool RaceStart::update(int elapsed)
{
    SoundManager* sound = SoundManager::getInstance();
    MenuManager* menu = MenuManager::getInstance();
    const bool skipped = ScriptManager::getInstance()->areBlockingCommandsSkipped();
    bool started;
    if (!skipped && StoryManager::s_raceTimer > 0)
        started = false;
    else
        started = true;
    if (started) {
        sound->fireAndForget(104, 0, false, 0);
        Race* race = StoryManager::getInstance()->race;
        race->setPlayerPath(reinterpret_cast<const Path*>(script->target));
        race->go();
        menu->setText(MenuManager::TEXT_RACE_TIMER, 12603, 0);
        CHudManager* hud = CHudManager::s_hudManager;
        hud->show();
        StoryManager::s_raceTimer = 2000;
        hud->activateScreen();
        return true;
    }
    if (Player::s_player->isInAVehicle())
        Player::s_player->Stop();
    StoryManager::s_raceTimer -= elapsed;
    if (StoryManager::s_raceTimer < 0)
        StoryManager::s_raceTimer = 0;
    int seconds = (StoryManager::s_raceTimer + 1000) / 1000;
    if (StoryManager::s_raceTimeSeconds != seconds) {
        static char buffer[12];
        StoryManager::s_raceTimeSeconds = seconds;
        sprintf(buffer, secondsFormat, seconds);
        menu->setText(MenuManager::TEXT_RACE_TIMER, buffer, 0);
        sound->fireAndForget(102, 0, false, 0);
    }
    CHudManager::s_hudManager->deactivateScreen();
    return false;
}

void RaceStart::setup()
{
    script->target = script->findObject(pathName);
    StoryManager::s_raceTimer = 3000;
    StoryManager::getInstance()->race->setPlayerPath(reinterpret_cast<const Path*>(script->target));
    StoryManager::getInstance()->race->ready();
    WantedLevelManager* wanted = WantedLevelManager::getInstance();
    wanted->storeWantedLevel();
    wanted->resetWantedLevel();
    wanted->lock(0);
    StoryManager::getInstance()->missionObjective(12604, true);
}

void RaceStart::revert()
{
    StoryManager::getInstance()->race->reset();
}

IScriptCommand* RaceStart::create(Script* owner)
{
    return new (scriptCommandsFile, 5186, 1) RaceStart(owner);
}

RaceAddRival::RaceAddRival(Script* owner) : ScriptCommand<Data::RaceAddRival>(owner)
{
}

void RaceAddRival::setup()
{
    const Path* path = reinterpret_cast<const Path*>(script->findObject(pathName));
    Vehicle* vehicle = static_cast<Vehicle*>(script->findObject(vehicleName));
    Character* driver = vehicle->driver;
    if (!driver)
        driver = GameObjectManager::s_gom->spawnNPCInVehicle(vehicle, -1);
    StoryManager::getInstance()->race->addOpponent(driver, path, speed);
}

IScriptCommand* RaceAddRival::create(Script* owner)
{
    return new (scriptCommandsFile, 5263, 1) RaceAddRival(owner);
}

RaceWaitEnded::RaceWaitEnded(Script* owner) : ScriptCommand<Data::RaceWaitEnded>(owner)
{
}

void RaceWaitEnded::setup()
{
}

void RaceWaitEnded::skip()
{
    WantedLevelManager::getInstance()->unlock();
    WantedLevelManager::getInstance()->restoreWantedLevel();
}

bool RaceWaitEnded::update(int elapsed)
{
    Race* race = StoryManager::getInstance()->race;
    ScriptManager* manager = ScriptManager::getInstance();
    if (race->evaluate() && !manager->areBlockingCommandsSkipped()) {
        if (StoryManager::s_raceTimer < 0)
            MenuManager::getInstance()->setText(MenuManager::TEXT_RACE_TIMER, -1, 0);
        StoryManager::s_raceTimer -= elapsed;
        return false;
    }
    bool won = race->isPlayerWinner();
    MenuManager::getInstance()->setText(MenuManager::TEXT_RACE_TIMER, -1, 0);
    race->reset();
    if (!won) {
        StoryManager::getInstance()->missionFail();
    } else {
        WantedLevelManager::getInstance()->unlock();
        WantedLevelManager::getInstance()->restoreWantedLevel();
    }
    StoryManager::getInstance()->missionObjective(-1, true);
    return won;
}

IScriptCommand* RaceWaitEnded::create(Script* owner)
{
    return new (scriptCommandsFile, 5284, 1) RaceWaitEnded(owner);
}

TimeSet::TimeSet(Script* owner) : ScriptCommand<Data::TimeSet>(owner)
{
}

void TimeSet::setup()
{
    DayTime::s_dayTime.setTime(hour, 0);
}

IScriptCommand* TimeSet::create(Script* owner)
{
    return new (scriptCommandsFile, 5342, 1) TimeSet(owner);
}

TutorialHide::TutorialHide(Script* owner) : ScriptCommand<Data::TutorialHide>(owner)
{
}

void TutorialHide::setup()
{
    if (MenuManager::getInstance()->getDepth() > 0)
        MenuManager::getInstance()->closeTutorial();
}

IScriptCommand* TutorialHide::create(Script* owner)
{
    return new (scriptCommandsFile, 5358, 1) TutorialHide(owner);
}

TutorialPop::TutorialPop(Script* owner) : ScriptCommand<Data::TutorialPop>(owner)
{
}

void TutorialPop::setup()
{
    if (StoryManager::getInstance()->flags & 1) {
        MenuManager::getInstance()->setTutorialIds(first, second);
        StateMachine::getInstance()->pushState<GSBlockingTutorial>();
    }
}

IScriptCommand* TutorialPop::create(Script* owner)
{
    return new (scriptCommandsFile, 5374, 1) TutorialPop(owner);
}

TutorialShow::TutorialShow(Script* owner) : ScriptCommand<Data::TutorialShow>(owner)
{
}

void TutorialShow::setup()
{
    if (!(StoryManager::getInstance()->flags & 1))
        return;
    MenuManager* menu = MenuManager::getInstance();
    menu->setTutorialIds(first, second);
    if (menu->getState(tutorialMenu)->GetDepth() != 0)
        menu->popAll(true);
    MenuManager::getInstance()->showTutorial();
}

IScriptCommand* TutorialShow::create(Script* owner)
{
    return new (scriptCommandsFile, 5391, 1) TutorialShow(owner);
}

VarSet::VarSet(Script* owner) : ScriptCommand<Data::VarSet>(owner)
{
}

void VarSet::setup()
{
    ScriptManager::getInstance()->setVar(variable, value);
    SaveGame::s_missionInterLockID.push_back(variable);
    SaveGame::s_missionInterLockValue.push_back(value);
}

IScriptCommand* VarSet::create(Script* owner)
{
    return new (scriptCommandsFile, 5418, 1) VarSet(owner);
}

VarWait::VarWait(Script* owner) : ScriptCommand<Data::VarWait>(owner)
{
}

void VarWait::setup()
{
    for (int i = 0; i < SaveGame::s_missionInterLockID.size(); ++i)
        ScriptManager::getInstance()->setVar(SaveGame::s_missionInterLockID[i],
            SaveGame::s_missionInterLockValue[i]);
}

bool VarWait::update(int elapsed)
{
    int current = ScriptManager::getInstance()->variables[variable];
    return value == current;
}

void VarWait::setVariableId()
{
    ScriptManager::getInstance()->variables[variable] = value;
}

IScriptCommand* VarWait::create(Script* owner)
{
    return new (scriptCommandsFile, 5433, 1) VarWait(owner);
}

}
