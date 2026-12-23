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
extern "C" float acosf(float);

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
    vector3d& normalize();
    T dotProduct(const vector3d& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLength() const { return static_cast<T>(sqrt(static_cast<double>(X * X + Y * Y + Z * Z))); }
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

    struct const_iterator {
        const AnimatorListNode* node;
        bool operator==(const const_iterator& other) const { return node == other.node; }
        bool operator!=(const const_iterator& other) const { return !(*this == other); }
        const_iterator& operator++() { node = node->next; return *this; }
    };
    const_iterator begin() const { const_iterator it = { next }; return it; }
    const_iterator end() const { const_iterator it = { (const AnimatorListNode*)this }; return it; }

    unsigned int size() const
    {
        int count = 0;
        const_iterator last = end();
        for (const_iterator first = begin(); first != last; ++first)
            ++count;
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
    virtual void slot24(); virtual void slot25();
    virtual void remove();                                                     // +104
    virtual void slot27(); virtual void slot28(); virtual void slot29();
    virtual void slot30(); virtual void slot31(); virtual void slot32();
    virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36();
    virtual void setScale(const core::vector3d<float>& scale);                 // +148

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
    static CColladaFactory DefaultFactory;
};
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

struct Device {
    unsigned char unknown00[0x10];
    glitch::video::IVideoDriver* driver;    // +0x10
    unsigned char unknown14[0x20 - 0x14];
    ITimer* timer;                          // +0x20
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown00000[0x179bc];
    Device* device;                         // +0x179bc
};

class SoundManager {
public:
    static SoundManager* getInstance();
    int fireAndForget(int sound, const Vector3* position, bool loop, int flags);
    void stop(int sound, int handle, float fade);
};

class CameraManager {
public:
    static CameraManager* getInstance();
    const Vector3& getPosition() const;
    const Vector3& getLookAt() const;
    float getFOV() const;
};

class GS3DStuff {
public:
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
    static WeaponManager* s_weaponManager;
};

struct b2Shape;

class LevelObject {
public:
    LevelObject();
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
    virtual void applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);                     // 50
    virtual void playSFX(int);

    bool isVisibleOnScreen();
    bool TestRay(const Vector3& start, const Vector3& direction, bool, bool, bool,
                 Vector3* hitPosition, Vector3* hitNormal, b2Shape** hitShape, Vector3*);

    static signed char s_type[];

    unsigned short flags;           // +0x04
    unsigned char unknown06[0x0c - 0x06];
    LevelObject* next;              // +0x0c
    ISceneNode* sceneNode;          // +0x10
    unsigned char unknown14[0x24 - 0x14];
    unsigned char type;             // +0x24
    unsigned char unknown25[0x30 - 0x25];
    Weapon* owner;                  // +0x30
    unsigned char unknown34[0x38 - 0x34];
};

class Grenade : public LevelObject {
public:
    void startTimer();
};

class GameObjectManager {
public:
    LevelObject* CreateGameObjectFromMetatype(int metatype);
    LevelObject* GetFirst(int type);
    void AddGameObjectOfType(int type);
    static GameObjectManager* s_gom;
};

class Player;
struct PlayerDispatch {
    void* unknown0[17];
    LevelObject* (*getWeapon)(Player*);        // +68
};
class Player {
public:
    const PlayerDispatch* dispatch;
    static Player* s_player;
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

    bool isInAVehicle() const;

    unsigned char unknown38[0x2f4 - 0x38];
    ISceneNode* headNode;           // +0x2f4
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
    unsigned char unknown2f8[0x6fc - 0x2f8];
    unsigned int photoFlags;        // +0x6fc
};

class Weapon : public LevelObject {
public:
    virtual ~Weapon();
    virtual Vector3 GetFront() const;
    virtual void debug(glitch::video::IVideoDriver* driver);
    virtual void AOEDamage(LevelObject*, Vector3, Vector3, float, float, int);

    Weapon();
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
    int getCone() const;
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
    void reloadMolotov(WeaponInfos* infos);
    void reloadGrenade(WeaponInfos* infos);
    void reloadRocket(WeaponInfos* infos);
    bool hasAmmo(WeaponInfos* infos) const;
    Vector3 getSecondWeaponPosition() const;
    void playStartShootSound(Vector3 position) const;
    void startGrenadeTimer();
    void stopShootSound();
    void playDrySound(Character* character);
    void playReloadSound(Character* character);
    void playShootSound(Character* character);
    void photo(Character* photographer);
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
    int cone;                               // +0x4c
    unsigned char unknown50[0x54 - 0x50];
    int damage;                             // +0x54
    int shootFrequency;                     // +0x58
    int dryShootFrequency;                  // +0x5c
    int ammoType;                           // +0x60
    unsigned int weaponFlags;               // +0x64
    unsigned int lastShotTime;              // +0x68
    int value6c;                            // +0x6c
    int value70;                            // +0x70
    int value74;                            // +0x74
    int value78;                            // +0x78
    LevelObject* rocket;                    // +0x7c
    Grenade* grenade;                       // +0x80
    LevelObject* molotov;                   // +0x84
    int shootSoundHandle;                   // +0x88
    ISceneNode* gatlingFlash;               // +0x8c
    ITimelineController* gatlingController; // +0x90
    ISceneNode* secondNode;                 // +0x94
    ISceneNode* secondEffect;               // +0x98
    unsigned char unknown9c[0xa1 - 0x9c];
    bool locked;                            // +0xa1
    bool automatic;                         // +0xa2
    bool visible;                           // +0xa3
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
int Weapon::getCone() const { return cone; }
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
    molotov = GameObjectManager::s_gom->CreateGameObjectFromMetatype(158);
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
    rocket = GameObjectManager::s_gom->CreateGameObjectFromMetatype(185);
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

Vector3 Weapon::getSecondWeaponPosition() const
{
    return secondNode->getAbsolutePosition();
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

static const char kMuzzleFlash[] = "./sfx_muzzle_flash.bdae";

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
    Player::s_player->dispatch->getWeapon(Player::s_player)->sceneNode->setVisible(true);
    ISceneNode* bone = Player::s_player->dispatch->getWeapon(Player::s_player)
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
    Player::s_player->dispatch->getWeapon(Player::s_player)->sceneNode->setVisible(true);
    ISceneNode* bone = Player::s_player->dispatch->getWeapon(Player::s_player)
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
    value74 = 0;
    value78 = 0;
    rocket = 0;
    visible = false;
}
