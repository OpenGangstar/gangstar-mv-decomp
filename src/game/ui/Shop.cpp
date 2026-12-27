// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/Shop.cpp and src/game/world/Shop.cpp. WCH MIT notice retained
// in src/game/rendering/WCH-LICENSE.txt. Reconstructed from Miami retail
// assembly.
//
// Translation unit Game/Gangstar/Shop.cpp (Shop.cpp#13067), in retail
// address order. Shop derives from Checkpoint, which derives from
// Transformation and LevelObject. Shop::Update is Shop's key function, so
// this file emits _ZTV4Shop, as retail does; the virtual lists follow its
// 54 retail slots. Miami shop metatypes are 52 (car rental), 53 (car
// repair, a drive-in shop) and 54 (weapons). Names describe observed use
// only. The game states are opaque views sized as in retail.

#define VSLOT(n) virtual void slot##n();
#define VSLOT10(n) VSLOT(n##0) VSLOT(n##1) VSLOT(n##2) VSLOT(n##3) VSLOT(n##4) \
    VSLOT(n##5) VSLOT(n##6) VSLOT(n##7) VSLOT(n##8) VSLOT(n##9)

namespace glitch {
namespace core {
template <class T> struct vector3d {
    T X, Y, Z;
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
};
class quaternion;
}
namespace scene { class ISceneNode; }
namespace video { class IVideoDriver; }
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

typedef glitch::core::vector3d<float> Vec3;

namespace Structs {
struct Checkpoint {
    unsigned char unknown0[80];
};

struct CheckpointShop : Checkpoint {
    int radius;  // +80
};
}

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

inline void* operator new(unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

#define STATE_MACHINE_HEADER "..\\..\\..\\project_vs2008/..\\sources/StateMachine/StateMachine.h"

class StateBase {
};

class GSCarRentalMenu : public StateBase {
public:
    GSCarRentalMenu();
private:
    unsigned char storage[4];
};

class GSCarRepairMenu : public StateBase {
public:
    GSCarRepairMenu();
private:
    unsigned char storage[24];
};

class GSWeaponShopMenu : public StateBase {
public:
    GSWeaponShopMenu();
private:
    unsigned char storage[4];
};

class StateMachine {
public:
    static StateMachine* getInstance();
    template <class T> T* pushState();
    void _pushState(StateBase* state);
};

// Header template: tagged allocation, constructor, hand-over.
template <class T> __attribute__((noinline)) T* StateMachine::pushState()
{
    T* state = new (STATE_MACHINE_HEADER, 93, 1) T();
    _pushState(state);
    return state;
}

class AchievementManager {
public:
    static AchievementManager* s_achievementManager;
    void recordShopCarRental(int shopId);
    void recordShopWeapon(int shopId);
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void message(int id);
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void setRepairCost(int cost);
};

typedef void (*SceneNodeCleanup)(void*, glitch::scene::ISceneNode*, int, char*);

class LevelObject {
public:
    virtual void* grabSceneNode(int, void***);                        // 0
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);                           // 5
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;                         // 10
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual Vec3 getTargetingOffset() const;                          // 15
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();                                       // 20
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vec3 GetPosition() const;                                 // 23 (+0x5c)
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vec3 GetRight() const;                                    // 25
    virtual Vec3 GetFront() const;
    virtual void SetPosition(const Vec3&);
    virtual void SetRotation(const Vec3&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);                                // 30
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;                                 // 32 (+0x80)
    virtual int getHealth() const;                                    // 33 (+0x84)
    virtual bool isDead() const;
    virtual float getSpeed() const;                                   // 35
    virtual Vec3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual glitch::scene::ISceneNode* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int);                                         // 40
    virtual void Stop();
    virtual void enable();                                            // 42 (+0xa8)
    virtual void disable();                                           // 43 (+0xac)
    virtual void init();
    virtual void clean();                                             // 45
    virtual int applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);                 // 50
    virtual void playSFX(int);

    int GetMetatype();

    unsigned short m_flags; // +0x4, bit 0 = unlocked, bit 1 = active
};

class Transformation : public LevelObject {
public:
    virtual void dropSceneNode();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vec3 GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vec3 GetRight() const;
    virtual Vec3 GetFront() const;
    virtual void SetRotation(const Vec3&);
    virtual void SetRotation(const glitch::core::quaternion&);
};

class Checkpoint : public Transformation {
public:
    Checkpoint();
    virtual void* grabSceneNode(int, void***);
    virtual ~Checkpoint();
    virtual void SetPosition(const Vec3&);
    virtual bool isDead() const;
    virtual void Update(int elapsed);
    virtual void enable();
    virtual void show();                                              // 52
    virtual void hide();

    void Load(const Structs::Checkpoint& data);

protected:
    unsigned char unknown6[0x4c - 6];
    int radius;                // +0x4c
    unsigned char unknown50[12];
};

class Vehicle : public LevelObject {
public:
    VSLOT(52) VSLOT(53) VSLOT(54) VSLOT(55)
    virtual void onRepairPurchased(); // +0xe0

    unsigned char pad6[0xb0 - 6];
    int repairPrice; // +0xb0
};

class Shop;

class PlayerBase {
public:
    VSLOT10(0) VSLOT(10) VSLOT(11) VSLOT(12) VSLOT(13) VSLOT(14) VSLOT(15) VSLOT(16)
    virtual Vehicle* getVehicle(); // +0x44
};

class Character {
public:
    VSLOT10(0) VSLOT10(1) VSLOT(20) VSLOT(21) VSLOT(22)
    virtual Vec3 GetPosition() const; // +0x5c
    VSLOT(24) VSLOT(25) VSLOT(26) VSLOT(27) VSLOT(28) VSLOT(29) VSLOT10(3) VSLOT10(4)
    VSLOT10(5) VSLOT(60) VSLOT(61) VSLOT(62) VSLOT(63) VSLOT(64) VSLOT(65) VSLOT(66)
    virtual Vehicle* getVehicle(); // +0x10c

    unsigned char pad4[0x584 - 4];
    unsigned int m_stateFlags; // +0x584
    unsigned char pad588[0x63c - 0x588];
};

class Player : public PlayerBase, public Character {
public:
    static Player* s_player;

    bool isRichAsCroesus() const;
    void setClosestShop(Shop* shop);

    unsigned char pad640[0x70c - 0x640];
    Shop* m_closestShop; // +0x70c
    unsigned char pad710[0x74c - 0x710];
    int cash;            // +0x74c
};

class Camera {
public:
    VSLOT10(0) VSLOT10(1) VSLOT10(2) VSLOT10(3)
    virtual const Vec3& getPosition() const; // slot 40
};

class CameraManager {
public:
    static CameraManager* getInstance();

    Camera* camera;
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;

    virtual void unknown0();
    virtual void unknown1();
    virtual void Remove(LevelObject* object);

    void Add(LevelObject* object, int list);
};

class MiniMap {
public:
    void registerForMapTracking(LevelObject* object, bool tracked);
    void deregisterForMapTracking(LevelObject* object);
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

    unsigned char unknown0[156];
    MiniMap* minimap;  // +0x9c
};

class Shop : public Checkpoint {
public:
    Shop();
    virtual void Update(int elapsed);
    virtual ~Shop();

    static void resetAchievementCounters();
    bool unlocked() const;
    bool triggered() const;
    int getId();
    void trigger(bool enabled);
    void unlock();
    void lock();
    void Load(const Structs::CheckpointShop& data);

    static int s_numShopWeapon;
    static int s_numShopRental;

private:
    int shopId;          // +0x5c
    bool triggerActive;  // +0x60
};

int Shop::s_numShopWeapon;
int Shop::s_numShopRental;

void Shop::resetAchievementCounters()
{
    s_numShopWeapon = 0;
    s_numShopRental = 0;
}

bool Shop::unlocked() const { return m_flags & 1; }

bool Shop::triggered() const { return triggerActive; }

int Shop::getId() { return shopId; }

// A successful repair also calls a Vehicle virtual at +0xe0.
void Shop::trigger(bool enabled)
{
    if (!(m_flags & 2))
        return;
    triggerActive = enabled;
    if (!enabled)
        return;

    switch (GetMetatype()) {
    case 52:
        StateMachine::getInstance()->pushState<GSCarRentalMenu>();
        AchievementManager::s_achievementManager->recordShopCarRental(shopId);
        break;
    case 53: {
        Player* player = Player::s_player;
        Vehicle* car = static_cast<PlayerBase*>(player)->getVehicle();
        if (!car)
            return;
        if (car->getHealth() == car->getMaxHealth()) {
            ScriptManager::getInstance()->message(0x3025);
        } else if (car->getMaxHealth() > 0) {
            const int fullPrice = car->repairPrice;
            const int price = fullPrice * (car->getMaxHealth() - car->getHealth()) / car->getMaxHealth();
            if (!player->isRichAsCroesus() && price > player->cash) {
                ScriptManager::getInstance()->message(0x3024);
            } else {
                MenuManager::getInstance()->setRepairCost(price);
                car->onRepairPurchased();
                StateMachine::getInstance()->pushState<GSCarRepairMenu>();
            }
        }
        break;
    }
    case 54:
        StateMachine::getInstance()->pushState<GSWeaponShopMenu>();
        AchievementManager::s_achievementManager->recordShopWeapon(shopId);
        break;
    }
}

// Drive-in shops (metatype 53) trigger while the player's car is within
// the radius; other shops register as the player's closest shop. Reads the
// player's state flags (Character +0x584) and closest shop (+0x70c).
void Shop::Update(int elapsed)
{
    Checkpoint::Update(elapsed);
    if (!(m_flags & 2))
        return;

    if (GetMetatype() == 53) {
        if ((Player::s_player->m_stateFlags & 0x400)
            && static_cast<Character*>(Player::s_player)->getVehicle()) {
            Vehicle* car = static_cast<PlayerBase*>(Player::s_player)->getVehicle();
            if (car) {
                const int distanceSquared =
                    static_cast<int>(car->GetPosition().getDistanceFromSQ(GetPosition()));
                if (distanceSquared < radius * radius) {
                    if (!triggerActive)
                        trigger(true);
                } else if (triggerActive) {
                    trigger(false);
                }
            }
        }
    } else {
        Player* player = Player::s_player;
        if (reinterpret_cast<unsigned int>(this) - reinterpret_cast<unsigned int>(player->m_closestShop) == 0u)
            return;

        const float radiusSquared = static_cast<float>(radius * radius);
        if (radiusSquared > static_cast<Character*>(player)->GetPosition().getDistanceFromSQ(GetPosition()))
            player->setClosestShop(this);
    }
}

// Reads the camera through CameraManager's first field and the game
// object manager through GameObjectManager::s_gom; far shops are queued
// to the deferred list instead of being enabled.
void Shop::unlock()
{
    const Vec3 position = GetPosition();
    const float distanceSquared = position.getDistanceFromSQ(CameraManager::getInstance()->camera->getPosition());
    const float visibilityDistanceSquared = 100000000.0f;

    if (distanceSquared > visibilityDistanceSquared) {
        m_flags |= 1u;
        GameObjectManager::s_gom->Remove(this);
        GameObjectManager::s_gom->Add(this, 1);
    } else {
        enable();
    }

    MiniMap* map = CHudManager::s_hudManager->minimap;
    if (map)
        map->registerForMapTracking(this, false);
}

void Shop::lock()
{
    MiniMap* map = CHudManager::s_hudManager->minimap;
    if (map)
        map->deregisterForMapTracking(this);
    disable();
}

// Drops the idle animation, reads the radius from +80 and numbers car
// rental shops (metatype 52) and weapon shops (metatype 54) separately.
void Shop::Load(const Structs::CheckpointShop& data)
{
    Checkpoint::Load(data);
    radius = data.radius;

    MiniMap* minimap = CHudManager::s_hudManager->minimap;
    if (minimap)
        minimap->registerForMapTracking(this, false);

    switch (GetMetatype()) {
    case 52:
        shopId = s_numShopRental;
        s_numShopRental++;
        break;
    case 54:
        shopId = s_numShopWeapon;
        s_numShopWeapon++;
        break;
    }
}

Shop::~Shop()
{
    if (CHudManager::s_hudManager->minimap)
        CHudManager::s_hudManager->minimap->deregisterForMapTracking(this);
}

Shop::Shop()
{
    triggerActive = false;
}
