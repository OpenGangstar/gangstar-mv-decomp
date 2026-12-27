// Weapon.cpp: one source for the retail translation unit Weapon.cpp (STT_FILE #4351),
// verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the Weapon bodies of the
// former per-function units (WeaponAccessors.cpp, WeaponAnimCallback.cpp,
// WeaponClassification.cpp, WeaponNodeQueries.cpp, WeaponQueries.cpp, WeaponReadiness.cpp,
// WeaponShootSounds.cpp, WeaponTargetingDebug.cpp, WeaponVisibility.cpp,
// CombatWeaponCtor.cpp, CombatWeaponReload.cpp, WeaponDrawMuzzleFlash.cpp and the Weapon
// members of CombatWeaponBasics.cpp) on one class view.
//
// Reconstructed from Miami retail assembly. WCH Weapon.cpp (gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, MIT; see ../world/WCH-LICENSE.txt) was used as
// the naming reference for the accessors, the anim callback and show/hide; Miami's
// shootFromCar is an empty body. The destructors absorb the former bespoke-profile unit
// (WeaponDestructors.cpp); defining ~Weapon, Weapon's first virtual, emits _ZTV6Weapon,
// declared as a COMDAT referrer (got-tools v3.7.6).
// Offsets are those of the retail loads and stores; gaps are unobserved padding. No
// complete object size is claimed.

extern "C" void* memset(void* dest, int value, unsigned int size);
extern "C" double sqrt(double);
extern "C" double cos(double);
extern "C" float acosf(float);
extern "C" long lrand48();
extern "C" unsigned int strlen(const char* text);
extern "C" char* strcpy(char* destination, const char* source);
extern "C" float sinf(float value);

void* CustomAlloc(unsigned int size, const char* file, int line, int kind);

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    vector3d operator+(const vector3d& other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
    vector3d& operator-=(const vector3d& other) { X -= other.X; Y -= other.Y; Z -= other.Z; return *this; }
    vector3d& normalize();
    T dotProduct(const vector3d& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLength() const { return static_cast<T>(sqrt(static_cast<double>(X * X + Y * Y + Z * Z))); }
};
template<class T> inline vector3d<T> operator*(T scale, const vector3d<T>& v)
{
    return vector3d<T>(scale * v.X, scale * v.Y, scale * v.Z);
}
template<class T> inline const T& min_(const T& a, const T& b) { return a < b ? a : b; }
template<class T> inline const T& max_(const T& a, const T& b) { return a < b ? b : a; }
template<class T> inline const T clamp(const T& value, const T& low, const T& high)
{
    return min_(max_(value, low), high);
}
template<class T> class position2d {
public:
    position2d() : X(0), Y(0) {}
    position2d(const position2d& other) : X(other.X), Y(other.Y) {}

    T X, Y;
};
template<class T> class line3d {
public:
    vector3d<T> start, end;
};
template<class T> class CMatrix4 {
public:
    T M[16];
};
class quaternion;
}

class IReferenceCounted {
public:
    void grab() const { ++ReferenceCounter; }
    bool drop() const;

private:
    void* debugName;
    mutable int ReferenceCounter;   // +4
};

namespace io { class IAttributes; class SAttributeReadWriteOptions; }

namespace video {
class IVideoDriver;
struct SColor {
    unsigned char r, g, b, a;
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
        : r(red), g(green), b(blue), a(alpha) {}
};
}

namespace scene {
class ITimelineController;
typedef void (*AnimCallback)(ITimelineController* controller, void* userData);

class ITimelineController {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void setCurrentTime(int time);                   // +12
    virtual void slot4(); virtual void slot5(); virtual void slot6();
    virtual void slot7(); virtual void slot8(); virtual void slot9();
    virtual void slot10(); virtual void slot11(); virtual void slot12();
    virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void setLoop(bool loop);                         // +64

    void setAnimCallback(AnimCallback cb, void* data) { callback = cb; userData = data; }

    int unknown4;
    AnimCallback callback;          // +8
    void* userData;                 // +12
    int startTime;                  // +16
    int endTime;                    // +20
};

class ISceneNodeAnimator {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16();
    virtual ITimelineController* getTimelineController();   // +68
};

// Minimal STLport list view: the walk in size() survives as an empty loop.
struct AnimatorListNode {
    AnimatorListNode* next;
    AnimatorListNode* prev;
    ISceneNodeAnimator* data;
};

struct AnimatorList {
    AnimatorListNode* next;
    AnimatorListNode* prev;

    const AnimatorListNode* begin() const { return next; }
    const AnimatorListNode* end() const { return (const AnimatorListNode*)this; }
    int size() const
    {
        int count = 0;
        const AnimatorListNode* it = begin();
        const AnimatorListNode* last = end();
        while (it != last) {
            it = it->next;
            ++count;
        }
        return count;
    }
    bool empty() const { return next == (const AnimatorListNode*)this; }
    ISceneNodeAnimator* front() const { return next->data; }
};

class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void*);
    virtual unsigned int getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const void*);
    virtual const void* getBoundingBox() const;
    virtual const void* getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;    // +56
    virtual void setAbsoluteTransformation(core::CMatrix4<float>&);
    virtual core::CMatrix4<float> getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::CMatrix4<float>&);
    virtual void setVisible(bool visible);                                     // +72
    virtual void slot19(); virtual void slot20(); virtual void slot21();
    virtual void slot22();
    virtual void addChild(ISceneNode* child);                                  // +92
    virtual void attachChild(ISceneNode* child);                               // +96
    virtual void slot25();
    virtual void remove();                                                     // +104
    virtual void slot27(); virtual void slot28(); virtual void slot29();
    virtual void slot30(); virtual void slot31(); virtual void slot32();
    virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36();
    virtual void setScale(const core::vector3d<float>& scale);                 // +148
    virtual void slot38(); virtual void slot39(); virtual void slot40();
    virtual void slot41(); virtual void slot42(); virtual void slot43();
    virtual void slot44(); virtual void slot45();
    virtual void updateAbsolutePosition(bool recursive);                       // +184

    core::vector3d<float> getAbsolutePosition() const;
    ISceneNode* getSceneNodeFromUID(const char* uid);
    const AnimatorList& getAnimators() const;
};
}

namespace collada {
class CColladaFactory;
class CColladaDatabase {
public:
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* file,
        bool shared, CColladaFactory* factory);
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* file,
        CColladaFactory* factory);
    static CColladaFactory DefaultFactory;
};
}
}

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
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

typedef glitch::core::vector3d<float> Vector3;


using glitch::scene::ISceneNode;
using glitch::scene::ITimelineController;

class ITimer {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual unsigned int getTime();         // +16
};

class ICameraSceneNode;

class ISceneCollisionManager {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4();
    virtual glitch::core::line3d<float> getRayFromScreenCoordinates(
        glitch::core::position2d<int> position, ICameraSceneNode* camera);              // +20
};

struct SceneManager {
    int unknown00;
    ISceneNode* rootSceneNode;              // +0x04
    unsigned char unknown08[0x2c - 0x08];
    ISceneCollisionManager* collisionManager; // +0x2c
};

struct Device {
    unsigned char unknown00[0x10];
    glitch::video::IVideoDriver* driver;    // +0x10
    unsigned char unknown14[0x1c - 0x14];
    SceneManager* sceneManager;             // +0x1c
    ITimer* timer;                          // +0x20
};

class CLightFactory {
public:
    static glitch::collada::CColladaFactory* getInstance();
};

class Application {
public:
    static Application* GetInstance();
    void getScreenCenter(glitch::core::position2d<int>& center) const;

    unsigned char unknown00000[0x179bc];
    Device* device;                         // +0x179bc
};

class SoundManager {
public:
    static SoundManager* getInstance();
    int fireAndForget(int sound, const Vector3* position, bool loop, int flags);
    void stop(int sound, int handle, float fade);
    int playEx(int sound, const Vector3* position, bool loop, float volume, int fade, bool flag,
               float pitch, void (*callback)());
    void setSourcePos(int sound, int handle, const Vector3& position);

    int playLoop(int sound, const Vector3* position)
    {
        unknown27c = true;
        const int handle = playEx(sound, position, true, 1.0f, 0, true, 1.0f, 0);
        unknown27c = false;
        return handle;
    }

    unsigned char unknown000[0x27c];
    bool unknown27c;                        // +0x27c, set around playEx
};

class CameraManager {
public:
    static CameraManager* getInstance();
    const Vector3& getPosition() const;
    const Vector3& getLookAt() const;
    float getFOV() const;

    ICameraSceneNode* camera;               // +0
};

struct PhotoState {
    unsigned char unknown00[0x58];
    bool shotTaken;                         // +0x58
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

    unsigned char unknown00[0x84];
    PhotoState* photo;                      // +0x84
};

class BulletTraceManager {
public:
    void PlayBulletTrace(const Vector3& start, const Vector3& end, bool showImpact, const Vector3& normal);
};

class GS3DStuff {
public:
    static BulletTraceManager* GetBulletManager();
    static void draw3DLineBuffered(const Vector3& start, const Vector3& end,
                                   glitch::video::SColor color);
};

class Weapon;
class Character;

struct WeaponInfos {
    Weapon* weapons[16];
};

class AchievementManager {
public:
    void recordWeapon(int weapon, bool locked);
    static AchievementManager* s_achievementManager;
};

class WeaponManager {
public:
    bool areAmmoUnlimited(WeaponInfos& infos) const;
    int getAmmo(int type, WeaponInfos& infos);
    void setAmmo(int type, int ammo, WeaponInfos& infos);
    static WeaponManager* s_weaponManager;
};

// Partial views of the level data records; the fields without a known use keep their offset.
namespace Structs {
struct GameObjectBasic {
    unsigned char unknown00[0x18];
    const char* sceneName;          // +0x18
    unsigned char unknown1c[0x40 - 0x1c];
};

struct Weapon : public GameObjectBasic {
    int ammoType;                   // +0x40
    int angle;                      // +0x44
    int clipSize;                   // +0x48
    int cone;                       // +0x4c, degrees
    int value50;                    // +0x50
    int damage;                     // +0x54, shared by all bullets of a shot
    int dryShootFrequency;          // +0x58
    int value5c;                    // +0x5c
    int value60;                    // +0x60
    char* flashName;                // +0x64
    bool automatic;                 // +0x68
    bool isDouble;                  // +0x69
    unsigned char unknown6a;
    bool twoHanded;                 // +0x6b
    int value6c;                    // +0x6c
    int bulletCount;                // +0x70
    int range;                      // +0x74
    int shootFrequency;             // +0x78
    int value7c;                    // +0x7c
    int weaponType;                 // +0x80
};
}

class LevelObject;

struct b2Body {
    unsigned char unknown00[0x90];
    LevelObject** userData;         // +0x90
};

struct b2Shape {
    unsigned char unknown00[0x0c];
    b2Body* body;                   // +0x0c
};

class LevelObject {
public:
    LevelObject();
    void Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory);
    virtual ISceneNode* grabSceneNode(int, void***);                      // 0
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);                               // 5
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;                             // 10
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual int getTargetingOffset() const;                               // 15
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();                                           // 20
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vector3 GetPosition() const;                                  // 23, +92
    virtual Vector3 GetRotation() const;
    virtual Vector3 GetRight() const;                                     // 25
    virtual Vector3 GetFront() const;                                     // 26, +104
    virtual void SetPosition(const Vector3&);
    virtual void SetRotation(const Vector3&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);                                    // 30
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;                                       // 35
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int);                                             // 40
    virtual void Stop();
    virtual void enable();
    virtual void disable();
    virtual void init();
    virtual void clean();                                                 // 45
    virtual bool applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);                     // 50
    virtual void playSFX(int);

    bool isVisibleOnScreen();
    bool isEnabled() const;
    int GetMetatype();
    bool TestRay(const Vector3& start, const Vector3& direction, bool, bool, bool,
                 Vector3* hitPosition, Vector3* hitNormal, b2Shape** hitShape, Vector3*);

    static signed char s_type[];

    unsigned short flags;           // +0x04
    unsigned char unknown06[0x0c - 0x06];
    LevelObject* next;              // +0x0c
    ISceneNode* sceneNode;          // +0x10
    unsigned char unknown14[0x1c - 0x14];
    char* name1c;                   // +0x1c
    unsigned char unknown20[0x24 - 0x20];
    unsigned char type;             // +0x24
    unsigned char unknown25[0x2c - 0x25];
    int value2c;                    // +0x2c
    union {
        Weapon* owner;              // +0x30, projectiles
        int value30;                // +0x30, weapons
    };
    int value34;                    // +0x34
};

class Rocket : public LevelObject {
public:
    void setLauncher(Character* character);
    void launch(Vector3 direction);
};

// The guided flight fields of Grenade and Molotov are laid out differently. Names inferred from use.
class Grenade : public LevelObject {
public:
    void startTimer();
    void setLauncher(Character* character);
    void launch(Vector3 direction, Vector3 position, bool detonate);
    void setTarget(const Vector3& position)
    {
        target = position;
        hasTarget = true;
    }

    unsigned char unknown38[0x58 - 0x38];
    int explosionType;              // +0x58
    unsigned char unknown5c[0x62 - 0x5c];
    bool hasTarget;                 // +0x62
    unsigned char unknown63[0x88 - 0x63];
    Vector3 target;                 // +0x88
};

class Molotov : public LevelObject {
public:
    void setLauncher(Character* character);
    void launch(Vector3 direction, Vector3 position, bool detonate);
    void setTarget(const Vector3& position)
    {
        target = position;
        hasTarget = true;
    }

    unsigned char unknown38[0x58 - 0x38];
    int explosionType;              // +0x58
    unsigned char unknown5c[0x66 - 0x5c];
    bool hasTarget;                 // +0x66
    unsigned char unknown67[0x8c - 0x67];
    Vector3 target;                 // +0x8c
};

class GameObjectManager {
public:
    static bool isCharacter(const LevelObject* object);
    LevelObject* CreateGameObjectFromMetatype(int metatype);
    LevelObject* GetFirst(int type);
    void AddGameObjectOfType(int type);
    static GameObjectManager* s_gom;
};

class Character : public LevelObject {
public:
    // LevelObject's slots 0-51 come first; getVehicle is slot 67.
    virtual void unknownSlot52(); virtual void unknownSlot53();
    virtual void unknownSlot54(); virtual void unknownSlot55(); virtual void unknownSlot56();
    virtual void unknownSlot57(); virtual void unknownSlot58(); virtual void unknownSlot59();
    virtual void unknownSlot60(); virtual void unknownSlot61(); virtual void unknownSlot62();
    virtual void unknownSlot63(); virtual void unknownSlot64(); virtual void unknownSlot65();
    virtual void unknownSlot66();
    virtual LevelObject* getVehicle();      // +268
    virtual bool isCrouching();             // +272; name inferred
    virtual void unknownSlot69(); virtual void unknownSlot70();
    virtual void unknownSlot71(); virtual void unknownSlot72();
    virtual void unknownSlot73(); virtual void unknownSlot74();
    virtual void unknownSlot75(); virtual void unknownSlot76();
    virtual void unknownSlot77(); virtual void unknownSlot78();
    virtual Weapon* getCurrentWeapon();     // +316
    virtual void unknownSlot80(); virtual void unknownSlot81();
    virtual void unknownSlot82(); virtual void unknownSlot83();
    virtual void unknownSlot84(); virtual void unknownSlot85();
    virtual void unknownSlot86(); virtual void unknownSlot87();
    virtual void unknownSlot88(); virtual void unknownSlot89();
    virtual void unknownSlot90(); virtual void unknownSlot91();
    virtual void unknownSlot92();
    virtual bool isInSnipingHUD();          // +372

    bool isInAVehicle() const;
    bool isPlayer() const;
    bool isCurrentPlayer() const;
    float getSpread() { return isCrouching() ? crouchingSpread : standingSpread; }
    void setOnFire();
    void showBloodSplash(const Vector3& position, const Vector3& normal);

    unsigned char unknown38[0x2e8 - 0x38];
    ISceneNode* bodyNode;           // +0x2e8
    unsigned char unknown2ec[0x2f4 - 0x2ec];
    ISceneNode* headNode;           // +0x2f4
    unsigned char unknown2f8[0x598 - 0x2f8];
    int faction;                    // +0x598
    unsigned char unknown59c[0x64c - 0x59c];
    LevelObject* target;            // +0x64c
    unsigned char unknown650[0x6c4 - 0x650];
    float reactionTime;             // +0x6c4
    float standingSpread;           // +0x6c8
    float crouchingSpread;          // +0x6cc
    unsigned char unknown6d0[0x6e4 - 0x6d0];
    bool unknown6e4;                // +0x6e4, setOnFire is skipped when set
};

// Partial view: the player starts with a 4-byte primary base, so its Character part is at +4.
class PlayerPrimary {
public:
    virtual void unknownPlayerSlot0();
    virtual void unknownPlayerSlot1();
    virtual void unknownPlayerSlot2();
    virtual void unknownPlayerSlot3();
    virtual void unknownPlayerSlot4();
    virtual void unknownPlayerSlot5();
    virtual void unknownPlayerSlot6();
    virtual void unknownPlayerSlot7();
    virtual void unknownPlayerSlot8();
    virtual void unknownPlayerSlot9();
    virtual void unknownPlayerSlot10();
    virtual void unknownPlayerSlot11();
    virtual void unknownPlayerSlot12();
    virtual void unknownPlayerSlot13();
    virtual void unknownPlayerSlot14();
    virtual void unknownPlayerSlot15();
    virtual void unknownPlayerSlot16();
    virtual LevelObject* getWeapon();           // slot 17, +68
    virtual void unknownPlayerSlot18();
    virtual void unknownPlayerSlot19();
    virtual void unknownPlayerSlot20();
    virtual void unknownPlayerSlot21();
    virtual void unknownPlayerSlot22();
    virtual void unknownPlayerSlot23();
    virtual void unknownPlayerSlot24();
    virtual void unknownPlayerSlot25();
    virtual void unknownPlayerSlot26();
    virtual void unknownPlayerSlot27();
    virtual void unknownPlayerSlot28();
    virtual void unknownPlayerSlot29();
    virtual void unknownPlayerSlot30();
    virtual void unknownPlayerSlot31();
    virtual void unknownPlayerSlot32();
    virtual void unknownPlayerSlot33();
    virtual void unknownPlayerSlot34();
    virtual void unknownPlayerSlot35();
    virtual WeaponInfos* getWeaponInfos();      // slot 36, +144
};

class Player : public PlayerPrimary, public Character {
public:
    static Player* s_player;
};

enum PhotoResult {
    PHOTO_GOOD = 0x10000,
    PHOTO_BLOCKED = 0x20000,
    PHOTO_OFF_SCREEN = 0x40000,
    PHOTO_BAD_ANGLE = 0x80000,
    PHOTO_TOO_FAR = 0x100000,
    PHOTO_MASK = 0x1e0000
};

class NPC : public Character {
public:
    unsigned char unknown6e8[0x6fc - 0x6e8];
    unsigned int photoFlags;        // +0x6fc
};

class Weapon : public LevelObject {
public:
    virtual ~Weapon();
    virtual Vector3 GetFront() const;
    virtual void debug(glitch::video::IVideoDriver* driver);
    virtual void AOEDamage(LevelObject*, Vector3, Vector3, float, float, int);

    Weapon();
    void Load(const Structs::Weapon& data);
    static bool s_loadGatlingFlash;

    Vector3 getSecondWeaponFront() const;
    void shootFromCar(bool flag, const Vector3& start, const Vector3& direction, Vector3& result);
    int getWeaponType() const;
    int getAmmoType() const;
    int getClipSize() const;
    int getAngle() const;
    int getClip() const;
    int getRange() const;
    int getRangeSQ() const;
    float getCone() const;
    int getDamage() const;
    int getShootfrequency() const;
    int getDryShootfrequency() const;
    bool isLocked() const;
    void setClipSize(int value);
    void setClip(int value);
    bool isDouble() const;
    bool isTwoHanded() const;
    bool isGun() const;
    bool isAutomatic() const;
    bool isProjectile() const;
    bool isMelee() const;
    bool isGrenade() const;
    void show();
    void hide();
    bool isReady(float multiplier);
    void unlock();
    void lock();
    void reload(WeaponInfos* infos);
    void reloadMolotov(WeaponInfos* infos);
    void reloadGrenade(WeaponInfos* infos);
    void reloadRocket(WeaponInfos* infos);
    bool hasAmmo(WeaponInfos* infos) const;
    Vector3 getSecondWeaponPosition() const;
    Character* getTargetPointedByWeapon(Character* character);
    void playStartShootSound(Vector3 position) const;
    void startGrenadeTimer();
    void stopShootSound();
    void playDrySound(Character* character);
    void playReloadSound(Character* character);
    void playShootSound(Character* character);
    void photo(Character* photographer);
    void shoot(Character* shooter, Vector3 position, Vector3 direction, bool detonate);
    bool shoot(Character* shooter, bool aimed);
    void drawMuzzleFlash(ISceneNode* node, ITimelineController* controller);
    void loadGatlingFlash(const char* file, ISceneNode* parent, ISceneNode*& flash,
        ITimelineController*& controller);
    void loadWeaponFlash(const char* file, ISceneNode* parent, ISceneNode*& flash,
        ITimelineController*& controller);

    int weaponType;                         // +0x38
    int clipSize;                           // +0x3c
    int angle;                              // +0x40
    int clip;                               // +0x44
    int range;                              // +0x48
    float cone;                             // +0x4c
    int bulletCount;                        // +0x50
    int damage;                             // +0x54
    int shootFrequency;                     // +0x58
    int dryShootFrequency;                  // +0x5c
    int ammoType;                           // +0x60
    unsigned int weaponFlags;               // +0x64
    unsigned int lastShotTime;              // +0x68
    unsigned int value6c;                   // +0x6c
    int value70;                            // +0x70
    unsigned int shootDelay;                // +0x74, milliseconds
    unsigned int lastDelayedShotTime;       // +0x78
    Rocket* rocket;                         // +0x7c
    Grenade* grenade;                       // +0x80
    Molotov* molotov;                       // +0x84
    int shootSoundHandle;                   // +0x88
    ISceneNode* gatlingFlash;               // +0x8c
    ITimelineController* gatlingController; // +0x90
    ISceneNode* secondNode;                 // +0x94
    ISceneNode* secondEffect;               // +0x98
    ITimelineController* secondController;  // +0x9c
    unsigned char unknowna0;
    bool locked;                            // +0xa1
    bool automatic;                         // +0xa2
    bool dryShotPending;                    // +0xa3
};

class Vehicle : public LevelObject {
public:
    void setFireSwitch(bool on);
};

class FactionsManager {
public:
    static FactionsManager* getInstance();
    bool isFriendly(int first, int second);
};

struct b2Vec2 {
    float x, y;
};

struct b2AABB {
    b2Vec2 lowerBound;
    b2Vec2 upperBound;
};

class b2World {
public:
    int Query(const b2AABB& bounds, b2Shape** shapes, int maxCount);
};

class PhysicAttributes {
public:
    static b2World* s_world;
};

void WepaonAnimCallback(ITimelineController* controller, void* userData);
void dropAllInOne(ISceneNode* node);
void WeaponFlameAnimCallback(ITimelineController* controller, void* userData);

// ---------------------------------------------------------------------------
// Definitions, in retail address order.

Vector3 Weapon::getSecondWeaponFront() const
{
    const float* m = secondNode->getAbsoluteTransformation().M;
    return Vector3(m[0], m[1], m[2]);
}

void WepaonAnimCallback(ITimelineController*, void* data)
{
    static_cast<ISceneNode*>(data)->setVisible(false);
}

void Weapon::shootFromCar(bool, const Vector3&, const Vector3&, Vector3&)
{
}

int Weapon::getWeaponType() const { return weaponType; }
int Weapon::getAmmoType() const { return ammoType; }
int Weapon::getClipSize() const { return clipSize; }
int Weapon::getAngle() const { return angle; }
int Weapon::getClip() const { return clip; }
int Weapon::getRange() const { return range; }
int Weapon::getRangeSQ() const { return range * range; }
float Weapon::getCone() const { return cone; }
int Weapon::getDamage() const { return damage; }
int Weapon::getShootfrequency() const { return shootFrequency; }
int Weapon::getDryShootfrequency() const { return dryShootFrequency; }
bool Weapon::isLocked() const { return locked; }
void Weapon::setClipSize(int value) { clipSize = value; }
void Weapon::setClip(int value) { clip = value; }

void WeaponFlameAnimCallback(ITimelineController*, void* data)
{
    Weapon* weapon = static_cast<Weapon*>(data);
    if (weapon->getClip() == 1)
        weapon->setClip(0);
}

bool Weapon::isDouble() const
{
    return (weaponFlags & 1u) != 0;
}

bool Weapon::isTwoHanded() const { return (weaponFlags & 4) != 0; }

bool Weapon::isGun() const
{
    const int type = weaponType;
    return type == 3 || type == 5 || type == 8 || type == 7 ||
           type == 9 || type == 6 || type == 11 || type == 10 ||
           type == 13 || type == 12 || type == 14;
}

bool Weapon::isAutomatic() const
{
    return isGun() ? automatic : false;
}

bool Weapon::isProjectile() const
{
    return static_cast<unsigned int>(weaponType) - 11u < 3u;
}

bool Weapon::isMelee() const
{
    return static_cast<unsigned int>(weaponType - 1) <= 1u;
}

bool Weapon::isGrenade() const
{
    return static_cast<unsigned int>(weaponType - 12) <= 1u;
}

void Weapon::show()
{
    if ((flags & 2u) && (isGun() || isProjectile() || getWeaponType() == 2)) {
        sceneNode->setVisible(true);
        if (isDouble())
            secondNode->setVisible(true);
    }
}

void Weapon::hide()
{
    if (isGun() || isProjectile() || getWeaponType() == 2) {
        sceneNode->setVisible(false);
        if (isDouble())
            secondNode->setVisible(false);
    }
}

Vector3 Weapon::GetFront() const
{
    return -LevelObject::GetRight();
}

bool Weapon::isReady(float multiplier)
{
    if (isAutomatic())
        multiplier = 1.0f;
    if (isProjectile() && !rocket && !grenade && !molotov)
        return false;
    int frequency = getShootfrequency();
    unsigned int now = Application::GetInstance()->device->timer->getTime();
    float delay = 1000.0f / (static_cast<float>(frequency) * multiplier);
    float elapsed = static_cast<float>(now - lastShotTime);
    return elapsed >= delay;
}

void Weapon::unlock()
{
    AchievementManager::s_achievementManager->recordWeapon(getWeaponType(), false);
    locked = false;
}

void Weapon::lock()
{
    AchievementManager::s_achievementManager->recordWeapon(getWeaponType(), true);
    locked = true;
}

void Weapon::reloadMolotov(WeaponInfos* infos)
{
    if (molotov)
        return;
    if (getClip() <= 0 && infos && !WeaponManager::s_weaponManager->areAmmoUnlimited(*infos))
        return;
    flags |= 2;
    show();
    molotov = static_cast<Molotov*>(GameObjectManager::s_gom->CreateGameObjectFromMetatype(158));
    ISceneNode* bone = sceneNode->getSceneNodeFromUID("flash_dummy_gun-node");
    if (bone) {
        bone->addChild(molotov->sceneNode);
        molotov->sceneNode->grab();
        molotov->sceneNode->setVisible(true);
        molotov->sceneNode->setScale(Vector3(0.01f, 0.01f, 0.01f));
    }
    molotov->owner = this;
    GameObjectManager::s_gom->AddGameObjectOfType(LevelObject::s_type[molotov->type]);
}

void Weapon::reloadGrenade(WeaponInfos* infos)
{
    if (grenade)
        return;
    if (getClip() <= 0 && infos && !WeaponManager::s_weaponManager->areAmmoUnlimited(*infos))
        return;
    flags |= 2;
    show();
    grenade = static_cast<Grenade*>(GameObjectManager::s_gom->CreateGameObjectFromMetatype(123));
    ISceneNode* bone = sceneNode->getSceneNodeFromUID("flash_dummy_gun-node");
    if (bone) {
        bone->addChild(grenade->sceneNode);
        grenade->sceneNode->grab();
        grenade->sceneNode->setVisible(true);
        grenade->sceneNode->setScale(Vector3(0.01f, 0.01f, 0.01f));
    }
    grenade->owner = this;
    GameObjectManager::s_gom->AddGameObjectOfType(LevelObject::s_type[grenade->type]);
}

void Weapon::reloadRocket(WeaponInfos* infos)
{
    if (rocket)
        return;
    if (getClip() <= 0 && infos && !WeaponManager::s_weaponManager->areAmmoUnlimited(*infos))
        return;
    rocket = static_cast<Rocket*>(GameObjectManager::s_gom->CreateGameObjectFromMetatype(185));
    ISceneNode* bone = sceneNode->getSceneNodeFromUID("rocket_dummy_gun-node");
    if (bone) {
        bone->addChild(rocket->sceneNode);
        rocket->sceneNode->grab();
        rocket->sceneNode->setVisible(true);
    }
    rocket->owner = this;
    GameObjectManager::s_gom->AddGameObjectOfType(LevelObject::s_type[rocket->type]);
}

bool Weapon::hasAmmo(WeaponInfos* infos) const
{
    if (!infos)
        return true;
    WeaponManager* manager = WeaponManager::s_weaponManager;
    if (manager->areAmmoUnlimited(*infos))
        return true;
    return manager->getAmmo(getAmmoType(), *infos) > 0;
}

template <class T> inline const T& min_(const T& a, const T& b) { return a < b ? a : b; }

void Weapon::reload(WeaponInfos* infos)
{
    if (!infos) {
        clip = clipSize;
        return;
    }
    WeaponManager* manager = WeaponManager::s_weaponManager;
    int ammo = manager->getAmmo(getAmmoType(), *infos);
    if (static_cast<unsigned int>(weaponType - 11) <= 2u) {
        if ((ammo > 0 || manager->areAmmoUnlimited(*infos)) && clip == 0) {
            clip = 1;
            ammo--;
        }
    } else {
        if (manager->areAmmoUnlimited(*infos)) {
            clip = clipSize;
        } else {
            const int count = min_(ammo, clipSize - clip);
            clip += count;
            ammo -= count;
        }
    }
    manager->setAmmo(getAmmoType(), ammo, *Player::s_player->getWeaponInfos());
}

Vector3 Weapon::getSecondWeaponPosition() const
{
    return secondNode->getAbsolutePosition();
}

// Casts a ray from the camera along the view direction over the weapon's range.
// The result is held as a LevelObject and converted at the return; this gives retail's block order.
Character* Weapon::getTargetPointedByWeapon(Character* character)
{
    Vector3 start = CameraManager::getInstance()->getPosition();
    Vector3 direction = CameraManager::getInstance()->getLookAt() - start;
    direction.normalize();
    Vector3 hitPoint(0.0f, 0.0f, 0.0f);
    Vector3 hitNormal(0.0f, 0.0f, 0.0f);
    b2Shape* shape = 0;
    character->TestRay(start, static_cast<float>(getRange()) * direction, false, true, false,
                       &hitPoint, &hitNormal, &shape, 0);
    LevelObject* object = shape && shape->body->userData ? *shape->body->userData : 0;
    return static_cast<Character*>(object);
}

// Damages every enabled object around position that lies inside the cone of the given half angle
// (degrees) around direction. The damage falls off linearly with the distance to the source.
void Weapon::AOEDamage(LevelObject* source, Vector3 position, Vector3 direction, float radius,
                       float angle, int damage)
{
    b2World* world = PhysicAttributes::s_world;
    b2Shape* shapes[100] = {0};
    b2AABB bounds;
    bounds.lowerBound.x = (position.X - radius) / 100.0f;
    bounds.lowerBound.y = (position.Y - radius) / 100.0f;
    bounds.upperBound.x = (position.X + radius) / 100.0f;
    bounds.upperBound.y = (position.Y + radius) / 100.0f;
    world->Query(bounds, shapes, 100);

    for (int i = 0; i < 100; ++i) {
        if (!shapes[i])
            break;
        LevelObject** data = shapes[i]->body->userData;
        if (!data || !*data || *data == source)
            continue;
        if (source && GameObjectManager::isCharacter(source)
            && GameObjectManager::isCharacter(*data)
            && FactionsManager::getInstance()->isFriendly(
                   static_cast<Character*>(*data)->faction,
                   static_cast<Character*>(source)->faction))
            continue;
        LevelObject* object = *data;
        if (object->isEnabled()
            && (object->GetPosition() - source->GetPosition()).normalize().dotProduct(direction)
                > cos(angle * 3.14159265 / 180.0)) {
            const float distance = (object->GetPosition() - source->GetPosition()).getLength();
            const float ratio = glitch::core::clamp((radius - distance) / radius, 0.0f, 1.0f);
            object->applyDamage(static_cast<int>(damage * ratio), 4, source);
            if (GameObjectManager::isCharacter(object)
                && !static_cast<Character*>(object)->unknown6e4)
                static_cast<Character*>(object)->setOnFire();
            const signed char type = LevelObject::s_type[object->type];
            if (type == 3 || type == 5 || type == 6 || type == 4)
                static_cast<Vehicle*>(object)->setFireSwitch(true);
        }
    }
}

void Weapon::debug(glitch::video::IVideoDriver*)
{
    Vector3 direction = GetFront();
    Vector3 position = GetPosition();
    {
        Vector3 end = position + direction * 200.0f;
        GS3DStuff::draw3DLineBuffered(position, end, glitch::video::SColor(0, 255, 0, 255));
    }
    if (isDouble()) {
        const glitch::core::CMatrix4<float>& transform = secondNode->getAbsoluteTransformation();
        float axisX = transform.M[0];
        float axisY = transform.M[1];
        float axisZ = transform.M[2];
        Vector3 secondPosition = secondNode->getAbsolutePosition();
        Vector3 end = secondPosition + Vector3(axisX, axisY, axisZ) * 200.0f;
        GS3DStuff::draw3DLineBuffered(secondPosition, end, glitch::video::SColor(0, 255, 0, 255));
    }
}

void Weapon::playStartShootSound(Vector3 position) const
{
    switch (getWeaponType()) {
    case 10:
        SoundManager::getInstance()->fireAndForget(229, &position, false, 0);
        break;
    }
}

void Weapon::startGrenadeTimer()
{
    if (getWeaponType() == 12 && grenade)
        grenade->startTimer();
}

// Takes a picture: every NPC on the object list gets a flag that says how well it was caught.
void Weapon::photo(Character* photographer)
{
    Vector3 position = CameraManager::getInstance()->getPosition();
    Vector3 view = CameraManager::getInstance()->getLookAt() - position;
    view.normalize();
    Vector3 direction(0.0f, 0.0f, 0.0f);
    ++clip;
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(0); object; object = object->next) {
        if (LevelObject::s_type[object->type] == 8) {
            NPC* npc = static_cast<NPC*>(object);
            if (npc->isVisibleOnScreen()) {
                direction = npc->headNode->getAbsolutePosition() - position;
                float distance = direction.getLength();
                direction.normalize();
                float angle = acosf(view.dotProduct(direction));
                float size = static_cast<float>(getRange()) / distance / CameraManager::getInstance()->getFOV();
                float offset = angle * 57.295776f / CameraManager::getInstance()->getFOV();
                npc->photoFlags &= ~PHOTO_MASK;
                if (!photographer->TestRay(position, direction * static_cast<float>(getRange()), true,
                                           true, false, 0, 0, 0, 0)) {
                    if (view.dotProduct(npc->GetFront()) <= 0.0f && offset <= 0.25f) {
                        if (size >= 0.2f)
                            npc->photoFlags |= PHOTO_GOOD;
                        else
                            npc->photoFlags |= PHOTO_TOO_FAR;
                    } else {
                        npc->photoFlags |= PHOTO_BAD_ANGLE;
                    }
                } else {
                    npc->photoFlags |= PHOTO_BLOCKED;
                }
            } else {
                npc->photoFlags |= PHOTO_OFF_SCREEN;
            }
        }
    }
    lastShotTime = Application::GetInstance()->device->timer->getTime();
    playShootSound(0);
}

// Random value in [-1, 1] in steps of 0.01.
static inline float randomSpread()
{
    return (lrand48() % 201 - 100) * 0.01f;
}

// Fires bulletCount shots. From a car the muzzle comes from the vehicle (metatype 62 has gun dummies);
// on foot the shot follows the target or, in the sniper view, the camera. Rockets, grenades and
// molotovs are launched; type 10 damages an area; everything else traces a ray.
void Weapon::shoot(Character* shooter, Vector3 position, Vector3 direction, bool detonate)
{
    if (shooter->isInAVehicle() && LevelObject::s_type[shooter->getVehicle()->type] != 4
        && LevelObject::s_type[shooter->getVehicle()->type] != 5) {
        if (shooter->getVehicle()->GetMetatype() != 62) {
            position = shooter->getVehicle()->GetPosition();
            position.Z += 100.0f;
            direction = shooter->getVehicle()->GetFront();
        } else {
            position = shooter->getVehicle()->sceneNode->getSceneNodeFromUID("flash_dummy_gun-node")
                           ->getAbsolutePosition();
            direction = (position - shooter->getVehicle()->sceneNode
                                        ->getSceneNodeFromUID("end_barrel_gun_dummy-node")
                                        ->getAbsolutePosition()).normalize();
        }
    }
    if (getWeaponType() != 15 && getWeaponType() != 4 && clip >= 0)
        --clip;

    for (int i = 0; i < bulletCount; ++i) {
        Vector3 shot(0.0f, 0.0f, 0.0f);
        if (shooter->isInSnipingHUD()) {
            shot = CameraManager::getInstance()->getLookAt() - CameraManager::getInstance()->getPosition();
            position = CameraManager::getInstance()->getPosition();
        } else {
            if (shooter->target) {
                if (GameObjectManager::isCharacter(shooter->target)) {
                    if (static_cast<Character*>(shooter->target)->isInAVehicle())
                        direction = static_cast<Character*>(shooter->target)->getVehicle()->GetPosition();
                    else if (static_cast<Character*>(shooter->target)->isCrouching())
                        direction = static_cast<Character*>(shooter->target)->headNode->getAbsolutePosition();
                    else
                        direction = static_cast<Character*>(shooter->target)->bodyNode->getAbsolutePosition();
                } else {
                    direction = shooter->target->GetPosition();
                }
                direction -= position;
                direction.normalize();
            }
            Vector3 spread(randomSpread() * cone, randomSpread() * cone, randomSpread() * cone);
            shot = spread * shooter->getSpread() + direction;
        }

        if (weaponType == 11) {
            rocket->setLauncher(shooter);
            rocket->launch(shot);
            rocket = 0;
        } else if (weaponType == 12) {
            grenade->explosionType = value6c;
            if (shooter->target)
                grenade->setTarget(shooter->target->GetPosition());
            grenade->setLauncher(shooter);
            grenade->launch(shot, GetPosition(), detonate);
            grenade = 0;
            if (shooter->isCurrentPlayer()) {
                hide();
                flags &= ~2;
            }
        } else if (weaponType == 13) {
            molotov->explosionType = value6c;
            if (shooter->target)
                molotov->setTarget(shooter->target->GetPosition());
            molotov->setLauncher(shooter);
            molotov->launch(shot, GetPosition(), detonate);
            molotov = 0;
            if (shooter->isCurrentPlayer()) {
                hide();
                flags &= ~2;
            }
        } else if (weaponType == 10) {
            AOEDamage(shooter, shooter->GetPosition(), shooter->GetFront(),
                      shooter->getCurrentWeapon()->getRange(), shooter->getCurrentWeapon()->getAngle(),
                      shooter->getCurrentWeapon()->getDamage());
        } else {
            Vector3 hitPosition(0.0f, 0.0f, 0.0f);
            Vector3 hitNormal(0.0f, 0.0f, 0.0f);
            shot.normalize();
            b2Shape* shape = 0;
            bool hit = !shooter->TestRay(position, shot * static_cast<float>(getRange()), true, true, false,
                                         &hitPosition, &hitNormal, &shape, 0);
            LevelObject* object = shape && shape->body->userData ? *shape->body->userData : 0;
            if (hit)
                shot = hitPosition;
            else
                shot = shot * 7500.0f + position;
            GS3DStuff::GetBulletManager()->PlayBulletTrace(position, shot, hit, hitNormal);
            if (object) {
                bool damaged = object->applyDamage(getDamage(), 0, shooter);
                if (GameObjectManager::isCharacter(object) && damaged)
                    static_cast<Character*>(object)->showBloodSplash(hitPosition, hitNormal);
            }
        }
    }
    lastShotTime = Application::GetInstance()->device->timer->getTime();
    playShootSound(shooter);
}

void Weapon::stopShootSound()
{
    switch (getWeaponType()) {
    case 10:
        SoundManager::getInstance()->stop(227, shootSoundHandle, 1000.0f);
        shootSoundHandle = -2;
        break;
    }
}

void Weapon::playDrySound(Character* character)
{
    Vector3 position(0.0f, 0.0f, 0.0f);
    if (character && character->isInAVehicle())
        position = character->getVehicle()->GetPosition();
    else
        position = GetPosition();
    if (getWeaponType() == 10 && shootSoundHandle >= 0)
        stopShootSound();
    SoundManager::getInstance()->fireAndForget(260, &position, false, 0);
}

void Weapon::playReloadSound(Character* character)
{
    Vector3 position(0.0f, 0.0f, 0.0f);
    if (character && character->isInAVehicle())
        position = character->getVehicle()->GetPosition();
    else
        position = GetPosition();
    switch (getWeaponType()) {
    case 10:
        if (shootSoundHandle >= 0)
            stopShootSound();
        SoundManager::getInstance()->fireAndForget(228, &position, false, 0);
        break;
    case 14:
        SoundManager::getInstance()->fireAndForget(254, &position, false, 0);
        break;
    case 3:
        SoundManager::getInstance()->fireAndForget(217, &position, false, 0);
        break;
    case 5:
        SoundManager::getInstance()->fireAndForget(216, &position, false, 0);
        break;
    case 6:
        SoundManager::getInstance()->fireAndForget(252, &position, false, 0);
        break;
    case 7:
        SoundManager::getInstance()->fireAndForget(257, &position, false, 0);
        break;
    case 8:
        SoundManager::getInstance()->fireAndForget(256, &position, false, 0);
        break;
    case 9:
        SoundManager::getInstance()->fireAndForget(206, &position, false, 0);
        break;
    case 11:
    case 12:
    case 13:
        SoundManager::getInstance()->fireAndForget(250, &position, false, 0);
        break;
    }
}

// Not in retail's address order: GCC compiles the later of two unrelated functions first, and retail
// has this function's jump table in front of playReloadSound's.
void Weapon::playShootSound(Character* character)
{
    Vector3 position(0.0f, 0.0f, 0.0f);
    if (character && character->isInAVehicle())
        position = character->getVehicle()->GetPosition();
    else
        position = GetPosition();
    switch (getWeaponType()) {
    case 10:
        // -2: idle, -1: the start sound was played, otherwise the handle of the loop.
        if (shootSoundHandle == -2) {
            playStartShootSound(position);
            shootSoundHandle = -1;
        } else if (shootSoundHandle == -1) {
            shootSoundHandle = SoundManager::getInstance()->playLoop(227, &position);
        } else {
            SoundManager::getInstance()->setSourcePos(227, shootSoundHandle, position);
        }
        break;
    case 14:
        SoundManager::getInstance()->fireAndForget(255, &position, false, 0);
        break;
    case 3:
    case 5:
        SoundManager::getInstance()->fireAndForget(215, &position, false, 0);
        break;
    case 4:
        SoundManager::getInstance()->fireAndForget(242 + lrand48() % 4, &position,
                                                   character == Player::s_player, 0);
        break;
    case 6:
        SoundManager::getInstance()->fireAndForget(253, &position, false, 0);
        break;
    case 7:
    case 8:
        // Bit 3 alternates between two shot sounds.
        if (weaponFlags & 8) {
            weaponFlags &= ~8u;
            SoundManager::getInstance()->fireAndForget(258, &position,
                                                       character == Player::s_player, 0);
        } else {
            weaponFlags |= 8;
            SoundManager::getInstance()->fireAndForget(259, &position,
                                                       character == Player::s_player, 0);
        }
        break;
    case 9:
        if (weaponFlags & 8) {
            weaponFlags &= ~8u;
            SoundManager::getInstance()->fireAndForget(207, &position,
                                                       character == Player::s_player, 0);
        } else {
            weaponFlags |= 8;
            SoundManager::getInstance()->fireAndForget(208, &position,
                                                       character == Player::s_player, 0);
        }
        break;
    case 11:
        SoundManager::getInstance()->fireAndForget(251, &position, false, 0);
        break;
    case 12:
        if (value6c > 120)
            SoundManager::getInstance()->fireAndForget(232, &position, false, 0);
        break;
    case 15:
        SoundManager::getInstance()->fireAndForget(218, &position, false, 0);
        break;
    case 13:
        if (value6c > 120)
            SoundManager::getInstance()->fireAndForget(248, &position, false, 0);
        break;
    }
}

// This unit is built without per-object data sections, as in retail, so the default section name of
// a string that has its own .rodata row is spelled out.
static const char kMuzzleFlash[] __attribute__((section(".rodata._ZL12kMuzzleFlash"))) = "./sfx_muzzle_flash.bdae";

void Weapon::drawMuzzleFlash(ISceneNode* node, ITimelineController* controller)
{
    if (s_loadGatlingFlash && weaponType == 4) {
        s_loadGatlingFlash = false;
    } else if (node) {
        node->setVisible(true);
        if (controller) {
            controller->setLoop(false);
            if (getWeaponType() != 10)
                controller->setCurrentTime(controller->startTime);
            if (getWeaponType() == 10)
                controller->setAnimCallback(WeaponFlameAnimCallback, this);
            else
                controller->setAnimCallback(WepaonAnimCallback, node);
        }
        return;
    }

    if (weaponType != 4)
        return;
    gatlingFlash = glitch::collada::CColladaDatabase::constructScene(
        Application::GetInstance()->device->driver, kMuzzleFlash, true,
        &glitch::collada::CColladaDatabase::DefaultFactory);
    if (!gatlingFlash)
        return;
    Player::s_player->getWeapon()->sceneNode->setVisible(true);
    ISceneNode* bone = Player::s_player->getWeapon()
        ->sceneNode->getSceneNodeFromUID("flash_dummy_gun-node");
    if (bone) {
        bone->addChild(gatlingFlash);
        gatlingFlash->drop();
        gatlingFlash->setVisible(false);
    }
    const glitch::scene::AnimatorList& animators = gatlingFlash->getAnimators();
    if (!animators.empty()) {
        animators.size();
        gatlingController = animators.front()->getTimelineController();
    }
}

// Fires the weapon by type, from both hands for type 8 and in turn for type 5. Returns whether it fired.
bool Weapon::shoot(Character* shooter, bool aimed)
{
    bool dry = false;
    if (isReady(shooter->reactionTime)) {
        if (getClip() <= 0 && shooter->isPlayer()) {
            lastShotTime = Application::GetInstance()->device->timer->getTime();
            dry = true;
        } else if (weaponType == 5 && (weaponFlags & 2)) {
            drawMuzzleFlash(secondEffect, secondController);
            weaponFlags &= ~2u;
            shoot(shooter, getSecondWeaponPosition(), getSecondWeaponFront(), false);
            return true;
        } else if (weaponType == 8) {
            drawMuzzleFlash(gatlingFlash, gatlingController);
            shoot(shooter, GetPosition(), GetFront(), false);
            drawMuzzleFlash(secondEffect, secondController);
            shoot(shooter, getSecondWeaponPosition(), getSecondWeaponFront(), false);
            return true;
        } else if (weaponType == 11) {
            drawMuzzleFlash(gatlingFlash, gatlingController);
            shoot(shooter, GetPosition(), GetFront(), false);
            return true;
        } else if (weaponType == 12 || weaponType == 13) {
            if (Application::GetInstance()->device->timer->getTime() - lastDelayedShotTime <= shootDelay) {
                dry = true;
            } else {
                drawMuzzleFlash(gatlingFlash, gatlingController);
                // Inferred: the comparison with > 0 leaves no trace in the code but sets the branch estimate.
                const int currentPlayer = shooter->isCurrentPlayer();
                if (currentPlayer > 0) {
                    glitch::core::position2d<int> center;
                    Application::GetInstance()->getScreenCenter(center);
                    glitch::core::line3d<float> ray = Application::GetInstance()->device->sceneManager
                        ->collisionManager->getRayFromScreenCoordinates(center, CameraManager::getInstance()->camera);
                    shoot(shooter, GetPosition(), (ray.end - shooter->GetPosition()).normalize(), aimed);
                } else {
                    shoot(shooter, GetPosition(), shooter->GetFront(), aimed);
                }
                lastDelayedShotTime = Application::GetInstance()->device->timer->getTime();
                return true;
            }
        } else if (weaponType == 15) {
            CHudManager::s_hudManager->photo->shotTaken = true;
            photo(shooter);
            return true;
        } else {
            if (!shooter->isInSnipingHUD())
                drawMuzzleFlash(gatlingFlash, gatlingController);
            weaponFlags |= 2;
            shoot(shooter, GetPosition(), GetFront(), false);
            return true;
        }
    }
    if (dry && dryShotPending) {
        playDrySound(shooter);
        dryShotPending = false;
    }
    return false;
}

void Weapon::loadGatlingFlash(const char* file, ISceneNode*, ISceneNode*& flash,
    ITimelineController*& controller)
{
    // Retail tests the first byte as a signed char (ldrsb).
    if (*reinterpret_cast<const signed char*>(file) == 0)
        return;
    flash = glitch::collada::CColladaDatabase::constructScene(
        Application::GetInstance()->device->driver, file, true,
        &glitch::collada::CColladaDatabase::DefaultFactory);
    if (!flash)
        return;
    Player::s_player->getWeapon()->sceneNode->setVisible(true);
    ISceneNode* bone = Player::s_player->getWeapon()
        ->sceneNode->getSceneNodeFromUID("flash_dummy_gun-node");
    if (bone) {
        bone->addChild(flash);
        flash->drop();
        flash->setVisible(false);
    }
    const glitch::scene::AnimatorList& animators = flash->getAnimators();
    if (!animators.empty()) {
        animators.size();
        controller = animators.front()->getTimelineController();
    }
}

void Weapon::loadWeaponFlash(const char* file, ISceneNode* parent, ISceneNode*& flash,
    ITimelineController*& controller)
{
    // Retail tests the first byte as a signed char (ldrsb).
    if (*reinterpret_cast<const signed char*>(file) == 0)
        return;
    flash = glitch::collada::CColladaDatabase::constructScene(
        Application::GetInstance()->device->driver, file, true,
        &glitch::collada::CColladaDatabase::DefaultFactory);
    if (!flash)
        return;
    parent->setVisible(true);
    ISceneNode* bone = parent->getSceneNodeFromUID("flash_dummy_gun-node");
    if (bone) {
        bone->addChild(flash);
        flash->drop();
        flash->setVisible(false);
    }
    const glitch::scene::AnimatorList& animators = flash->getAnimators();
    if (!animators.empty()) {
        animators.size();
        controller = animators.front()->getTimelineController();
    }
}

static const char kWeaponFile[] __attribute__((section(".rodata._ZL11kWeaponFile"))) =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\Weapon\\Weapon.cpp";

void Weapon::Load(const Structs::Weapon& data)
{
    char* name = (char*)CustomAlloc(strlen(data.sceneName) + 1, kWeaponFile, 87, 2);
    strcpy(name, data.sceneName);
    LevelObject::Load(data, 0);
    if (sceneNode)
        Application::GetInstance()->device->sceneManager->rootSceneNode->attachChild(sceneNode);
    Device* device = Application::GetInstance()->device;
    weaponType = data.weaponType;
    clipSize = data.clipSize;
    angle = data.angle;
    clip = clipSize;
    range = data.range;
    cone = sinf((float)data.cone * 0.017453292f * 0.5f);
    bulletCount = data.bulletCount;
    damage = data.damage / bulletCount;
    shootFrequency = data.shootFrequency;
    dryShootFrequency = data.dryShootFrequency;
    automatic = data.automatic;
    value2c = data.value60;
    value30 = data.value6c;
    value34 = data.value50;
    value70 = data.value5c;
    shootDelay = data.value7c;
    if (data.isDouble)
        weaponFlags |= 1;
    else
        weaponFlags &= ~1U;
    if (data.twoHanded)
        weaponFlags |= 4;
    else
        weaponFlags &= ~4U;
    ammoType = data.ammoType;
    if (sceneNode && weaponType != 4)
        loadWeaponFlash(data.flashName, sceneNode, gatlingFlash, gatlingController);
    if (isDouble()) {
        secondNode = glitch::collada::CColladaDatabase::constructScene(device->driver, name,
            CLightFactory::getInstance());
        if (sceneNode && (flags & 2))
            sceneNode->setVisible(true);
        secondNode->updateAbsolutePosition(false);
        loadWeaponFlash(data.flashName, secondNode, secondEffect, secondController);
        const glitch::scene::AnimatorList& animators = secondNode->getAnimators();
        if (animators.size()) {
            ITimelineController* controller = animators.front()->getTimelineController();
            if (controller) {
                controller->setLoop(false);
                controller->setCurrentTime(controller->endTime);
            }
        }
    }
    if (sceneNode) {
        const glitch::scene::AnimatorList& animators = sceneNode->getAnimators();
        if (animators.size()) {
            ITimelineController* controller = animators.front()->getTimelineController();
            if (controller) {
                controller->setLoop(false);
                controller->setCurrentTime(controller->endTime);
            }
        }
    }
    if (name)
        delete[] name;
    if (data.flashName)
        delete[] data.flashName;
    if (name1c)
        delete[] name1c;
    name1c = 0;
    if (weaponType == 11)
        reloadRocket(0);
    if (weaponType == 12)
        reloadGrenade(0);
    if (weaponType == 13)
        reloadMolotov(0);
}

Weapon::~Weapon()
{
    if (gatlingFlash)
        gatlingFlash->remove();
    if (secondEffect)
        secondEffect->remove();
    if (secondNode) {
        secondNode->remove();
        dropAllInOne(secondNode);
    }

    delete rocket;
    rocket = 0;
    delete molotov;
    molotov = 0;
    delete grenade;
    grenade = 0;
}

Weapon::Weapon()
{
    grenade = 0;
    molotov = 0;
    shootSoundHandle = -2;
    gatlingFlash = 0;
    secondNode = 0;
    secondEffect = 0;
    locked = true;
    lastShotTime = 0;
    value6c = 0;
    value70 = 0;
    shootDelay = 0;
    lastDelayedShotTime = 0;
    rocket = 0;
    dryShotPending = false;
}

bool Weapon::s_loadGatlingFlash = false;
