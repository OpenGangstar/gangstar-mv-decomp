// Player.cpp: one source for the retail translation unit Player.cpp (STT_FILE #12779),
// verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the bodies of the former
// per-function units (PlayerCashAndStatus.cpp ... PlayerWeaponsAndDisable.cpp, the Player
// halves of CharacterPhysicTargetCar.cpp and CharacterVisibility.cpp, and the unintegrated
// legacy-b Player units) on one class view. Functions appear in retail address order.
// Not reconstructed here yet: the constructors, Update, debug,
// the context and weapon switches and the other open functions.
//
// Reconstructed from Miami retail assembly. The LevelObject and ISceneNode declarations
// follow the infra-got view used by VehicleDestructors.cpp, which adapts gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984; the WCH MIT notice is retained at
// src/game/world/WCH-LICENSE.txt. The Player bodies have no WCH counterpart and follow the
// Miami listing alone.
//
// Class view: one LevelObject (44 bytes, retail 52-slot vtable), one Character
// (LevelObject + unrecovered prefix data + the event-listener base at +0x3d0; its own
// slots 52..101 in retail order) and one Player (IMapTrackable primary + Character at
// +4; its primary slots in retail _ZTV6Player order). Offsets are those of the retail loads
// and stores; gaps are unobserved padding. Only consumed members are declared; no complete
// object size is claimed. ~Player, the key function, is defined here, so this file emits
// _ZTV6Player; it is declared as an uncredited data extra that justifies the four retail-WEAK
// inline selections (comdat_referrers).

extern "C" float sqrtf(float);
extern "C" int printf(const char* format, ...);
extern "C" void* memset(void* dest, int value, unsigned int size);
extern "C" double sqrt(double value);

extern bool gDebugTestRay;
extern bool g_tweakPlayerHealth;
extern int g_tweakedPlayerHealth;

// Tuning of the automatic cancelling of a map destination; the debug menu can change it.
int gAutoDestinationCancelTimer = 500;  // milliseconds
float gAutoDestinationCancelDot;
bool gAutoDestinationCancelDebug;

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);
void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int pool);
extern "C" void* memmove(void* destination, const void* source, unsigned int size);

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace glitch {
class IReferenceCounted {
public:
    bool drop() const;

private:
    int referenceCount;
};

namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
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
    vector3d<T> operator+(const vector3d<T>& other) const
    {
        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d<T> operator*(T scale) const { return vector3d<T>(X * scale, Y * scale, Z * scale); }
    T dotProduct(const vector3d<T>& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
    T getLength() const { return static_cast<T>(sqrt(static_cast<double>(X * X + Y * Y + Z * Z))); }
    vector3d<T>& normalize();

    T X, Y, Z;
};
template<class T> class CMatrix4 {
public:
    vector3d<T> getUp() const { return vector3d<T>(M[8], M[9], M[10]); }

    T M[16];
};
template<class T> class aabbox3d {
public:
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion& operator=(const quaternion& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }
    quaternion& fromAngleAxis(float angle, const vector3d<float>& axis);
    quaternion& rotationFromTo(const vector3d<float>& from, const vector3d<float>& to);
    quaternion operator*(const quaternion& other) const;
    vector3d<float> operator*(const vector3d<float>& vector) const;

    float X, Y, Z, W;
};
}
namespace video {
class IVideoDriver;

class SColor {
public:
    SColor(unsigned int a, unsigned int r, unsigned int g, unsigned int b)
    {
        this->b = b;
        this->g = g;
        this->r = r;
        this->a = a;
    }

    unsigned char b, g, r, a;
};
}
namespace io { class IAttributes; class SAttributeReadWriteOptions; }
namespace collada { class CColladaFactory; }
namespace scene {

// The retail virtual-base adjustment of drop() reads the vbase offset at vptr-12.
class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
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
    virtual void setVisible(bool);                                  // 18 (+0x48)
    virtual int getID() const;
    virtual void setID(int);
    virtual const char* getUID() const;
    virtual unsigned getScopeID() const;
    virtual void addChild(ISceneNode*);
    virtual bool removeChild(ISceneNode*);
    virtual void removeAll();
    virtual void remove();                                          // 26 (+0x68)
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
    virtual const core::quaternion& getRotation() const;            // 38 (+0x98)
    virtual void setRotation(const core::quaternion& rotation);     // 39 (+0x9c)
    virtual const core::vector3d<float>& getRelativePosition() const; // 40 (+0xa0)
    virtual void setPosition(const core::vector3d<float>& position); // 41 (+0xa4)

    bool isVisible() const { return (nodeFlags & 1) != 0; }

    unsigned char unobserved4[0x11c - 4];
    unsigned int nodeFlags;                                         // +0x11c, bit 0 = visible
};

}
}

typedef glitch::core::vector3d<float> Vector3;

// ---------------------------------------------------------------------------
// Physics.

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void SetZero() { x = 0.0f; y = 0.0f; }
    void Set(float x_, float y_) { x = x_; y = y_; }
    float Length() const { return sqrtf(x * x + y * y); }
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
    unsigned short groupIndex;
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
    unsigned char unobserved0[8];
    b2Shape* m_next;                                // +0x08
    unsigned char unobservedc[0x22 - 0xc];
    b2FilterData m_filter;                          // +0x22
};

class b2Body {
public:
    void SetLinearVelocity(const b2Vec2& velocity) { linearVelocity = velocity; }
    const b2Vec2& GetLinearVelocity() const { return linearVelocity; }
    void SetAngularVelocity(float velocity) { angularVelocity = velocity; }
    void* CreateShape(b2ShapeDef* def);
    void SetMassFromShapes();
    void SetMass(const b2MassData* massData);
    const b2Vec2& GetLocalCenter() const { return localCenter; }
    float GetInertia() const { return inertia; }

    unsigned char unobserved0[0x1c];
    b2Vec2 localCenter;                             // +0x1c
    unsigned char unobserved24[0x40 - 0x24];
    b2Vec2 linearVelocity;                          // +0x40
    float angularVelocity;                          // +0x48
    unsigned char unobserved4c[0x64 - 0x4c];
    b2Shape* m_shapeList;                           // +0x64
    unsigned char unobserved68[0x7c - 0x68];
    float inertia;                                  // +0x7c
    unsigned char unobserved80[0x90 - 0x80];
    void* userData;                                 // +0x90
};

class b2World {
public:
    b2Body* CreateBody(const b2BodyDef* def);
    void DestroyBody(b2Body* body);
    void Refilter(b2Shape* shape);
};

class LevelObject;

class Box2DUserInfo {
public:
    Box2DUserInfo(LevelObject* owner, float a, float b, float c, float d, bool sensor, void* data,
                  float e, float f);
    ~Box2DUserInfo();
    static void Free(void* storage);

    unsigned char unobserved0[36];
};

class PhysicAttributes {
public:
    PhysicAttributes(int type, b2Body* body, bool dynamic);
    ~PhysicAttributes();
    void Init(unsigned short matID, unsigned short triID, const Vector3& position);
    void ResetPlaneGrounds();
    static Vector3 GetRandomDestination(unsigned short matID, unsigned short& triID, const Vector3& around,
                                        float minDistance, float maxDistance);
    float GetHeight(const Vector3& position, float height, int layer, bool water);

    static b2World* s_world;
    static const unsigned short MATERIAL_TYPE_SIDEWALK;
    static const int MATERIAL_TYPE_DEATH_WATER;

    int index;
    unsigned char unobserved4[0x30 - 4];
    const unsigned short* material;                 // +0x30
    unsigned char unobserved34[88 - 0x34];
};

// ---------------------------------------------------------------------------
// Game data and managers (partial interfaces).

// Shared header statics; their dynamic initialisation is the TU's static initializer. Retail keeps
// them and their tables in the plain .bss and .rodata sections, one block with shared anchors each,
// so they are placed there explicitly; the rest of the file is built with -fdata-sections.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf __attribute__((section(".bss")))(0.5f, 0.5f, 0.5f);
}
}

// Shared header statics of gameloft::ai: the vehicle state transition tables.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] __attribute__((section(".rodata"))) = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] __attribute__((section(".rodata"))) = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] __attribute__((section(".rodata"))) = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle __attribute__((section(".bss")))(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle __attribute__((section(".bss")))(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle __attribute__((section(".bss")))(scripted_vehicle_trans, 18);

}
}

class LevelObject;
class Character;
class Vehicle;
class Player;
class Weapon;
class WeaponInfos;
class IEvent;
class EventManager;

template<class T> class GameAllocator {
public:
    // Written out in the source: the inlined constructor ends the basic block.
    GameAllocator() {}
    T* allocate(unsigned int count, unsigned int& allocated)
    {
        T* result = static_cast<T*>(CustomAlloc(count * sizeof(T)));
        allocated = count;
        return result;
    }
    void deallocate(T* pointer, unsigned int) { CustomFree(pointer, 0); }
};

// STLport 5.1 vector excerpts.
namespace std {
struct __true_type {};

template<class T> inline const T& (max)(const T& a, const T& b) { return a < b ? b : a; }

template<class T> inline T* __ucopy_trivial(const T* first, const T* last, T* result)
{
    const unsigned int count = reinterpret_cast<const char*>(last) - reinterpret_cast<const char*>(first);
    return count == 0 ? result
        : reinterpret_cast<T*>(static_cast<char*>(memmove(result, first, count)) + count);
}

template<class T, class A> class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }

    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int n) { return start[n]; }
    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            _M_insert_overflow(finish, value, __true_type(), 1, true);
        }
    }
    void _M_insert_overflow(T* position, const T& value, const __true_type&, unsigned int fillLength,
                            bool atEnd);

    T* start;
    T* finish;
    T* endOfStorage;
};

// Growth of a vector of trivial elements. At the unit's inline limit it is too large for the early
// inliner, so GCC still sees a call when it estimates the branches of push_back.
template<class T, class A>
void vector<T, A>::_M_insert_overflow(T* position, const T& value, const __true_type&,
                                      unsigned int fillLength, bool atEnd)
{
    const unsigned int oldSize = size();
    unsigned int length = oldSize + (max)(oldSize, fillLength);
    T* newStart = A().allocate(length, length);
    T* newFinish = __ucopy_trivial(start, position, newStart);
    for (unsigned int n = fillLength; n > 0; --n, ++newFinish)
        *newFinish = value;
    if (!atEnd)
        newFinish = __ucopy_trivial(position, finish, newFinish);
    A().deallocate(start, endOfStorage - start);
    start = newStart;
    finish = newFinish;
    endOfStorage = newStart + length;
}
} // namespace std

namespace Data {
struct AnimationSet {
    AnimationSet& operator=(const AnimationSet& other);
    int unknown0;
};
}

namespace Structs {
struct GameObjectBasic {
    unsigned char unobserved0[0x44];
};
struct Player : GameObjectBasic {
    int animationSet;                               // +0x44
    int unknown48;
    int unknown4c;                                  // +0x4c
    unsigned char unobserved50[0x58 - 0x50];
    int unknown58;                                  // +0x58
    int unknown5c;
    int unknown60;
    int unknown64;
    int unknown68;
    int unknown6c;                                  // +0x6c
};
}

class AnimationManager {
public:
    struct Clip;

    static AnimationManager* getInstance();
    const Data::AnimationSet& getAnimationSet(int id) const;
    void* getCombatAnimList(Character& character, const Weapon& weapon) const;
};

typedef bool (*AnimationEndCallback)(Character*, AnimationManager::Clip);

class CharacterSFXManager {
public:
    static CharacterSFXManager* getInstance();
    int getSoundSet(const char* name) const;
};

class Behavior;

class BehaviorManager {
public:
    static Behavior* NOPATH;
    static Behavior* PLAYER;
};

class AIController {
public:
    void setBehavior(const Behavior* behavior);
};

class CharacterAnimator {
public:
    struct AnimationInfo {
        AnimationInfo() : unknown0(0), unknown4(0), node(0), unknown14(0), unknown18(0) {}

        int unknown0;
        int unknown4;
        glitch::scene::ISceneNode* node;            // +0x08
        int unobservedc[2];
        int unknown14;
        int unknown18;
    };

    bool isCurrentMainAnimation(int animation) const;
    bool isCurrentSubAnimation(int animation) const;
    bool updateAnimation(int time);

    Data::AnimationSet animationSet;                // +0x00
};

class Weapon {
public:
    void hide();
    void show();
    int getWeaponType() const;
    int getRangeSQ() const;
    bool isMelee() const;
    Character* getTargetPointedByWeapon(Character* owner);

    unsigned char unobserved0[0x8c];
    glitch::scene::ISceneNode* sceneNode;           // +0x8c
};

class WeaponManager {
public:
    bool hasUnlockedGun(WeaponInfos& infos);
    Weapon* getCurrentWeapon(WeaponInfos& infos) const;
    void showWeaponSelector(WeaponInfos& infos);
    bool isWeaponUsableFromVehicle(Character& character, Weapon* weapon);
    int getBestUnlockedMeleeWeapon(WeaponInfos& infos);
    int getBestUnlockedWeapon(WeaponInfos& infos);
    WeaponInfos* getWeaponInfos();
    void releaseWeaponInfos(WeaponInfos* infos) const;
    void unlimitedAmmo(WeaponInfos& infos, bool enable);
    void swapWeapon(Character& character, int index, WeaponInfos& infos);
    int nextWeapon(Character& character, WeaponInfos& infos, int direction);
    void lockWeapon(int index, WeaponInfos& infos);

    // Const, though WeaponManager.cpp initializes it at run time: retail code keeps the loaded
    // pointer in a stack slot across calls instead of in a callee-saved register, which GCC
    // does only when the memory it was loaded from is read-only.
    static WeaponManager* const s_weaponManager;
};

struct HudWidget {
    unsigned char unobserved0[0x60];
    bool visible;                                   // +0x60
};

struct HudButton {
    unsigned char unobserved0[0x74];
    unsigned int flags;                             // +0x74
};

struct HudSpeedometer {
    unsigned char unobserved0[0x64];
    union {
        Vehicle* vehicle;                           // +0x64
        Character* owner;
    };
};

class HudScreen {
public:
    bool isInsideScreenInnerZone(LevelObject* object) const;
    bool isInsideScreenOuterZone(LevelObject* object) const;
};

class CHudManager {
public:
    void pokeArmorBar(bool);
    void pokeHealthBar(bool critical);
    void addCash(int);
    void subCash(int);
    void activateScreen();
    void deactivateScreen();
    void setHUDWeapon(Weapon* weapon);
    void hide();
    void showCash(bool visible);
    bool isInSniperHud() const;
    bool isInCameraHud() const;
    bool isInDriveHud() const;
    bool isInFlyHud() const;
    void hideSprint(bool);
    void showSprint();
    bool isNearShop() const;
    void nearShop();
    void notNearShop();

    static CHudManager* const s_hudManager;

    unsigned char unobserved0[0x74];
    HudWidget* radio;                               // +0x74
    HudButton* radioButton;                         // +0x78
    unsigned char unobserved7c[0x90 - 0x7c];
    HudScreen* screen;                              // +0x90
    unsigned char unobserved94[0x9c - 0x94];
    HudSpeedometer* speedometer;                    // +0x9c
};

class AchievementManager {
public:
    void recordCashSpent(int);
    void recordJump(int);
    void recordDrift(int);
    void recordAllCar(int car);
    void recordCarStolen(int car);
    void recordDistanceOnFoot();
    void recordDistanceByCarBike();
    void recordDistanceByChopper();
    void recordDistanceByBoat();
    void recordWantedLevel(int level);
    void recordTimeInCover(int minutes);

    static AchievementManager* const s_achievementManager;
};

class CControlManager {
public:
    void lock();
    void exitSniping(bool animate, bool instant);
    void enterVehicle(Character* character, Vehicle* vehicle, bool animate);
    void exitVehicle(bool animate);
    void unlock();
    void resetToPlayer();
    bool isInTransition();
    bool isLocked() const;
    void update();
};

class ITimer {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual unsigned int getRealTime();             // 3 (+0x0c)
    virtual unsigned int getTime();                 // 4 (+0x10)
};

struct SceneManager {
    unsigned char unobserved0[4];
    glitch::scene::ISceneNode* root;                // +0x04
};

struct Device {
    unsigned char unobserved0[0x1c];
    SceneManager* sceneManager;                     // +0x1c
    ITimer* timer;                                  // +0x20
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unobserved0[0x179bc];
    Device* device;                                 // +0x179bc
    unsigned char unobserved179c0[0x179e4 - 0x179c0];
    CControlManager* controlManager;                // +0x179e4
};

class EnvZoneMgr {
public:
    static EnvZoneMgr* Get();
    void StopAmbientSounds();
    void StartAmbientSound();
};

class GameObjectList {
public:
    LevelObject* GetFirst() const;
};

class GameObjectManager {
public:
    virtual void slot0();
    virtual void slot1();
    virtual LevelObject* Remove(LevelObject* object); // 2 (+0x08)
    void Add(LevelObject* object, int list);
    static bool isVehicle(const LevelObject* object);
    static bool isBoat(LevelObject* object);
    static bool isMoto(LevelObject* object);
    static bool isCharacter(const LevelObject* object);
    static bool isCop(const Character* character);
    static bool isCop(LevelObject* object);
    static bool isCritter(LevelObject* object);
    GameObjectList* getObjectList(int list);
    void AddGameObjectOfType(int type);
    void RemoveGameObjectOfType(int type);

    static GameObjectManager* s_gom;
};

class FactionsManager {
public:
    static FactionsManager* getInstance();
    int getReputationLevel(int first, int second);
    bool isFriendly(int a, int b);
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void incrementMayhemPoints(int points);
    void resetWantedLevel();
    void forceWantedLevel(int level);

    int unknown0;
    int wantedLevel;                                // +0x04
};

class Lock {
public:
    static Lock* getInstance();
    void setTarget(LevelObject* target);
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void stopRadio();
    void fireAndForget(int sound, const Vector3* position, bool loop, int flags);
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void goToSide(bool left);
    void goBehind(LevelObject* object);
    const Vector3& getLookAt() const;
    const Vector3& getPosition() const;
    void updateUpVector(float angle);
};

class GS3DStuff {
public:
    static void* getSkyBoxTexture();
    static void draw3DLineBuffered(const Vector3& from, const Vector3& to,
                                   glitch::video::SColor color);
};

class SpawnPoint {
public:
    static void IgnoreIgnoreSpawnRadius(float seconds);
};

class Explosion {
public:
    static float s_cameraShakeTimer;
};

class MenuManager {
public:
    enum eText { TEXT_COLLECTIBLE = 19, TEXT_FORCE_INT = 0x7fffffff };   // names inferred from this use

    static MenuManager* getInstance();
    void setText(eText text, int id, int* values);
};

class NPC {
public:
    void notifyTargeted(bool targeted, Character* by);
};

// ---------------------------------------------------------------------------
// LevelObject: retail 52-slot vtable.

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);       // 0
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);                               // 5
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);                          // 7 (+0x1c)
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;                             // 10
    virtual void aiSetVehicle(LevelObject*);                              // 11 (+0x2c)
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual Vector3 getTargetingOffset() const;                           // 15
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);                                       // 19 (+0x4c)
    virtual int getSpawnType();                                           // 20 (+0x50)
    virtual unsigned short GetMatID() const;                              // 21 (+0x54)
    virtual unsigned short GetTriID() const;                              // 22 (+0x58)
    virtual Vector3 GetPosition() const;                                  // 23 (+0x5c)
    // Retail returns the rotation by reference; teleportTo hands it to ISceneNode::setRotation.
    virtual const glitch::core::quaternion& GetRotation() const;                         // 24 (+0x60)
    virtual Vector3 GetRight() const;                                     // 25
    virtual Vector3 GetFront() const;                                     // 26 (+0x68)
    virtual void SetPosition(const Vector3&);                             // 27 (+0x6c)
    virtual void SetRotation(const Vector3&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);                                    // 30
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;                                       // 35 (+0x8c)
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;                                      // 37 (+0x94)
    virtual void* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int);                                             // 40
    virtual void Stop();                                                  // 41 (+0xa4)
    virtual void enable();
    virtual void disable();
    virtual void init();                                                  // 44 (+0xb0)
    virtual void clean();                                                 // 45
    virtual int applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);                     // 50
    virtual void playSFX(int);                                            // 51 (+0xcc)

    int GetMetatype();
    bool isEnabled() const;
    bool isVisibleOnScreen();
    bool TestRay(const Vector3& start, const Vector3& direction, bool, bool, bool,
                 Vector3* hitPosition, Vector3* hitNormal, b2Shape** hitShape, Vector3*);

    static signed char s_type[];

    unsigned short flags4;                          // +0x04
    unsigned char unobserved6[0x0c - 0x06];
    LevelObject* next;                              // +0x0c, next object of the same list
    glitch::scene::ISceneNode* sceneNode;           // +0x10
    unsigned char unobserved14[0x18 - 0x14];
    PhysicAttributes* physics;                      // +0x18
    void* attachedBody;                             // +0x1c, only tested against null
    unsigned char unobserved20[0x24 - 0x20];
    unsigned char objectType;                       // +0x24, index into s_type
    unsigned char unobserved25[0x2c - 0x25];
};

class Shop : public LevelObject {
public:
    void trigger(bool enabled);

    int getRadius() const { return radius; }

    unsigned char unobserved2c[0x4c - 0x2c];
    int radius;                                     // +0x4c
};

// ---------------------------------------------------------------------------
// Character: LevelObject, unrecovered prefix data, and the event-listener base at +0x3d0.

struct CharacterPrefixFields {
    CharacterAnimator animator;                     // Character +0x2c
    unsigned char unobserved30[0x2e0 - 0x30];
    int animationSetId;                             // Character +0x2e0
    unsigned char unobserved2e4[0x2e8 - 0x2e4];
    CharacterAnimator::AnimationInfo animationInfo; // Character +0x2e8
    unsigned char unobserved304[0x3d0 - 0x304];
};

class EventListener {
public:
    virtual ~EventListener();
    virtual void onEvent(const IEvent* event, const EventManager* manager);
};

class Character : public LevelObject, public CharacterPrefixFields, public EventListener {
public:
    Character();
    virtual ~Character();
    // LevelObject slots that retail Character overrides.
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
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual Vector3 GetPosition() const;
    virtual void SetPosition(const Vector3&);
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Stop();
    virtual void enable();
    virtual void disable();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject*);
    virtual void playSFX(int);
    virtual void Update(int);

    // Character's own slots, retail order from 52 (+0xd0).
    virtual void Load(const Structs::GameObjectBasic&, glitch::collada::CColladaFactory*); // 52
    virtual void aiSetIntention(int);                                     // 53 (+0xd4)
    virtual void finishedStopDriving();
    virtual bool hasMeleeToken() const;                                   // 55
    virtual void accelerate(float);
    virtual void brake(float);
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual bool hasFinishedEnteringVehicle() const;                      // 60
    virtual void die(bool, bool);
    virtual void setWeapon(int);
    virtual void updatePhysic(int);
    virtual void updateSceneNode(int);
    virtual void render();                                                // 65
    virtual void setVehicle(Vehicle*);
    virtual Vehicle* getVehicle() const;
    virtual bool isCovered() const;
    virtual void pollForCover();
    virtual void takeCover();                                             // 70
    virtual void leaveCover();
    virtual void setLockTarget(Character*);
    virtual Character* getLockTarget() const;
    virtual void setCameraOffset(const Vector3&);
    virtual Vector3 getCameraOffset() const;                              // 75
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual Weapon* getWeapon() const;
    virtual WeaponInfos* getWeaponInfos() const;                          // 80
    virtual void teleportTo(const LevelObject*);
    virtual void orientTowards(Vector3&);
    virtual void moveOutOfVehicle(bool);
    virtual void startDriving();
    virtual void drive();                                                 // 85
    virtual void stopDrive();
    virtual void show(bool);
    virtual void hide();
    virtual void damageArmor(int);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void onEvent(const IEvent*, const EventManager*);             // 90
    virtual AIController* getAIController() const;
    virtual bool hasGun() const;
    virtual bool isInSnipingHUD();
    virtual void AOEDamage(LevelObject*, Vector3, Vector3, float, float, int);
    virtual void move(float, float);                                      // 95
    virtual void setNextAnimation(int, int, bool, int);
    virtual void setAnimation(int, float, bool, int, int, AnimationEndCallback);   // 97 (+0x184)
    virtual bool setAnimation2(int, float, bool, int, int, AnimationEndCallback);  // 98 (+0x188)
    virtual bool isTargetable();
    virtual bool canDetect(Character*);                                   // 100
    virtual float getThreatFactor(Character*);                            // 101

    bool isCurrentPlayer() const;
    bool isPlayer() const;
    LevelObject* getAttackableTarget();
    void aim(bool on);
    bool isInAVehicle() const;
    bool isDown() const;
    bool isKnockedOut() const;
    bool wantToMeleeHit() const;
    void removeSubAnimation(int blend);
    void drawWeapon();
    void lowerWeapon(bool immediate);
    void resetCollisions();
    void getOutOfVehicle(bool first, bool second);
    void goToIdle();
    void changeWeapon(int index);
    void teleportShapeToVehicle();
    void initAsPassenger();
    void reparentToWorld();
    Vector3 getCoverDestination() const;
    void setDestination(const Vector3& destination, int mode);
    void cleanPhysic();
    void teleportToNearestTriangle(unsigned short material);

    // Inline predicates; the names are inferred.
    bool isFree() const { return !stopFlag455 && !stopFlag456; }
    bool isBeyondReach() { return hasFlag(0x4000) && !hasFlag(0x2000) && !isInSnipingHUD(); }
    Character* getTarget() const { return reinterpret_cast<Character*>(target); }
    Character* getMeleePartner() const { return meleePartner; }
    // The weapon through Character's own slot, as Player::canDetect names it.
    __attribute__((always_inline)) Weapon* getCurrentWeapon() const { return getWeapon(); }
    void bindAnimation(CharacterAnimator::AnimationInfo& info, glitch::scene::ISceneNode* node, bool reset);
    bool hasFlag(unsigned int flag) const { return (movementFlags & flag) == flag; }
    void updateSubAnimation();

    unsigned char unobserved3d4[0x43c - 0x3d4];
    int unknown43c;                                 // +0x43c
    unsigned char unobserved440[0x450 - 0x440];
    bool coverFlag;                                 // +0x450
    bool unknown451;                                // +0x451
    unsigned char unobserved452;
    bool enteringVehicle;                           // +0x453
    unsigned char unobserved454;
    bool stopFlag455;                               // +0x455
    bool stopFlag456;
    bool stopFlag457;
    bool stopFlag458;
    bool stopFlag459;                               // +0x459
    unsigned char unobserved45a[0x460 - 0x45a];
    unsigned int stateFlags;                        // +0x460
    int loaded464;                                  // +0x464
    unsigned char unobserved468[0x47d - 0x468];
    bool flag47d;                                   // +0x47d, set for every Player
    unsigned char unobserved47e[0x484 - 0x47e];
    int coverObject;                                // +0x484
    unsigned char unobserved488[0x4c4 - 0x488];
    glitch::scene::ISceneNode* marker;              // +0x4c4
    unsigned char unobserved4c8[0x4e8 - 0x4c8];
    AIController* aiController;                     // +0x4e8
    int loaded4ec;                                  // +0x4ec
    LevelObject* aiTarget;                          // +0x4f0
    b2FilterData collisionFilter;                   // +0x4f4
    unsigned char unobserved4fa[0x514 - 0x4fa];
    Vector3 destination;                            // +0x514
    unsigned char unobserved520[0x550 - 0x520];
    b2Body* body;                                   // +0x550
    unsigned char unobserved554[0x558 - 0x554];
    Vehicle* vehicle;                               // +0x558
    unsigned char unobserved55c[0x574 - 0x55c];
    int maxHealth;                                  // +0x574
    int health;                                     // +0x578
    int armor;                                      // +0x57c
    unsigned char unobserved580[0x584 - 0x580];
    unsigned int movementFlags;                     // +0x584
    int loaded588;                                  // +0x588
    unsigned char unobserved58c[0x598 - 0x58c];
    int faction;                                    // +0x598
    unsigned char unobserved59c[0x5a6 - 0x59c];
    bool unknown5a6;                                // +0x5a6
    unsigned char unobserved5a7[0x5bc - 0x5a7];
    int loaded5bc;                                  // +0x5bc
    unsigned char unobserved5c0[0x5d8 - 0x5c0];
    int loaded5d8;                                  // +0x5d8
    unsigned char unobserved5dc[0x648 - 0x5dc];
    bool coverPending;                              // +0x648
    bool drivingInput;                              // +0x649
    unsigned char unobserved64a[0x64c - 0x64a];
    union {
        LevelObject* target;                        // +0x64c
        Character* meleePartner;                    // the same field, as Player::canDetect names it
    };
    unsigned char unobserved650[0x665 - 0x650];
    bool unknown669;                                // +0x665 (Player +0x669)
    bool aimBlocked;                                // +0x666, name inferred
    unsigned char unobserved667[0x670 - 0x667];
    int drivingState;                               // +0x670 (Player +0x674)
    bool canLock;                                   // +0x674
    bool locking;                                   // +0x675
    bool locked;                                    // +0x676
    unsigned char unobserved677[0x684 - 0x677];
    unsigned int lockTime;                          // +0x684
    union {
        int coverRequest;                           // +0x688 (Player +0x68c)
        int meleeState;                             // the same field, as Player::canDetect names it
    };
};

// Primary base of Player (and secondary base of Vehicle) holding only getMarkerType. Retail's
// Player constructor stores _ZTV13IMapTrackable for it.
class IMapTrackable {
public:
    virtual int getMarkerType() = 0;
};

// ---------------------------------------------------------------------------
// Vehicle (partial): LevelObject overrides and own slots in retail _ZTV7Vehicle order.

class Vehicle : public LevelObject, public IMapTrackable {
public:
    virtual ~Vehicle();
    virtual void SetPosition(const Vector3&);
    virtual float getSpeed() const;
    virtual float getHeight() const;
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual void Stop();

    virtual void UpdateCarSounds();                         // 52
    virtual int getSmallImpactSound();
    virtual int getMediumImpactSound();
    virtual int getHardImpactSound();                       // 55
    virtual void menuCleanup();
    virtual void Load(const void*);
    virtual void loadExtraNodeElements();
    virtual int getClosestEntryPoint(const Character&);
    virtual void startDriving();                            // 60 (+0xf0)
    virtual void stopDriving();
    virtual void playDriveSfx(unsigned int);
    virtual int getLeftEnterAnimation() const = 0;
    virtual int getRightEnterAnimation() const = 0;
    virtual int getLeftExitAnimation() const = 0;           // 65
    virtual int getRightExitAnimation() const = 0;
    virtual void spinWheels(float);
    virtual void turn(bool left, float amount);
    virtual void motionPitch(float);
    virtual void step();                                    // 70
    virtual void stepPhysic();
    virtual void CreateWheels(Box2DUserInfo*);
    virtual void DestroyWheels();
    virtual void ResetBodyPosition();
    virtual bool isDoorClear(bool leftDoor, b2Body* body);  // 75
    virtual void cleanTargets();
    virtual bool hasDoors() const = 0;
    virtual bool hasWheels() const;
    virtual bool shouldOverrideCharacterTurn() const;
    virtual bool shouldOverrideCharacterLean() const;       // 80
    virtual float getTurnIntensity() const;
    virtual bool turningRight() const;
    virtual void _processAccel(int);
    virtual void _processBrake(int time);
    virtual void _processReverse(int);                      // 85
    virtual void _applyStopCondition();
    virtual void _handleDestruction(int);
    virtual void _setFire(int);
    virtual void loadExplosion() = 0;
    virtual void UpdatePhysic(float) = 0;                   // 90
    virtual void UpdateCarTireTrails(int, int);
    virtual void* getTrails() const;
    virtual void* getTireSmoke() const;
    virtual int getMarkerType();
    virtual bool isDoorOpened(bool left) const;             // 95
    virtual bool isDoorOpening(bool left) const;
    virtual void collision(Vector3, int, Vehicle*);
    virtual int getImpactSound(float force, int material, Vehicle* other);
    virtual void respondToCollision(const Vector3&, float) = 0;
    virtual float getMaxSpeed() const;                      // 100 (+0x190)

    static bool s_radioOn;

    bool isAirborne() const;
    bool isCompletelyGrounded() const;
    bool isLowVehicle() const;
    bool isHiVehicle() const;
    bool isOnWater() const;
    void rent(bool rented);
    int getcarAchievementID();
    bool getHasBeenStolen();
    void setHasBeenStolen();
    void resetPreviousPos();
    void setDriver(Character* character);
    void addPassenger(Character* passenger);
    glitch::scene::ISceneNode* getNearestDoorDummy(Vector3 position);
    bool isLeftDoor(const glitch::scene::ISceneNode* door) const;

    unsigned char unobserved30[0x124 - 0x30];
    bool boatFlag;                                  // +0x124, suppresses the camera side switch
    unsigned char unobserved125[0x180 - 0x125];
    unsigned int flags;                             // +0x180
    unsigned char unobserved184[0x280 - 0x184];
    Character* driver;                              // +0x280
    unsigned char unobserved284[0x29c - 0x284];
    float targetSpeed29c;                           // +0x29c
};

// ---------------------------------------------------------------------------
// Player: IMapTrackable primary, Character at +4 (its listener base at +980).

class Player : public IMapTrackable, public Character {
public:
    // Primary slots in retail _ZTV6Player order.
    // Retail WEAK (header inline): getMarkerType, getWeaponInfos, isTargetable and
    // hasFinishedEnteringVehicle, kept by the vtable this file emits.
    virtual int getMarkerType() { return -1; }                            // 0
    Player();
    virtual ~Player();
    virtual void Load(const Structs::Player&, glitch::collada::CColladaFactory*); // 3
    virtual void enable();
    virtual bool isInSnipingHUD();                                        // 5 (+0x14)
    virtual void leaveCombat();
    virtual void Update(int);
    virtual void Stop();
    virtual void setVehicle(Vehicle*);                                    // 9 (+0x24)
    virtual void move(float, float);                                      // 10
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual void show(bool);                                              // 13 (+0x34)
    virtual void hide();
    virtual int applyDamage(int, int, LevelObject*);                      // 15
    virtual void startDriving();
    virtual Vehicle* getVehicle() const;                                  // 17 (+0x44)
    virtual Weapon* getWeapon() const;                                    // 18 (+0x48)
    virtual void disable();
    virtual void teleportTo(const LevelObject*);                          // 20 (+0x50)
    virtual void finishedStopDriving();                                   // 21 (+0x54)
    virtual void drive();                                                 // 22 (+0x58)
    virtual void stopDrive();                                             // 23 (+0x5c)
    virtual void moveOutOfVehicle(bool);                                  // 24 (+0x60)
    virtual void moveTo(LevelObject*);                                    // 25
    virtual void die(bool, bool);
    virtual void damageArmor(int);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void setWeapon(int);
    virtual void pollForCover();                                          // 30
    virtual void toggleInCover();
    virtual void takeCover();
    virtual void leaveCover();                                            // 33 (+0x84)
    virtual bool isCovered() const;                                       // 34 (+0x88)
    virtual bool inCoverRange() const;                                    // 35
    virtual WeaponInfos* getWeaponInfos() const { return weaponInfos; }   // 36 (+0x90)
    virtual bool isTargetable() { return true; }
    virtual bool canDetect(Character*);
    virtual float getThreatFactor(Character*);
    virtual bool hasFinishedEnteringVehicle() const                       // 40
    {
        return (movementFlags & 0x1000) != 0;
    }
    virtual bool hasGun() const;                                          // 41

    enum eContext { CONTEXT_NONE = -1, CONTEXT_DEFAULT, CONTEXT_INTERIOR };

    static void DeletePlayer();
    static void switchPlayer(Player* player);
    LevelObject* _GetTarget();
    void _SetTarget(LevelObject* target, bool force);
    void initMoveTo(const Vehicle* vehicle);
    void richAsCroesus(bool rich);
    bool isRichAsCroesus() const;
    void cleanDriving();
    void stopStealingVehicle();
    void setCash(int value);
    void addCurrentDriftDistance(float distance);
    void addCurrentJumpDistance(float distance);
    void lockSwitchWeapon();
    void unlockSwitchWeapon();
    void toggleCoverControl();
    void storePosition();
    void restorePosition();
    void setCollisionMask(int mask);
    void equipBestMeleeWeapon();
    void equipBestWeapon();
    void showWeaponSelector();
    void onTargetCancelled();
    void onTargetDie();
    void clearPhotoTargets();
    void addPhotoTarget(LevelObject* target);
    void justStoleCar(Vehicle* car);
    void jumpFinished();
    void driftFinished();
    void addDistanceTravelled(float distance, int mode);
    void addArmor(int armor);
    void addHealth(int health);
    void subCash(int amount);
    void addCash(int amount, int reason);
    void setClosestShop(Shop* shop);
    bool isFacingTarget();
    void switchWeapon(int direction, bool instant);
    void updateAnim(float time);
    void SetSpeed();
    void ResetPlayerTest(bool);
    void switchContext(eContext context, bool save);
    void Respawn();
    void stopDriving(bool exitImmediately);
    void initDriving(bool value);
    void InstantLeaveVehicle();
    void onTargetReached();
    void setLastUsedVehicle(Vehicle* vehicle);
    void onObjectKilled(LevelObject* object);
    Character* getTargetInSniperScope();
    void lockTarget(LevelObject* target, bool force);
    void delockTarget();
    void updateLockTarget();
    bool hasLock() const { return locked || locking; }                       // name inferred
    // The weapon through Player's own slot, as Player::canDetect names it.
    __attribute__((always_inline)) Weapon* getActiveWeapon() const { return getWeapon(); }
    bool isSprinting() const { return stopFlag71c || (stateFlags & 0x82); }   // name inferred
    // Inferred: not const, because retail compares unknown6f4 directly (see Character::isFree).
    bool canSprint() { return isFree() && !unknown6f4 && !isCovered(); }

    static int s_collectibleTimer;
    static Player* s_player;
    static Player* s_defaultPlayer;
    static bool s_minisaveTutoPopped;
    static bool s_weaponTutoPopped;

    unsigned int coverTime;                         // +0x690
    unsigned char unobserved694[0x698 - 0x694];
    unsigned int delockTime;                        // +0x698
    unsigned char unobserved69c[0x6cc - 0x69c];
    int loaded6cc;                                  // +0x6cc
    int loaded6d0;                                  // +0x6d0
    unsigned char unobserved6d4[0x6e4 - 0x6d4];
    int pendingAnimation;                           // +0x6e4
    unsigned char unobserved6e8[0x6f4 - 0x6e8];
    bool unknown6f4;                                // +0x6f4
    unsigned char unobserved6f5[0x700 - 0x6f5];
    float unknown700;                               // +0x700
    Vehicle* stealVehicle;                          // +0x704
    Vehicle* lastUsedVehicle;                       // +0x708
    Shop* closestShop;                              // +0x70c
    Vehicle* moveTarget;                            // +0x710
    bool cinematicVehicle;                          // +0x714
    bool unknown715;                                // +0x715
    bool invulnerable;                              // +0x716
    unsigned char unobserved717[0x718 - 0x717];
    float moveX;                                    // +0x718, last sideways move input
    bool stopFlag71c;                               // +0x71c, move input is fully forward
    unsigned char unobserved71d[0x720 - 0x71d];
    unsigned int destinationCancelTime;             // +0x720
    int unknown724;                                 // +0x724
    int unknown728;                                 // +0x728
    unsigned int createTime;                        // +0x72c
    unsigned char unobserved730[0x744 - 0x730];
    float speed;                                    // +0x744
    bool rich;                                      // +0x748
    bool unknown749;                                // +0x749
    unsigned char unobserved74a[0x74c - 0x74a];
    int cash;                                       // +0x74c
    bool unknown750;                                // +0x750
    unsigned char unobserved751[0x754 - 0x751];
    eContext currentContext;                        // +0x754
    glitch::scene::ISceneNode* contextNodes[2];    // +0x758
    CharacterAnimator::AnimationInfo contextAnimations[2]; // +0x760
    int coverControl;                               // +0x798
    int coverRange;                                 // +0x79c (4: leaving cover)
    int distanceOnFoot;                             // +0x7a0
    int distanceByCarBike;                          // +0x7a4
    int distanceByChopper;                          // +0x7a8
    int distanceByBoat;                             // +0x7ac
    int driftDistance;                              // +0x7b0
    int jumpDistance;                               // +0x7b4
    int unknown7b8;                                 // +0x7b8
    Vector3 unknown7bc;                             // +0x7bc
    bool restorePending;                            // +0x7c8
    Vector3 savedPosition;                          // +0x7cc
    unsigned short savedMatID;                      // +0x7d8
    unsigned short savedTriID;                      // +0x7da
    std::vector<LevelObject*, GameAllocator<LevelObject*> > photoTargets;   // +0x7dc
    bool switchWeaponLocked;                        // +0x7e8
    unsigned char unobserved7e9[0x7ec - 0x7e9];
    WeaponInfos* weaponInfos;                       // +0x7ec
};

class Script;

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
    bool areBlockingCommandsSkipped() const;
    void playerDrives(Vehicle* vehicle);
    void freezeRunningScripts(const Script* script, Player::eContext context, int id);
    void unlockFrozenScripts();
};

class Mission {
public:
    int getState() const;
};

class StoryManager {
public:
    static StoryManager* getInstance();

    unsigned char unobserved0[4];
    Mission* mission;                               // +0x04
};

class Map {
public:
    enum eMapType { MAP_CITY, MAP_INTERIOR };

    static Map* getInstance();
    void setMap(eMapType type);
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char* GetDefaultFilename();
    void SampleAndSave(const char* file);

private:
    int unknown0;
    int unknown4;
};

enum { PLAYER_MAX_ARMOR = 200 };

// ---------------------------------------------------------------------------
// Player bodies, retail address order. GCC emits the ARM _ZThn4_ thunk of each override of
// a Character virtual immediately before its Thumb body.

Player* Player::s_defaultPlayer;
int Player::s_collectibleTimer;
bool Player::s_minisaveTutoPopped;
bool Player::s_weaponTutoPopped;
Player* Player::s_player;

void Player::DeletePlayer()
{
    delete s_player;
    s_player = 0;
    s_defaultPlayer = 0;
}

void Player::cleanDriving()
{
    drivingInput = false;
    enteringVehicle = false;
}

void Player::hide()
{
    movementFlags |= 0x800;
    animationInfo.node->setVisible(false);
    sceneNode->setVisible(false);
}

void Player::show(bool)
{
    movementFlags &= ~0x800u;
    animationInfo.node->setVisible(true);
    sceneNode->setVisible(true);
}

LevelObject* Player::_GetTarget()
{
    return target;
}

void Player::initMoveTo(const Vehicle* vehicle)
{
    moveTarget = const_cast<Vehicle*>(vehicle);
}

void Player::stopStealingVehicle()
{
    if (stealVehicle && stealVehicle->driver)
        stealVehicle->driver->movementFlags |= 0x800000;
    moveTarget = 0;
    stealVehicle = 0;
    aiSetVehicle(0);
    setVehicle(0);
    stateFlags &= ~2u;
    aiSetDestination(0);
}

void Player::richAsCroesus(bool value)
{
    rich = value;
}

bool Player::isRichAsCroesus() const
{
    return rich;
}

void Player::setCash(int value)
{
    if (!rich || cash < value)
        cash = value;
}

void Player::addCurrentDriftDistance(float distance)
{
    driftDistance = static_cast<int>(driftDistance + distance);
}

void Player::addCurrentJumpDistance(float distance)
{
    jumpDistance = static_cast<int>(jumpDistance + distance);
}

void Player::lockSwitchWeapon()
{
    switchWeaponLocked = true;
}

void Player::unlockSwitchWeapon()
{
    switchWeaponLocked = false;
}

void Player::toggleCoverControl()
{
    if (coverControl == 1)
        coverControl = 0;
    else
        coverControl = 1;
}

bool Player::inCoverRange() const
{
    return coverRange != 4;
}

void Player::storePosition()
{
    savedPosition = GetPosition();
    savedMatID = GetMatID();
    savedTriID = GetTriID();
    printf("storePosition: (% f, % f, % f)\n", savedPosition.X, savedPosition.Y,
        savedPosition.Z);
    restorePending = true;
}

void Player::restorePosition()
{
    if (!restorePending)
        return;
    printf("restorePosition: (% f, % f, % f)\n", savedPosition.X, savedPosition.Y, savedPosition.Z);
    if (isInAVehicle()) {
        Vehicle* car = getVehicle();
        car->SetPosition(Vector3(savedPosition.X + 0.0f, savedPosition.Y + 0.0f, savedPosition.Z + 500.0f));
        getVehicle()->physics->Init(savedMatID, savedTriID, getVehicle()->GetPosition());
        getVehicle()->physics->ResetPlaneGrounds();
    } else {
        SetPosition(savedPosition);
        physics->Init(savedMatID, savedTriID, GetPosition());
        physics->ResetPlaneGrounds();
    }
    restorePending = false;
}

void Player::setCollisionMask(int mask)
{
    if (!body)
        return;
    for (b2Shape* shape = body->m_shapeList; shape; shape = shape->m_next) {
        if (shape->m_filter.maskBits != mask) {
            b2FilterData filter = collisionFilter;
            filter.maskBits = mask;
            shape->m_filter = filter;
            PhysicAttributes::s_world->Refilter(shape);
        }
    }
}

void Player::equipBestMeleeWeapon()
{
    setWeapon(WeaponManager::s_weaponManager->getBestUnlockedMeleeWeapon(*getWeaponInfos()));
}

void Player::equipBestWeapon()
{
    setWeapon(WeaponManager::s_weaponManager->getBestUnlockedWeapon(*getWeaponInfos()));
}

bool Player::hasGun() const
{
    return WeaponManager::s_weaponManager->hasUnlockedGun(*getWeaponInfos());
}

void Player::showWeaponSelector()
{
    if (isInAVehicle())
        WeaponManager::s_weaponManager->isWeaponUsableFromVehicle(*this, getWeapon());
    else
        WeaponManager::s_weaponManager->showWeaponSelector(*getWeaponInfos());
}

float Player::getThreatFactor(Character* other)
{
    float factor = !other->isInAVehicle() ? 1.0f : 0.5f;
    if (other->faction == 2)
        return 2.0f;
    if (other == getTarget())
        factor *= 1.5f;
    if (other->getTarget() == this)
        factor *= 1.5f;
    if (other->isDown())
        factor *= 0.25f;
    if (other->isKnockedOut())
        factor *= 0.0f;
    if (other->faction == 1)
        factor *= 0.0f;
    else
        factor *= 1.5f;
    return (float)-FactionsManager::getInstance()->getReputationLevel(faction, other->faction) + factor;
}

// The current player detects a target that is on screen, within weapon range and inside the HUD
// screen zones, or in melee with it. Any other player accepts the melee partner of its AI target
// and otherwise falls back to Character::canDetect.
bool Player::canDetect(Character* target)
{
    Character* const self = this;
    if (self->isCurrentPlayer()) {
        if ((target->isInAVehicle() && !target->getVehicle()->isVisibleOnScreen())
            || !target->isVisibleOnScreen())
            return false;
        {
            const Vector3 delta = GetPosition() - target->GetPosition();
            const float range = (float)getActiveWeapon()->getRangeSQ();
            if (range < delta.getLengthSQ())
                return false;
        }
        CHudManager* hud;
        if (target == getMeleePartner()) {
            hud = CHudManager::s_hudManager;
            if (hud->screen->isInsideScreenOuterZone(target))
                return true;
        } else {
            hud = CHudManager::s_hudManager;
        }
        if (hud->screen->isInsideScreenInnerZone(target))
            return true;
        if (getActiveWeapon()->isMelee())
            return true;
        if (meleePartner && meleePartner != target)
            return false;
        if (!target->meleeState)
            return false;
        if (!target->getCurrentWeapon()->isMelee())
            return false;
        return target->meleePartner == self;
    }

    if (aiTarget && GameObjectManager::isCharacter(aiTarget)) {
        if (static_cast<Character*>(aiTarget)->getMeleePartner() == target
            || aiTarget == target->meleePartner)
            return true;
        const Vector3 delta = GetPosition() - target->GetPosition();
        const float range = (float)(getActiveWeapon()->getRangeSQ() * 2);
        if (range < delta.getLengthSQ())
            return false;
    }
    return Character::canDetect(target);
}

bool Player::isCovered() const
{
    return Character::isCovered();
}

void Player::leaveCover()
{
    if (isCurrentPlayer())
        coverRange = 4;
    if (coverObject)
        setCollisionMask(0xffff);
    Character::leaveCover();
}

void Player::takeCover()
{
    if (isCurrentPlayer()) {
        if (coverControl == 1) {
            if (coverRange == 3) {
                if (isInSnipingHUD())
                    return;
                const unsigned int now = Application::GetInstance()->device->timer->getTime();
                if (__builtin_expect(now < coverTime + 300, 1))
                    return;
            } else {
                if (coverRange != 1 && coverRange != 2)
                    coverRange = 0;
                return;
            }
        } else {
            const unsigned int now = Application::GetInstance()->device->timer->getTime();
            if (__builtin_expect(now >= coverTime + 300, 0))
                coverRange = 3;
            else
                return;
        }
    }
    setCollisionMask(0xfffb);
    Character::takeCover();
}

void Player::onTargetCancelled()
{
    Stop();
    CHudManager::s_hudManager->activateScreen();
    stopStealingVehicle();
}

void Player::toggleInCover()
{
    switch (coverRange) {
    case 0:
        if (__builtin_expect((stateFlags & 2) && !(movementFlags & 0x10000), 0)) {
            CHudManager::s_hudManager->activateScreen();
            stopStealingVehicle();
        }
        movementFlags |= 0x400000;
        aiSetDestination(0);
        setDestination(getCoverDestination(), 31);
        coverRange = 1;
        break;
    case 1:
        coverFlag = false;
        coverRange = 4;
        break;
    case 2:
        coverTime = 0;
        coverRange = 3;
        setCollisionMask(0xfffb);
        Character::takeCover();
        break;
    case 3:
        coverRange = 4;
        setCollisionMask(0xffff);
        Character::leaveCover();
        break;
    }
}

void Player::pollForCover()
{
    if (!isCurrentPlayer() || coverControl || coverRequest) {
        Character::pollForCover();
        return;
    }
    if (!coverObject)
        return;
    Character::pollForCover();
}

void Player::onTargetDie()
{
    removeSubAnimation(0);
    drawWeapon();
    lockTime = Application::GetInstance()->device->timer->getTime();
}

void Player::clearPhotoTargets()
{
    if (photoTargets.start != photoTargets.finish)
        photoTargets.finish = photoTargets.start;
}

void Player::addPhotoTarget(LevelObject* target)
{
    photoTargets.push_back(target);
}

void Player::justStoleCar(Vehicle* car)
{
    if (!car)
        return;
    AchievementManager* achievements = AchievementManager::s_achievementManager;
    achievements->recordAllCar(car->getcarAchievementID());
    if (!car->getHasBeenStolen() && !(car->flags & 0x10000))
        achievements->recordCarStolen(car->getcarAchievementID());
    car->setHasBeenStolen();
    car->resetPreviousPos();
    Character* carDriver = car->driver;
    if (carDriver && !(carDriver->movementFlags & 4))
        carDriver->movementFlags &= ~0x800000;
}

void Player::jumpFinished()
{
    int jump = jumpDistance / 100;
    if (jump > 0)
        AchievementManager::s_achievementManager->recordJump(jump);
    jumpDistance = 0;
}

void Player::driftFinished()
{
    if (driftDistance >= 100)
        AchievementManager::s_achievementManager->recordDrift(driftDistance / 100);
    driftDistance = 0;
}

void Player::addDistanceTravelled(float distance, int mode)
{
    switch (mode) {
    case 0:
        distanceOnFoot = (int)((float)distanceOnFoot + distance);
        if (distanceOnFoot > 99999) {
            distanceOnFoot = 0;
            AchievementManager::s_achievementManager->recordDistanceOnFoot();
        }
        break;
    case 1:
        distanceByCarBike = (int)((float)distanceByCarBike + distance);
        if (distanceByCarBike > 99999) {
            distanceByCarBike = 0;
            AchievementManager::s_achievementManager->recordDistanceByCarBike();
        }
        break;
    case 2:
        distanceByChopper = (int)((float)distanceByChopper + distance);
        if (distanceByChopper > 99999) {
            distanceByChopper = 0;
            AchievementManager::s_achievementManager->recordDistanceByChopper();
        }
        break;
    case 3:
        distanceByBoat = (int)((float)distanceByBoat + distance);
        if (distanceByBoat > 99999) {
            distanceByBoat = 0;
            AchievementManager::s_achievementManager->recordDistanceByBoat();
        }
        break;
    }
}

void Player::addArmor(int amount)
{
    CHudManager::s_hudManager->pokeArmorBar(true);
    armor += amount;
    if (armor > PLAYER_MAX_ARMOR)
        armor = PLAYER_MAX_ARMOR;
}

void Player::damageArmor(int amount)
{
    CHudManager::s_hudManager->pokeArmorBar(false);
    Character::damageArmor(amount);
}

void Player::addHealth(int amount)
{
    CHudManager::s_hudManager->pokeHealthBar(true);
    health += amount;
    if (health > maxHealth)
        health = maxHealth;
}

void Player::subCash(int amount)
{
    if (rich && amount >= 0)
        return;
    if (amount > cash)
        amount = cash;
    cash -= amount;
    AchievementManager::s_achievementManager->recordCashSpent(amount);
    CHudManager::s_hudManager->subCash(amount);
}

void Player::addCash(int amount, int)
{
    if (rich && amount <= 0)
        return;
    cash += amount;
    CHudManager::s_hudManager->addCash(amount);
}

void Player::setClosestShop(Shop* shop)
{
    if (closestShop && closestShop != shop)
        closestShop->trigger(false);
    closestShop = shop;
}

bool Player::isInSnipingHUD()
{
    CHudManager* hud = CHudManager::s_hudManager;
    return hud->isInSniperHud() || hud->isInCameraHud();
}

bool Player::isFacingTarget()
{
    LevelObject* object = _GetTarget();
    Vector3 direction = object->GetPosition() - GetPosition();
    direction.Z = 0.0f;
    direction.normalize();
    Vector3 forward = GetFront();
    forward.Z = 0.0f;
    forward.normalize();
    return forward.dotProduct(direction) > 0.9f;
}

Weapon* Player::getWeapon() const
{
    return WeaponManager::s_weaponManager->getCurrentWeapon(*getWeaponInfos());
}

// Draws a ray from the chest along the facing direction, and the surface normal where it hits.
void Player::debug(glitch::video::IVideoDriver* driver)
{
    Character::debug(driver);
    if (gDebugTestRay) {
        Vector3 hit(0.0f, 0.0f, 0.0f);
        Vector3 normal(0.0f, 0.0f, 0.0f);
        if (!TestRay(GetPosition() + Vector3(0.0f, 0.0f, 50.0f), GetFront() * 2000.0f, true, true,
                     false, &hit, &normal, 0, 0)) {
            GS3DStuff::draw3DLineBuffered(GetPosition() + Vector3(0.0f, 0.0f, 50.0f), hit,
                                          glitch::video::SColor(255, 255, 255, 255));
            GS3DStuff::draw3DLineBuffered(hit, hit + normal * 300.0f,
                                          glitch::video::SColor(255, 255, 255, 255));
        } else {
            GS3DStuff::draw3DLineBuffered(
                GetPosition() + Vector3(0.0f, 0.0f, 50.0f),
                GetPosition() + Vector3(0.0f, 0.0f, 50.0f) + GetFront() * 2000.0f,
                glitch::video::SColor(255, 255, 255, 255));
        }
    }
}

void Player::updateAnim(float time)
{
    if (!animator.isCurrentMainAnimation(-1) && animator.updateAnimation(time)
        && pendingAnimation != -1) {
        setAnimation(pendingAnimation, 1.0f, true, 7, 125, 0);
        pendingAnimation = -1;
    }
}

void Player::setProperty(int property, int value)
{
    Character::setProperty(property, value);
}

int Player::getProperty(int property) const
{
    return Character::getProperty(property);
}

void Player::setWeapon(int weapon)
{
    WeaponManager::s_weaponManager->swapWeapon(*this, weapon, *getWeaponInfos());
    if (isCurrentPlayer())
        CHudManager::s_hudManager->setHUDWeapon(getWeapon());
    changeWeapon(weapon);
}

void Player::switchWeapon(int direction, bool playSound)
{
    const bool locked = switchWeaponLocked;
    if (locked)
        return;
    const int currentType = getWeapon()->getWeaponType();
    const int next = WeaponManager::s_weaponManager->nextWeapon(*this, *getWeaponInfos(), direction);
    if (playSound && currentType != next)
        SoundManager::getInstance()->fireAndForget(95, 0, false, locked);
    setWeapon(next);
    if (getWeapon()->sceneNode)
        getWeapon()->sceneNode->setVisible(false);
    if (target && LevelObject::s_type[target->objectType] == 8)
        reinterpret_cast<NPC*>(target)->notifyTargeted(true, this);
}

void Player::ResetPlayerTest(bool)
{
    setCameraOffset(Vector3(0.0f, 1.0f, 0.0f));
    setAnimation2(83, 1.0f, false, 6, 125, 0);
    resetCollisions();
}

namespace {
// Named array because this file does not emit its strings in retail order yet.
const char playerSourceFile[] = "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Player.cpp";
}

// Swaps the scene node, the animation state and the physics user data for those of a context. The
// first visit to a context keeps the current node and binds a new animation state to it.
void Player::switchContext(eContext context, bool save)
{
    const eContext previous = currentContext;
    if (previous == context)
        return;

    if (StoryManager::getInstance()->mission->getState() != 4) {
        ScriptManager::getInstance()->freezeRunningScripts(0, currentContext, -1);
        currentContext = context;
        ScriptManager::getInstance()->unlockFrozenScripts();
    }
    currentContext = context;

    Application* application = Application::GetInstance();
    Vector3 position(0.0f, 0.0f, 0.0f);
    glitch::core::quaternion rotation;
    if (sceneNode) {
        position = sceneNode->getRelativePosition();
        rotation = sceneNode->getRotation();
    }
    WantedLevelManager::getInstance()->resetWantedLevel();

    if (!contextNodes[currentContext]) {
        contextNodes[currentContext] = sceneNode;
        bindAnimation(animationInfo, 0, true);
        contextAnimations[currentContext] = animationInfo;
        application->device->sceneManager->root->addChild(sceneNode);
    } else {
        sceneNode = contextNodes[currentContext];
        animationInfo = contextAnimations[currentContext];
    }
    sceneNode->setRotation(rotation);
    sceneNode->setPosition(position);

    if (body->userData)
        ::operator delete(body->userData);
    b2Body* target = body;
    target->userData = new (playerSourceFile, 1418, 0)
        Box2DUserInfo(this, 0.0f, 0.0f, 0.0f, 0.0f, false, reinterpret_cast<void*>(-1), 0.0f, 0.0f);
    setAnimation2(83, 1.0f, false, 6, 125, 0);
    resetCollisions();
    CHudManager::s_hudManager->showCash(currentContext == CONTEXT_DEFAULT);
    if (currentContext != CONTEXT_INTERIOR)
        GS3DStuff::getSkyBoxTexture();
    Map::getInstance()->setMap(static_cast<Map::eMapType>(currentContext == CONTEXT_INTERIOR));
    if (save && previous != CONTEXT_NONE) {
        SaveGame saveGame;
        saveGame.SampleAndSave(SaveGame::GetDefaultFilename());
    }
}

// Hands control from the current player to another one: the old player becomes an ordinary game
// object without a path, and the new one gets the player behavior, camera and HUD.
void Player::switchPlayer(Player* player)
{
    if (s_player == player) {
        static_cast<AIController*>(static_cast<Character&>(*s_player).getAIController())->setBehavior(BehaviorManager::PLAYER);
        return;
    }
    if (s_player) {
        s_player->Stop();
        GameObjectManager::s_gom->Add(s_player, 0);
        if (s_player->getVehicle()) {
            Vector3 position = s_player->getVehicle()->GetPosition();
            s_player->moveOutOfVehicle(true);
            static_cast<Character&>(*s_player).SetPosition(position);
        }
        s_player->flag47d = false;
        s_player->stateFlags &= ~64u;
        s_player->unknown451 = false;
        s_player->unknown5a6 = false;
        s_player->unknown43c = -1;
        static_cast<AIController*>(static_cast<Character&>(*s_player).getAIController())->setBehavior(BehaviorManager::NOPATH);
        WeaponManager::s_weaponManager->unlimitedAmmo(*s_player->getWeaponInfos(), true);
    }

    s_player = player;
    Character* character = &static_cast<Character&>(*player);
    character->init();
    static_cast<AIController*>(character->getAIController())->setBehavior(BehaviorManager::PLAYER);
    player->currentContext = CONTEXT_NONE;
    player->switchContext(CONTEXT_DEFAULT, false);
    if (player->vehicle) {
        player->moveTo(player->vehicle);
    } else {
        character->reparentToWorld();
        Application::GetInstance()->controlManager->exitVehicle(true);
        character->setAnimation2(83, 1.0f, false, 6, 125, 0);
        character->setAnimation2(91, 1.0f, false, 6, 125, 0);
    }
    player->flag47d = true;
    GameObjectManager::s_gom->Remove(character);
    Application::GetInstance()->controlManager->resetToPlayer();
    if (HudSpeedometer* speedometer = CHudManager::s_hudManager->speedometer)
        speedometer->owner = character;
    AnimationManager::getInstance()->getCombatAnimList(*character, *player->getWeapon());
    WeaponManager::s_weaponManager->unlimitedAmmo(*player->getWeaponInfos(), false);
}

Player::~Player()
{
    WeaponManager::s_weaponManager->releaseWeaponInfos(weaponInfos);
    weaponInfos = 0;
    cleanPhysic();
    glitch::scene::ISceneNode* root = Application::GetInstance()->device->sceneManager->root;
    for (int i = 0; i < 2; ++i) {
        if (i != currentContext) {
            if (contextNodes[i]) {
                contextNodes[i]->remove();
                contextNodes[i]->drop();
            }
            if (contextAnimations[i].node)
                root->removeChild(contextAnimations[i].node);
        }
    }
    Character::clean();
    delete physics;
    physics = 0;
    if (body) {
        Box2DUserInfo* info = static_cast<Box2DUserInfo*>(body->userData);
        if (info) {
            info->~Box2DUserInfo();
            Box2DUserInfo::Free(info);
        }
        PhysicAttributes::s_world->DestroyBody(body);
        body = 0;
    }
}

void Player::enable()
{
    if (!isCurrentPlayer()) {
        resetCollisions();
        Character::enable();
        show(false);
    }
}

void Player::Load(const Structs::Player& data, glitch::collada::CColladaFactory*)
{
    loaded4ec = data.unknown4c;
    loaded588 = data.unknown64;
    Character::Load(data, 0);
    loaded464 = data.unknown5c;
    animationSetId = data.animationSet;
    animator.animationSet = AnimationManager::getInstance()->getAnimationSet(animationSetId);
    loaded6cc = data.unknown68;
    loaded6d0 = data.unknown60;
    switchContext(CONTEXT_DEFAULT, false);
    AnimationManager::getInstance()->getCombatAnimList(*this, *getWeapon());
    loaded5d8 = data.unknown6c;
    init();
    loaded5bc = data.unknown58;
    WeaponManager::s_weaponManager->unlimitedAmmo(*getWeaponInfos(), true);
}

int Player::applyDamage(int damage, int type, LevelObject* source)
{
    if (source) {
        Character* attacker = reinterpret_cast<Character*>(source);
        if (!attacker->isPlayer() && GameObjectManager::isCharacter(source)
            && FactionsManager::getInstance()->isFriendly(faction, attacker->faction))
            return 0;
    }
    if (__builtin_expect(isCurrentPlayer(), 0) && CHudManager::s_hudManager->isInSniperHud()) {
        if (type)
            Application::GetInstance()->controlManager->exitSniping(
                !ScriptManager::getInstance()->isInCinematic(), false);
        else
            Explosion::s_cameraShakeTimer = 500.0f;
    }
    if (__builtin_expect(!invulnerable, 0)) {
        CHudManager::s_hudManager->pokeHealthBar(false);
        return Character::applyDamage(damage, type, source);
    }
    return 0;
}

void Player::finishedStopDriving()
{
    vehicle->setProperty(144, 0);
    const bool animationLocked = hasFlag(0x40000000);
    const bool fromBoat = vehicle->boatFlag;
    Character::finishedStopDriving();
    if (isCurrentPlayer()) {
        setWeapon(unknown724);
        CControlManager* controls = Application::GetInstance()->controlManager;
        CHudManager* hud;
        if (!ScriptManager::getInstance()->isInCinematic()) {
            hud = CHudManager::s_hudManager;
            hud->activateScreen();
        } else {
            hud = CHudManager::s_hudManager;
        }
        controls->exitVehicle(!(movementFlags & 0x400)
            && !ScriptManager::getInstance()->isInCinematic() && !(movementFlags & 0x40000));
        if (!ScriptManager::getInstance()->isInCinematic() && !hasFlag(0x20))
            controls->unlock();
        if (hud->speedometer)
            hud->speedometer->owner = this;
    }
    getWeapon()->show();
    cinematicVehicle = true;
    movementFlags &= ~0x10000u;
    if (!hasFlag(0x20)) {
        if (fromBoat)
            setAnimation2(134, 1.0f, false, 6, 125, 0);
        else if (!animationLocked)
            setAnimation2(83, 1.0f, false, 6, 125, 0);
    }
    updateSubAnimation();
    movementFlags &= ~0x1000u;
}

void Player::drive()
{
    Character::drive();
    aiSetVehicle(0);
    moveTarget = 0;
    if (isCurrentPlayer()) {
        Application::GetInstance()->controlManager->enterVehicle(this, vehicle,
            !ScriptManager::getInstance()->isInCinematic());
        CHudManager* hud = CHudManager::s_hudManager;
        getVehicle();
        if (Vehicle::s_radioOn) {
            hud->radio->visible = true;
            hud->radioButton->flags &= ~1u;
        } else {
            hud->radio->visible = false;
            hud->radioButton->flags |= 1;
        }
        hud = CHudManager::s_hudManager;
        Vehicle* car = getVehicle();
        if (hud->speedometer)
            hud->speedometer->vehicle = car;
    }
    switchWeapon(1, false);
}

Vehicle* Player::getVehicle() const
{
    if (ScriptManager::getInstance()->isInCinematic() && !cinematicVehicle
        && !ScriptManager::getInstance()->areBlockingCommandsSkipped())
        return 0;
    return vehicle;
}

void Player::stopDriving(bool exitImmediately)
{
    stopDrive();
    aiSetVehicle(vehicle);
    if (vehicle->getSpeed() > 18.0f
        || (vehicle->isAirborne() && vehicle->getHeight() >= 300.0f)
        || (vehicle->isOnWater() && !GameObjectManager::isBoat(vehicle)))
        aiSetIntention(8);
    else
        aiSetIntention(4);
    if (exitImmediately)
        drivingState = 1;
    else
        drivingState = 2;
    teleportShapeToVehicle();
    Application* application = Application::GetInstance();
    if (isCurrentPlayer())
        application->controlManager->lock();
    show(false);
    EnvZoneMgr::Get()->StartAmbientSound();
}

void Player::teleportTo(const LevelObject* destination)
{
    if (isInAVehicle()) {
        stopDriving(true);
        if (getVehicle())
            getVehicle()->Stop();
        setAnimation2(83, 1.0f, false, 6, 125, 0);
        Application::GetInstance()->controlManager->exitVehicle(
            !ScriptManager::getInstance()->isInCinematic());
        if (CHudManager::s_hudManager->speedometer)
            CHudManager::s_hudManager->speedometer->owner = this;
        getWeapon()->show();
        setVehicle(0);
    }
    ResetPlayerTest(false);
    sceneNode->setRotation(destination->GetRotation());
    SetPosition(destination->GetPosition());
    physics->Init(destination->GetMatID(), destination->GetTriID(), GetPosition());
}

void Player::startDriving()
{
    Character::startDriving();
    vehicle->startDriving();
    vehicle->flags &= ~0x20000000;
    Vehicle* car = vehicle;
    float speed = car->getMaxSpeed();
    if (!(car->flags & 0x20000000))
        car->targetSpeed29c = speed;
    drivingState = 1;
    if (isCurrentPlayer()) {
        EnvZoneMgr::Get()->StopAmbientSounds();
        CHudManager::s_hudManager->activateScreen();
        ScriptManager::getInstance()->playerDrives(vehicle);
    }
}

void Player::onTargetReached()
{
    getWeapon()->hide();
    justStoleCar(moveTarget);
    moveTarget = 0;
}

// While the player walks to an automatic destination, stick input only cancels the walk after it
// has pointed away from the destination for gAutoDestinationCancelTimer milliseconds.
void Player::move(float x, float y)
{
    if (Application::GetInstance()->controlManager->isLocked())
        return;
    moveX = x;
    stopFlag71c = y >= 1.0f;
    if (coverFlag) {
        if (y == 0.0f)
            return;
        Vector3 direction = (destination - GetPosition()).normalize();
        const Vector3& lookAt = CameraManager::getInstance()->getLookAt();
        Vector3 view = (lookAt - CameraManager::getInstance()->getPosition()).normalize();
        glitch::core::quaternion rotation;
        rotation = rotation.fromAngleAxis(-x, Vector3(0.0f, 0.0f, 1.0f));
        if (gAutoDestinationCancelDot >= direction.dotProduct(rotation * view)) {
            unsigned int time = Application::GetInstance()->device->timer->getTime();
            if (destinationCancelTime != 0) {
                if (time >= destinationCancelTime + gAutoDestinationCancelTimer) {
                    if (coverRange == 1) {
                        coverRange = 4;
                        coverFlag = false;
                    }
                    if ((stateFlags & 2) && !hasFlag(0x10000)) {
                        CHudManager::s_hudManager->activateScreen();
                        stopStealingVehicle();
                        drivingState = 0;
                        coverFlag = false;
                    }
                    destinationCancelTime = 0;
                }
            } else {
                destinationCancelTime = time;
            }
        } else {
            destinationCancelTime = 0;
        }
    } else {
        destinationCancelTime = 0;
    }
    if (!isDead())
        Character::move(x, y);
}

void Player::_SetTarget(LevelObject* newTarget, bool)
{
    if (target && LevelObject::s_type[target->objectType] == 8)
        reinterpret_cast<NPC*>(target)->notifyTargeted(false, this);
    target = newTarget;
    locked = newTarget != 0;
    if (locked && __builtin_expect(LevelObject::s_type[newTarget->objectType] == 8, 0))
        reinterpret_cast<NPC*>(newTarget)->notifyTargeted(true, this);
    Lock::getInstance()->setTarget(target);
}

// Resets the player and moves it to the nearest respawn point (metatype 183).
void Player::Respawn()
{
    Character::init();
    getAIController()->setBehavior(BehaviorManager::PLAYER);
    setAnimation2(83, 1.0f, false, 6, 125, 0);
    setAnimation2(91, 1.0f, false, 0, 0, 0);
    pendingAnimation = -1;
    CControlManager* controls = Application::GetInstance()->controlManager;
    movementFlags = 0;
    if (!unknown749)
        unknown750 = unknown749;
    else
        unknown750 = false;
    _SetTarget(0, false);
    unknown5a6 = false;
    WantedLevelManager::getInstance()->forceWantedLevel(0);
    health = getMaxHealth();
    reparentToWorld();
    if (vehicle) {
        controls->exitVehicle(true);
        if (CHudManager::s_hudManager->speedometer)
            CHudManager::s_hudManager->speedometer->owner = this;
        vehicle->setDriver(0);
        setVehicle(0);
        lastUsedVehicle = 0;
        ResetPlayerTest(false);
        EnvZoneMgr::Get()->StartAmbientSound();
    }
    SoundManager::getInstance()->stopRadio();

    float nearestDistance = -1.0f;
    LevelObject* nearest = 0;
    for (LevelObject* object = GameObjectManager::s_gom->getObjectList(2)->GetFirst(); object && object->attachedBody;
         object = object->next) {
        if (object->GetMetatype() == 183) {
            const float distance = GetPosition().getDistanceFromSQ(object->GetPosition());
            if (!nearest || distance < nearestDistance) {
                nearest = object;
                nearestDistance = distance;
            }
        }
    }
    if (nearest)
        teleportTo(nearest);

    getWeapon()->show();
    controls->unlock();
    clearPhotoTargets();
    flag47d = true;
    if (marker)
        marker->setVisible(false);
    CHudManager* hud = CHudManager::s_hudManager;
    hud->activateScreen();
    CameraManager::getInstance()->updateUpVector(0.0f);
    if (hud->isInDriveHud() || hud->isInFlyHud())
        Application::GetInstance()->controlManager->exitVehicle(false);
    else if (hud->isInSniperHud() || hud->isInCameraHud())
        Application::GetInstance()->controlManager->exitSniping(false, true);
}

namespace {
// CharacterVehicle.cpp has the same helper; the shifts stay separate so that GCC keeps them.
inline unsigned int withMovementMode(unsigned int flags, unsigned int mode)
{
    const int upperFlags = static_cast<int>(flags) >> 8;
    const unsigned int preservedFlags = static_cast<unsigned int>(upperFlags) << 8;
    return preservedFlags | mode;
}

// Named array because this file does not emit its strings in retail order yet.
const char playerSoundSet[] = "PlayerJohnny";
}

Player::Player()
    : unknown700(0.0f), stealVehicle(0), lastUsedVehicle(0), closestShop(0), moveTarget(0),
      cinematicVehicle(true), unknown715(false), invulnerable(false), moveX(0.0f),
      stopFlag71c(false), destinationCancelTime(0), unknown724(1), unknown728(0),
      speed(0.0f), rich(false), unknown749(false), cash(10000), unknown750(false),
      currentContext(CONTEXT_NONE), coverControl(1), coverRange(4), distanceOnFoot(0), distanceByCarBike(0),
      distanceByChopper(0), distanceByBoat(0), driftDistance(0), jumpDistance(0), unknown7b8(0),
      unknown7bc(0.0f, 0.0f, 0.0f), restorePending(false), savedPosition(0.0f, 0.0f, 0.0f),
      savedMatID(0), savedTriID(0), switchWeaponLocked(false)
{
    weaponInfos = WeaponManager::s_weaponManager->getWeaponInfos();
    memset(contextNodes, 0, sizeof(contextNodes));
    s_player = this;
    Device* device = Application::GetInstance()->device;
    movementFlags = withMovementMode(movementFlags, 1);
    physics = new (playerSourceFile, 1222, 1)
        PhysicAttributes(1, 0, true);
    _SetTarget(0, false);
    b2BodyDef bodyDefinition;
    body = PhysicAttributes::s_world->CreateBody(&bodyDefinition);
    b2CircleDef circle;
    circle.radius = 0.3f;
    circle.restitution = 0.0f;
    circle.density = 1.0f;
    circle.friction = 0.3f;
    circle.filter.categoryBits = 2;
    circle.filter.maskBits = 0xffff;
    circle.filter.groupIndex = physics->index + 1;
    collisionFilter = circle.filter;
    body->CreateShape(&circle);
    body->SetMassFromShapes();
    b2MassData massData;
    massData.I = body->GetInertia();
    massData.center = body->GetLocalCenter();
    massData.mass = 0.01f;
    body->SetMass(&massData);
    createTime = device->timer->getRealTime();
    health = maxHealth = 300;
    flags4 = 3;
    objectType = 254;
    s_type[254] = 11;
    flag47d = true;
    aiController->setBehavior(BehaviorManager::PLAYER);
    faction = 0;
    loaded5d8 = CharacterSFXManager::getInstance()->getSoundSet(playerSoundSet);
}

// Leaves the vehicle without the animation, then puts the current player upright on a random
// sidewalk destination.
void Player::InstantLeaveVehicle()
{
    Player* player = s_player;
    stopDrive();
    aiSetVehicle(vehicle);
    finishedStopDriving();
    EnvZoneMgr::Get()->StartAmbientSound();
    Application* application = Application::GetInstance();
    if (isCurrentPlayer())
        application->controlManager->lock();
    show(false);

    unsigned short triangle;
    unsigned short material = PhysicAttributes::MATERIAL_TYPE_SIDEWALK;
    Vector3 position = PhysicAttributes::GetRandomDestination(material, triangle,
        Vector3(0.0f, 0.0f, 0.0f), 0.0f, 0.0f);
    Character* character = &static_cast<Character&>(*player);
    character->SetPosition(position);

    glitch::core::quaternion rotation;
    // The reference keeps GCC from proving that the vector and rotation do not overlap, as in
    // Character::teleportToNearestTriangle. This fixes the order of the first stores.
    const Vector3& up = Vector3(0.0f, 0.0f, 1.0f);
    const glitch::core::CMatrix4<float>& transform = player->sceneNode->getAbsoluteTransformation();
    rotation.rotationFromTo(up, transform.getUp());
    character->SetRotation(rotation * character->GetRotation());

    player->physics->Init(material, triangle, character->GetPosition());
    PhysicAttributes* physics = player->physics;
    const glitch::core::aabbox3d<float>& box
        = *static_cast<const glitch::core::aabbox3d<float>*>(getBoundingBox());
    position.Z = physics->GetHeight(position, box.MaxEdge.Z - box.MinEdge.Z, 0, false);
    character->SetPosition(position);
    player->_SetTarget(0, true);
    character->goToIdle();
}

void Player::setLastUsedVehicle(Vehicle* car)
{
    if (lastUsedVehicle && (lastUsedVehicle->flags & 0x10000))
        lastUsedVehicle->rent(false);
    lastUsedVehicle = car;
}

void Player::setVehicle(Vehicle* car)
{
    Character::setVehicle(car);
    if (car) {
        if (lastUsedVehicle != car) {
            GameObjectManager::s_gom->RemoveGameObjectOfType(vehicle->getSpawnType());
            GameObjectManager::s_gom->AddGameObjectOfType(17);
            vehicle->setSpawnType(17);
        }
        setLastUsedVehicle(car);
    }
}

void Player::Stop()
{
    stopFlag71c = false;
    stopFlag457 = false;
    stopFlag458 = false;
    stopFlag459 = false;
    stopFlag456 = false;
    stopFlag455 = false;
    if (!isCovered())
        Character::Stop();
    if (vehicle)
        vehicle->Stop();
    body->SetLinearVelocity(b2Vec2(0.0f, 0.0f));
    body->SetAngularVelocity(0.0f);
}

void Player::onObjectKilled(LevelObject* object)
{
    if (LevelObject::s_type[object->objectType] == 8) {
        if (!(object->flags4 & 0x80))
            return;
        if (attachedBody)
            return;
        if (GameObjectManager::isCop((const Character*)object))
            WantedLevelManager::getInstance()->incrementMayhemPoints(9);
        else if (!GameObjectManager::isCritter(object))
            WantedLevelManager::getInstance()->incrementMayhemPoints(8);
    } else if (GameObjectManager::isVehicle(object)) {
        if (__builtin_expect(!(object->flags4 & 0x80), 1))
            return;
        if (attachedBody)
            return;
        if (GameObjectManager::isCop(object))
            WantedLevelManager::getInstance()->incrementMayhemPoints(2);
        else
            WantedLevelManager::getInstance()->incrementMayhemPoints(1);
    }
}

// Header-inline in retail (WEAK). Player::Update calls it out of line there; noinline keeps that call.
inline __attribute__((used, noinline)) void Player::SetSpeed()
{
    speed = static_cast<const b2Body*>(getBody())->GetLinearVelocity().Length();
}

Character* Player::getTargetInSniperScope()
{
    if (!isInSnipingHUD())
        return 0;
    if (getWeapon()->getWeaponType() != 14)
        return 0;
    return getWeapon()->getTargetPointedByWeapon(this);
}

void Player::lockTarget(LevelObject* newTarget, bool force)
{
    if (force) {
        _SetTarget(newTarget, true);
        return;
    }
    if (!lockTime && !isCovered() && !wantToMeleeHit())
        return;
    const unsigned int now = Application::GetInstance()->device->timer->getTime();
    if (__builtin_expect(now >= delockTime + 500, 0)) {
        locking = true;
        target = newTarget;
        if (isCurrentPlayer())
            Lock::getInstance()->setTarget(newTarget);
    }
}

void Player::delockTarget()
{
    if (locking) {
        ITimer* timer = Application::GetInstance()->device->timer;
        unsigned int now = timer->getTime();
        delockTime = now;
        lockTime = now;
        if (isCovered()) {
            lockTime = 0;
        } else {
            if (!animator.isCurrentSubAnimation(121))
                removeSubAnimation(125);
            drawWeapon();
            ITimer* clock = Application::GetInstance()->device->timer;
            lockTime = clock->getTime();
        }
    }
    locked = false;
    locking = false;
    if (isCurrentPlayer())
        Lock::getInstance()->setTarget(0);
    target = 0;
    if (!lockTime)
        canLock = true;
}

void Player::stopDrive()
{
    if (!isCurrentPlayer())
        return;
    delockTarget();
    Vehicle* car = vehicle;
    bool left = car->isLeftDoor(car->getNearestDoorDummy(GetPosition()));
    if (!ScriptManager::getInstance()->isInCinematic() && !vehicle->boatFlag) {
        CameraManager::getInstance()->goToSide(left);
        CHudManager::s_hudManager->deactivateScreen();
    }
    _SetTarget(0, !ScriptManager::getInstance()->isInCinematic());
}

// The null vehicle case comes first and the flag is tested through hasFlag; both give retail's
// block order.
void Player::initDriving(bool value)
{
    lowerWeapon(true);
    if (coverRange == 1)
        coverRange = 4;
    if (isCovered())
        leaveCover();
    unknown715 = value;
    if (ScriptManager::getInstance()->isInCinematic() && value)
        return;
    setNextAnimation(-1, 1, false, 6);
    _SetTarget(0, true);
    delockTarget();
    if (!moveTarget) {
        aiSetVehicle(stealVehicle);
        aiSetIntention(2);
        moveTarget = stealVehicle;
        justStoleCar(moveTarget);
        if (!ScriptManager::getInstance()->isInCinematic()) {
            CameraManager::getInstance()->goBehind(moveTarget);
            CHudManager::s_hudManager->deactivateScreen();
        }
    } else if (!hasFlag(0x10000)) {
        if (!ScriptManager::getInstance()->isInCinematic())
            CHudManager::s_hudManager->activateScreen();
        setAnimation2(83, 1.0f, false, 6, 125, 0);
        justStoleCar(stealVehicle);
        stopStealingVehicle();
    }
}

void Player::leaveCombat()
{
    delockTarget();
    Character::leaveCombat();
}

// The drawWeapon branch comes last: the block between the aim call and the end gives retail's
// branch at the last test.
void Player::updateLockTarget()
{
    Application::GetInstance();
    if (!locked) {
        LevelObject* attackable = getAttackableTarget();
        if (!attackable)
            delockTarget();
        else if (attackable != target)
            lockTarget(attackable, false);
        if (!hasLock()) {
            if (!isInSnipingHUD() && !isInAVehicle() && lockTime && !getWeapon()->isMelee()
                && getWeapon()->getWeaponType() != 15)
                aim(true);
            else
                canLock = true;
            return;
        }
    }
    if (!target || target->isDead() || (locking && !target->isVisibleOnScreen())) {
        delockTarget();
        return;
    }
    if (isCovered())
        return;
    if (aimBlocked)
        return;
    if (lockTime) {
        if (!getWeapon()->isMelee() && getWeapon()->getWeaponType() != 15)
            aim(!isInAVehicle() && !isInSnipingHUD());
    } else {
        drawWeapon();
        lockTime = Application::GetInstance()->device->timer->getTime();
    }
}

void Player::moveTo(LevelObject* destination)
{
    if (isInAVehicle())
        moveOutOfVehicle(true);
    if (GameObjectManager::isVehicle(destination)) {
        Vehicle* car = static_cast<Vehicle*>(destination);
        setVehicle(car);
        stealVehicle = car;
        enteringVehicle = true;
        if (isCurrentPlayer() || !car->driver) {
            if (isCurrentPlayer() && car->driver) {
                car->addPassenger(car->driver);
                car->driver->initAsPassenger();
            }
            drive();
            movementFlags |= 0x800000;
            getVehicle()->startDriving();
        } else {
            initAsPassenger();
            car->addPassenger(this);
            switchWeapon(1, false);
        }
    } else {
        teleportTo(destination);
    }
    if (isCurrentPlayer())
        SpawnPoint::IgnoreIgnoreSpawnRadius(0.25f);
    physics->Init(destination->GetMatID(), destination->GetTriID(), GetPosition());
}

void Player::moveOutOfVehicle(bool animated)
{
    stopDriving(true);
    getOutOfVehicle(true, animated);
    finishedStopDriving();
    cleanDriving();
    stateFlags &= ~4u;
    drivingState = 0;
    resetCollisions();
    stateFlags = 0;
    goToIdle();
    show(false);
}

// Per-frame update: HUD hints, distance and cover statistics, forced exits and deaths, then the
// animation, physics, controls and the nearest-shop prompt.
void Player::Update(int elapsed)
{
    Character::Update(elapsed);
    if (isCurrentPlayer()) {
        if (!unknown669 && canSprint() && isSprinting())
            CHudManager::s_hudManager->showSprint();
        else
            CHudManager::s_hudManager->hideSprint(false);

        if (s_collectibleTimer > 0)
            s_collectibleTimer -= elapsed;
        else
            MenuManager::getInstance()->setText(MenuManager::TEXT_COLLECTIBLE, -1, 0);

        if (!isBeyondReach() && WantedLevelManager::getInstance()->wantedLevel == 5)
            AchievementManager::s_achievementManager->recordWantedLevel(5);

        if (!isInAVehicle()) {
            const float distance = (GetPosition() - unknown7bc).getLength();
            if (distance < 300.0f && distance > 0.0f)
                addDistanceTravelled(distance, 0);
        } else if (GameObjectManager::isMoto(vehicle) && vehicle->boatFlag && vehicle->isCompletelyGrounded()) {
            CameraManager::getInstance()->updateUpVector(0.0f);
            if (vehicle->isDoorClear(true, static_cast<b2Body*>(const_cast<void*>(getBody()))))
                stopDriving(true);
            else if (vehicle->isDoorClear(false, static_cast<b2Body*>(const_cast<void*>(getBody()))))
                stopDriving(false);
            else
                teleportToNearestTriangle(PhysicAttributes::MATERIAL_TYPE_SIDEWALK);
        }
        unknown7bc = GetPosition();

        if (isCovered()) {
            unknown7b8 += elapsed;
            if (unknown7b8 > 60000) {
                unknown7b8 = 0;
                AchievementManager::s_achievementManager->recordTimeInCover(1);
            }
        }

        if (g_tweakPlayerHealth)
            health = g_tweakedPlayerHealth;
        g_tweakedPlayerHealth = health;

        Application* application = Application::GetInstance();
        Device* device = application->device;
        isCovered();
        if (!Application::GetInstance()->controlManager->isInTransition() && !unknown669 && isFree()
            && !hasFlag(0x2000))
            updateLockTarget();

        const unsigned int now = device->timer->getRealTime();
        const int step = now - createTime;

        if (isInAVehicle() && vehicle->boatFlag) {
            const float height = vehicle->GetPosition().Z;
            if ((LevelObject::s_type[vehicle->objectType] == 4 && height < 200.0f)
                || (vehicle->isLowVehicle() && height < 200.0f)
                || (vehicle->isHiVehicle() && height < 200.0f))
                applyDamage(1, 5, 0);
        }
        if (*physics->material == PhysicAttributes::MATERIAL_TYPE_DEATH_WATER)
            health = 0;
        if (isBeyondReach())
            WantedLevelManager::getInstance()->forceWantedLevel(0);

        body->SetAngularVelocity(0.0f);
        if (isInSnipingHUD())
            updateAnim(static_cast<float>(step));
        if (!hasFlag(0x800)) {
            if (coverRange == 1 && coverPending) {
                coverRange = 2;
                toggleInCover();
            }
            if (!cinematicVehicle)
                finishedStopDriving();
            if (!sceneNode->isVisible())
                sceneNode->setVisible(true);
            updateAnim(static_cast<float>(step));
            for (b2Shape* shape = static_cast<const b2Body*>(getBody())->m_shapeList; shape; shape = shape->m_next)
                PhysicAttributes::s_world->Refilter(shape);
            updatePhysic(step);
        } else if (vehicle && sceneNode->isVisible() && animationInfo.node->isVisible()) {
            animationInfo.node->setVisible(false);
        }

        application->controlManager->update();
        if (flags4 & 0x10)
            speed = vehicle->getSpeed();
        else
            SetSpeed();

        CHudManager* hud = CHudManager::s_hudManager;
        if (closestShop && !stealVehicle) {
            const float range = static_cast<float>(closestShop->getRadius() * closestShop->getRadius());
            const float distance = closestShop->GetPosition().getDistanceFromSQ(GetPosition());
            if (range > distance) {
                if (!hud->isNearShop())
                    hud->nearShop();
            } else if (hud->isNearShop()) {
                hud->notNearShop();
                closestShop = 0;
            }
        } else if (hud->isNearShop()) {
            hud->notNearShop();
            closestShop = 0;
        }
        createTime = now;
    } else {
        body->SetAngularVelocity(0.0f);
        updateAnim(static_cast<float>(elapsed));
        updatePhysic(elapsed);
    }
}

void Player::disable()
{
    if (!isEnabled() || this == s_player)
        return;
    if (getVehicle())
        moveOutOfVehicle(false);
    hide();
    Character::disable();
    setWeapon(1);
}

void Player::die(bool first, bool second)
{
    WeaponManager::s_weaponManager->lockWeapon(4, *s_player->getWeaponInfos());
    Stop();
    leaveCombat();
    if (isInSnipingHUD())
        Application::GetInstance()->controlManager->exitSniping(true, false);
    Character::die(first, second);
    if (isCurrentPlayer())
        CHudManager::s_hudManager->hide();
}
