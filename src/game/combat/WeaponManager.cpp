// WeaponManager.cpp: one source for the retail translation unit WeaponManager.cpp
// (STT_FILE #4451), verified in got-tools per-TU mode (miami_tu_v1). It merges the bodies of
// the former per-function units (WeaponManagerInfos.cpp, WeaponManagerInventory.cpp,
// WeaponManagerIsMeleeWeapon.cpp, WeaponManagerLifecycle.cpp, WeaponManagerSelection.cpp,
// WeaponManagerSetup.cpp, WeaponManagerUnlocks.cpp and CombatWeaponBasics.cpp) on one class
// view.
//
// Reconstructed from Miami retail assembly. gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984 (src/game/combat/WeaponManager.cpp; see
// ../world/WCH-LICENSE.txt) was used as the naming reference. Miami's WeaponManager is much
// smaller than WCH's: it keeps the two hand nodes, and per-player weapon state lives in a
// caller-supplied WeaponInfos. Offsets are those of the retail loads and stores; gaps are
// unobserved padding. No complete object size is claimed.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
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

extern "C" void* memset(void* dest, int value, unsigned int size);

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

namespace glitch {
namespace scene {
class ITimelineController {
public:
    virtual void unknown0(); virtual void unknown1(); virtual void unknown2();
    virtual void setCurrentTime(int time);      // +12
    virtual void unknown4(); virtual void unknown5(); virtual void unknown6();
    virtual void unknown7(); virtual void unknown8(); virtual void unknown9();
    virtual void unknown10(); virtual void unknown11(); virtual void unknown12();
    virtual void unknown13(); virtual void unknown14(); virtual void unknown15();
    virtual void unknown16(); virtual void unknown17();
    virtual void setEnabled(bool enabled);      // +72

    int unknown4Field;
    int unknown8Field;
    int unknown12Field;
    int startTime;                              // +16
};

class ISceneNodeAnimator {
public:
    virtual void unknown0(); virtual void unknown1(); virtual void unknown2();
    virtual void unknown3(); virtual void unknown4(); virtual void unknown5();
    virtual void unknown6(); virtual void unknown7(); virtual void unknown8();
    virtual void unknown9(); virtual void unknown10(); virtual void unknown11();
    virtual void unknown12(); virtual void unknown13(); virtual void unknown14();
    virtual void unknown15(); virtual void unknown16();
    virtual ITimelineController* getTimelineController(); // +68
};

struct AnimatorListNode {
    AnimatorListNode* next;
    AnimatorListNode* prev;
    ISceneNodeAnimator* value;
};

struct AnimatorList {
    AnimatorListNode* first;
    AnimatorListNode* last;

    bool empty() const { return first == (const AnimatorListNode*)this; }
    const AnimatorListNode* begin() const { return first; }
    const AnimatorListNode* end() const { return (const AnimatorListNode*)this; }
    unsigned int size() const { unsigned int n = 0; for (const AnimatorListNode* it = first; it != end(); it = it->next) ++n; return n; }
};

class ISceneNode {
public:
    virtual void unknown0(); virtual void unknown1(); virtual void unknown2();
    virtual void unknown3(); virtual void unknown4(); virtual void unknown5();
    virtual void unknown6(); virtual void unknown7(); virtual void unknown8();
    virtual void unknown9(); virtual void unknown10(); virtual void unknown11();
    virtual void unknown12(); virtual void unknown13(); virtual void unknown14();
    virtual void unknown15(); virtual void unknown16(); virtual void unknown17();
    virtual void setVisible(bool visible);      // +72
    virtual void unknown19(); virtual void unknown20(); virtual void unknown21();
    virtual void unknown22();
    virtual void addChild(ISceneNode* child);   // +92
    virtual void unknown24();
    virtual void removeAll();                   // +100

    ISceneNode* getSceneNodeFromUID(const char* uid);
    const AnimatorList& getAnimators() const;
};
}
}

using glitch::scene::ISceneNode;

class Application {
public:
    static Application* GetInstance();
};

class LevelObject {
public:
    static signed char s_type[];
    int GetMetatype();

    virtual void unknownLevelObjectSlot0();
    virtual void unknownLevelObjectSlot1();
    virtual void unknownLevelObjectSlot2();
    virtual ~LevelObject();                     // slots 3 and 4

    int unknown4;
    int unknown8;
    int unknown12;
    ISceneNode* sceneNode;                      // +16
    int unknown20;
    int unknown24;
    int unknown28;
    int unknown32;
    unsigned char type;                         // +36
};

struct WeaponInfos;

class Weapon : public LevelObject {
public:
    virtual ~Weapon();

    int getWeaponType() const;
    int getAmmoType() const;
    int getClip() const;
    int getClipSize() const;
    void setClipSize(int size);
    bool isLocked() const;
    bool isGun() const;
    bool isTwoHanded() const;
    bool isDouble() const;
    bool isProjectile() const;
    void lock();
    void unlock();
    void reloadRocket(WeaponInfos* infos);

    unsigned char unknown37[0x7c - 37];
    int reserve;                                // +0x7c
    unsigned char unknown128[0x94 - 0x80];
    ISceneNode* secondaryNode;                  // +0x94
};

class Character {
public:
    virtual void unknownSlot0(); virtual void unknownSlot1(); virtual void unknownSlot2();
    virtual void unknownSlot3(); virtual void unknownSlot4(); virtual void unknownSlot5();
    virtual void unknownSlot6(); virtual void unknownSlot7(); virtual void unknownSlot8();
    virtual void unknownSlot9(); virtual void unknownSlot10(); virtual void unknownSlot11();
    virtual void unknownSlot12(); virtual void unknownSlot13(); virtual void unknownSlot14();
    virtual void unknownSlot15(); virtual void unknownSlot16(); virtual void unknownSlot17();
    virtual void unknownSlot18(); virtual void unknownSlot19(); virtual void unknownSlot20();
    virtual void unknownSlot21(); virtual void unknownSlot22(); virtual void unknownSlot23();
    virtual void unknownSlot24(); virtual void unknownSlot25(); virtual void unknownSlot26();
    virtual void unknownSlot27(); virtual void unknownSlot28(); virtual void unknownSlot29();
    virtual void unknownSlot30(); virtual void unknownSlot31(); virtual void unknownSlot32();
    virtual void unknownSlot33(); virtual void unknownSlot34(); virtual void unknownSlot35();
    virtual void unknownSlot36(); virtual void unknownSlot37(); virtual void unknownSlot38();
    virtual void unknownSlot39(); virtual void unknownSlot40(); virtual void unknownSlot41();
    virtual void unknownSlot42(); virtual void unknownSlot43(); virtual void unknownSlot44();
    virtual void unknownSlot45(); virtual void unknownSlot46(); virtual void unknownSlot47();
    virtual void unknownSlot48(); virtual void unknownSlot49(); virtual void unknownSlot50();
    virtual void unknownSlot51(); virtual void unknownSlot52(); virtual void unknownSlot53();
    virtual void unknownSlot54(); virtual void unknownSlot55(); virtual void unknownSlot56();
    virtual void unknownSlot57(); virtual void unknownSlot58(); virtual void unknownSlot59();
    virtual void unknownSlot60(); virtual void unknownSlot61(); virtual void unknownSlot62();
    virtual void unknownSlot63(); virtual void unknownSlot64(); virtual void unknownSlot65();
    virtual void unknownSlot66();
    virtual LevelObject* getVehicle();          // +268

    bool isInAVehicle() const;

    unsigned char unknown4[0x10 - 4];
    ISceneNode* sceneNode;                      // +16
};

struct WeaponInfos {
    Weapon* weapons[16];        // +0x00
    int ammunition[11];         // +0x40
    int current;                // +0x6c
    bool showSelector;          // +0x70
    bool unlimited;             // +0x71
};

// Player's virtuals are modelled as a dispatch struct.
class Player;
struct PlayerDispatch {
    void* unknown0[36];
    WeaponInfos* (*getWeaponInfos)(Player*); // +144
};
class Player {
public:
    const PlayerDispatch* dispatch;
    unsigned char unknown4[0x580 - 0x4];
    int armor;                  // +1408 (provisional name)
    static Player* s_player;
};

struct WeaponShopData {
    int price;                  // +0
    int id;                     // +4: low half item type, high half weapon index
    unsigned char unknown8[0x14 - 0x8];
};

class MenuManager {
public:
    static WeaponShopData s_WeaponShopData[];
    static int s_WeaponShopDataCount;
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;

    LevelObject* CreateGameObjectFromMetatype(int metatype);
    void AddGameObjectOfType(int type);
};

class WeaponManager {
public:
    WeaponManager();
    ~WeaponManager();

    static bool isMeleeWeapon(int type);
    void init();
    bool showWeaponSelector(WeaponInfos& infos);
    void unlimitedAmmo(WeaponInfos& infos, bool value);
    bool areAmmoUnlimited(WeaponInfos& infos) const;
    int getAmmo(int type, WeaponInfos& infos);
    void setAmmo(int type, int count, WeaponInfos& infos);
    void clean();
    Weapon* getWeaponInList(int index, WeaponInfos& infos);
    Weapon* getCurrentWeapon(WeaponInfos& infos) const;
    ISceneNode* getLHWeaponNode();
    ISceneNode* getRHWeaponNode();
    bool isBetterThan(int a, int b);
    bool isBareHanded();
    int getBestUnlockedMeleeWeapon(WeaponInfos& infos);
    int getBestUnlockedWeapon(WeaponInfos& infos);
    int getKeepWeaponsWhenBustedCost(WeaponInfos& infos);
    bool hasUnlockedGun(WeaponInfos& infos);
    void releaseWeaponInfos(WeaponInfos* infos) const;
    bool isWeaponUsableFromVehicle(Character& character, Weapon* weapon);
    bool isWeaponUsable(Character& character, Weapon* weapon);
    int nextWeapon(Character& character, WeaponInfos& infos, int step);
    static Weapon* createWeapon(int type);
    ISceneNode* setWeapon(Character& character, Weapon* weapon, bool leftHand);
    void setLHWeapon(Character& character, Weapon* weapon);
    void setRHWeapon(Character& character, Weapon* weapon);
    void swapWeapon(Character& character, WeaponInfos& infos);
    void swapWeapon(Character& character, int index, WeaponInfos& infos);
    void addWeapon(Weapon* weapon, WeaponInfos& infos);
    void initWeapons(WeaponInfos& infos);
    WeaponInfos* getWeaponInfos();
    void unlockAllWeapons(WeaponInfos& infos);
    int unlockWeapon(int index, WeaponInfos& infos, bool giveAmmo);
    void lockWeapon(int index, WeaponInfos& infos);
    void lockAllWeapons(WeaponInfos& infos);
    static WeaponManager* setup();

    static WeaponManager* s_weaponManager;

private:
    ISceneNode* rightNode;      // +0x00
    ISceneNode* leftNode;       // +0x04
};

// ---------------------------------------------------------------------------
// Definitions, in retail address order, except setup: with setup first, GCC emits it and the static
// initializer after createWeapon, as in retail, so both switch tables lead the .rodata block.

WeaponManager* WeaponManager::setup()
{
    static WeaponManager weaponManager;
    return &weaponManager;
}

bool WeaponManager::isMeleeWeapon(int type)
{
    switch (type) {
    case 1:
    case 2:
        return true;
    default:
        return false;
    }
}

WeaponManager::WeaponManager()
{
    rightNode = 0;
    leftNode = 0;
}

void WeaponManager::init()
{
}

bool WeaponManager::showWeaponSelector(WeaponInfos& infos) { return infos.showSelector; }
void WeaponManager::unlimitedAmmo(WeaponInfos& infos, bool value) { infos.unlimited = value; }
bool WeaponManager::areAmmoUnlimited(WeaponInfos& infos) const { return infos.unlimited; }

int WeaponManager::getAmmo(int type, WeaponInfos& infos)
{
    if (infos.ammunition[type] <= 0 && infos.unlimited) return 1;
    return infos.ammunition[type];
}

void WeaponManager::setAmmo(int type, int count, WeaponInfos& infos)
{
    if (type < 0) return;
    if (infos.unlimited && infos.ammunition[type] >= count) return;
    if (type != 9) infos.ammunition[type] = count;
}

WeaponManager::~WeaponManager()
{
}

void WeaponManager::clean()
{
}

Weapon* WeaponManager::getWeaponInList(int index, WeaponInfos& infos)
{
    return infos.weapons[index];
}

Weapon* WeaponManager::getCurrentWeapon(WeaponInfos& infos) const
{
    return infos.weapons[infos.current];
}

ISceneNode* WeaponManager::getLHWeaponNode() { return leftNode; }
ISceneNode* WeaponManager::getRHWeaponNode() { return rightNode; }

bool WeaponManager::isBetterThan(int a, int b)
{
    return a > b || b == 15;
}

bool WeaponManager::isBareHanded()
{
    WeaponInfos* infos = Player::s_player->dispatch->getWeaponInfos(Player::s_player);
    if (!infos)
        return true;
    for (int i = 1; i < 16; i++) {
        if (infos->weapons[i]->getWeaponType() != 1 && !infos->weapons[i]->isLocked())
            return false;
    }
    return true;
}

int WeaponManager::getBestUnlockedMeleeWeapon(WeaponInfos& infos)
{
    return infos.weapons[2]->isLocked() ? 2 : 1;
}

int WeaponManager::getBestUnlockedWeapon(WeaponInfos& infos)
{
    int best = 1;
    for (int i = 15; i > 0; --i) {
        if (infos.weapons[i]->isLocked())
            continue;
        if (i == 15)
            continue;
        if (isBetterThan(i, best))
            best = i;
    }
    return best;
}

// Weapons 3 and 7 are sold together with weapons 5 and 8.
static inline int getShopWeaponCount(WeaponInfos& infos, int index)
{
    if (index == 3)
        return infos.weapons[5]->isLocked() ? 1 : 2;
    if (index == 7)
        return infos.weapons[8]->isLocked() ? 1 : 2;
    return 1;
}

// 1 when the shop item is a weapon that the player owns. Both helpers are inferred. Retail keeps only their
// inlined code, and the comparison of the result with 1 fixes the branch probability.
static inline int isOwnedWeapon(WeaponInfos& infos, int type, int index)
{
    if (type != 251)
        return 0;
    if (infos.weapons[index]->isLocked())
        return 0;
    return 1;
}

// Price of keeping the unlocked weapons and the armour after an arrest.
int WeaponManager::getKeepWeaponsWhenBustedCost(WeaponInfos& infos)
{
    int total = 0;
    Player* player = Player::s_player;
    int itemCount = MenuManager::s_WeaponShopDataCount;
    for (int i = 0; i < itemCount; i++) {
        int id = MenuManager::s_WeaponShopData[i].id;
        int type = id & 0xffff;
        int index = id >> 16;
        if (isOwnedWeapon(infos, type, index) == 1) {
            int count = getShopWeaponCount(infos, index);
            int cost = MenuManager::s_WeaponShopData[i].price * 10;
            total += count * cost / 100;
        } else if (type == 133 && index == 1 && player->armor > 0) {
            int cost = player->armor * MenuManager::s_WeaponShopData[i].price * 10;
            total += cost / 20000;
        }
    }
    return total;
}

bool WeaponManager::hasUnlockedGun(WeaponInfos& infos)
{
    for (int i = 1; i < 16; ++i) {
        if (infos.weapons[i]->isGun() && !infos.weapons[i]->isLocked())
            return true;
    }
    return false;
}

void WeaponManager::releaseWeaponInfos(WeaponInfos* infos) const
{
    if (infos) {
        for (int i = 0; i < 16; ++i) {
            delete infos->weapons[i];
            infos->weapons[i] = 0;
        }
        delete infos;
    }
}

bool WeaponManager::isWeaponUsableFromVehicle(Character& character, Weapon* weapon)
{
    if (character.getVehicle()->GetMetatype() == 62) {
        if (weapon->GetMetatype() == 117)
            return true;
    }
    if (character.getVehicle()->GetMetatype() == 62)
        return false;
    if (!weapon->isGun() || weapon->isTwoHanded() || weapon->isDouble())
        return false;
    return !weapon->isProjectile();
}

bool WeaponManager::isWeaponUsable(Character& character, Weapon* weapon)
{
    if (!character.isInAVehicle())
        return true;
    return isWeaponUsableFromVehicle(character, weapon);
}

// Selects the next unlocked weapon the character can use, wrapping at both ends of the list.
int WeaponManager::nextWeapon(Character& character, WeaponInfos& infos, int step)
{
    int i = infos.current;
    do {
        i += step;
        if (i > 15)
            i = 1;
        if (i < 1)
            i = 15;
        if (!infos.weapons[i]->isLocked()) {
            if (isWeaponUsable(character, infos.weapons[i])) {
                infos.current = i;
                break;
            }
        }
    } while (i != infos.current);
    return infos.weapons[i]->getWeaponType();
}

Weapon* WeaponManager::createWeapon(int type)
{
    int metatype;
    switch (type) {
    case 1: metatype = 93; break;
    case 2: metatype = 10; break;
    case 3: metatype = 12; break;
    case 4: metatype = 117; break;
    case 5: metatype = 76; break;
    case 6: metatype = 194; break;
    case 7: metatype = 245; break;
    case 8: metatype = 77; break;
    case 9: metatype = 0; break;
    case 10: metatype = 94; break;
    case 11: metatype = 176; break;
    case 12: metatype = 124; break;
    case 13: metatype = 159; break;
    case 14: metatype = 197; break;
    case 15: metatype = 26; break;
    default: metatype = -1; break;
    }
    if (metatype < 0)
        return 0;

    GameObjectManager* gom = GameObjectManager::s_gom;
    Weapon* weapon = (Weapon*)gom->CreateGameObjectFromMetatype(metatype);
    if (weapon) {
        if (weapon->sceneNode) {
            const glitch::scene::AnimatorList& animators = weapon->sceneNode->getAnimators();
            if (!animators.empty()) {
                animators.size();
                glitch::scene::ITimelineController* controller =
                    animators.first->value->getTimelineController();
                if (controller) {
                    controller->setCurrentTime(controller->startTime);
                    controller->setEnabled(false);
                }
            }
            weapon->sceneNode->setVisible(false);
        }
        gom->AddGameObjectOfType(LevelObject::s_type[weapon->type]);
    }
    return weapon;
}

ISceneNode* WeaponManager::setWeapon(Character& character, Weapon* weapon, bool leftHand)
{
    ISceneNode* node;
    const char* boneName;
    if (leftHand) {
        if (weapon->isDouble())
            node = weapon->secondaryNode;
        else
            node = 0;
        boneName = "l_h_weapon-node";
    } else {
        node = weapon->sceneNode;
        boneName = "r_h_weapon-node";
    }
    Application::GetInstance();
    ISceneNode* bone = character.sceneNode->getSceneNodeFromUID(boneName);
    if (bone) {
        ISceneNode* weaponNode = weapon->sceneNode;
        if (weaponNode || weapon->getWeaponType() == 1) {
            bone->removeAll();
            if (weapon->getWeaponType() != 1) {
                bone->addChild(node);
                bone->setVisible(true);
                weaponNode->setVisible(true);
            }
        }
    }
    return node;
}

void WeaponManager::setLHWeapon(Character& character, Weapon* weapon)
{
    leftNode = setWeapon(character, weapon, true);
}

void WeaponManager::setRHWeapon(Character& character, Weapon* weapon)
{
    rightNode = setWeapon(character, weapon, false);
}

// Puts the selected weapon in the right hand, reloading an empty rocket launcher, and clears
// the left hand unless a weapon goes there too. The left hand test is a switch: as an `if`,
// GCC expects the branch with the calls to be skipped and moves it out of line.
void WeaponManager::swapWeapon(Character& character, WeaponInfos& infos)
{
    Weapon* weapon = infos.weapons[infos.current];
    setRHWeapon(character, weapon);
    if (weapon->getWeaponType() == 11) {
        if (weapon->getClip() == 1 && weapon->reserve == 0)
            weapon->reloadRocket(&infos);
    }
    switch (weapon->isDouble()) {
    case false:
        ISceneNode* leftHand = character.sceneNode->getSceneNodeFromUID("l_h_weapon-node");
        if (leftHand)
            leftHand->removeAll();
        break;
    }
    if (weapon->isDouble() || weapon->isTwoHanded() || weapon->getWeaponType() == 1)
        setLHWeapon(character, weapon);
}

void WeaponManager::swapWeapon(Character& character, int index, WeaponInfos& infos)
{
    infos.current = index;
    swapWeapon(character, infos);
}

void WeaponManager::addWeapon(Weapon* weapon, WeaponInfos& infos)
{
    if (infos.weapons[weapon->getWeaponType()]) {
        Weapon* existing = infos.weapons[weapon->getWeaponType()];
        existing->setClipSize(existing->getClipSize() + weapon->getClipSize());
    } else {
        infos.weapons[weapon->getWeaponType()] = weapon;
    }
}

void WeaponManager::initWeapons(WeaponInfos& infos)
{
    for (int i = 0; i < 16; ++i)
        infos.weapons[i] = createWeapon(i);
    infos.weapons[1]->unlock();
    for (int i = 0; i < 11; ++i)
        infos.ammunition[i] = 0;
    infos.current = 1;
    infos.showSelector = false;
}

WeaponInfos* WeaponManager::getWeaponInfos()
{
    WeaponInfos* infos = (WeaponInfos*)CustomAlloc(116,
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Weapon\\WeaponManager.cpp", 493, 1);
    memset(infos, 0, 114);
    initWeapons(*infos);
    return infos;
}

void WeaponManager::unlockAllWeapons(WeaponInfos& infos)
{
    for (int i = 1; i < 16; ++i) {
        if (infos.weapons[i]->getWeaponType() != 4 && infos.weapons[i]->isLocked()) {
            infos.weapons[i]->unlock();
            infos.showSelector = true;
        }
    }
}

// Unlocks a weapon. When it is unlocked already, slots 3 and 7 unlock their second weapon.
// Returns the type of the weapon concerned.
int WeaponManager::unlockWeapon(int index, WeaponInfos& infos, bool giveAmmo)
{
    Weapon* weapon = getWeaponInList(index, infos);
    int type = weapon->getWeaponType();
    Weapon* extra = 0;
    if (!weapon->isLocked()) {
        switch (index) {
        case 3:
            extra = getWeaponInList(5, infos);
            break;
        case 7:
            extra = getWeaponInList(8, infos);
            break;
        }
        if (extra) {
            if (extra->isLocked()) {
                extra->unlock();
                if (type != 1)
                    infos.showSelector = true;
            }
            type = extra->getWeaponType();
        }
    } else {
        weapon->unlock();
        if (type != 1)
            infos.showSelector = true;
    }
    if (giveAmmo) {
        int ammo = getAmmo(weapon->getAmmoType(), infos);
        int clip = extra ? extra->getClipSize() : weapon->getClipSize() * 2;
        setAmmo(weapon->getAmmoType(), clip + ammo, infos);
    }
    return type;
}

void WeaponManager::lockWeapon(int index, WeaponInfos& infos)
{
    infos.weapons[index]->lock();
    infos.showSelector = false;
    for (int i = 1; i < 16; ++i) {
        if (infos.weapons[i]->getWeaponType() != 1 && !infos.weapons[i]->isLocked()) {
            infos.showSelector = true;
            return;
        }
    }
}

void WeaponManager::lockAllWeapons(WeaponInfos& infos)
{
    for (int i = 1; i < 16; ++i) {
        if (i != 1 && infos.weapons[i])
            infos.weapons[i]->lock();
    }
    for (int i = 0; i < 11; ++i)
        infos.ammunition[i] = 0;
    infos.showSelector = false;
}

WeaponManager* WeaponManager::s_weaponManager = WeaponManager::setup();
