// Character::changeWeapon(int), Miami reconstruction from retail assembly.
// Non-player characters swap the weapon object and attach its scene nodes to the hand nodes;
// every character then refreshes its combat animation list and stance.
// Partial ABI views only: virtual slots without a known name are placeholders named by slot index.

namespace glitch {
namespace core {
template<class T> class vector3d;
class quaternion;
}
namespace scene {
class ISceneNode {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17();
    virtual void setVisible(bool visible);     // slot 18 (+72)
    virtual void slot19(); virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual void addChild(ISceneNode* child);  // slot 23 (+92)
    virtual bool removeChild(ISceneNode* child);
    virtual void removeAll();                  // slot 25 (+100)

    ISceneNode* getSceneNodeFromUID(const char* uid);
};
}
}
typedef glitch::core::vector3d<float> CameraVector;

namespace Data { class AnimationSet { public: unsigned char unobserved[1]; }; }

class Weapon {
public:
    bool isDouble() const;
    void show();

    unsigned char unobserved0[16];
    glitch::scene::ISceneNode* node;           // +16
    unsigned char unobserved20[148 - 20];
    glitch::scene::ISceneNode* secondNode;     // +148
};

class Character;
class LevelObject;

class WeaponManager {
public:
    static Weapon* createWeapon(int id);
};

class GameObjectManager {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void releaseWeapon(Weapon* weapon); // slot 3 (+12)

    static bool isCritter(LevelObject* object);
    static GameObjectManager* s_gom;
};

class AnimationManager {
public:
    static AnimationManager* getInstance();
    const void* getCombatAnimList(Character& character, const Weapon& weapon) const;
    int getAnimation(const Data::AnimationSet& set, int animation) const;
};

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int,void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int,glitch::scene::ISceneNode*,int,void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int,int);
    virtual int getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual CameraVector GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual CameraVector GetRight() const;
    virtual CameraVector GetFront() const;
    virtual void SetPosition(const CameraVector& position); // slot 27 (+108)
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
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void playSound(int sound); // slot 51 (+204)
    virtual void slot52();
    virtual void slot53(int); // slot 53 (+212)
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void onDriverLeft(); // slot 61 (+244)
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual void slot67();
    virtual bool slot68(); // slot 68 (+272)
    virtual void slot69();
    virtual void slot70();
    virtual void slot71();
    virtual void slot72();
    virtual void slot73();
    virtual void slot74();
    virtual void slot75();
    virtual void slot76();
    virtual void slot77();
    virtual void slot78();
    virtual Weapon* getCurrentWeapon(); // slot 79 (+316)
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
    virtual void slot96(int, bool, bool, int); // slot 96 (+384)
    virtual void slot97();
    virtual bool playAnimation(int animation, float speed, bool loop, int blend, int priority, void* callback); // slot 98 (+392)

    unsigned char pad_0004[0x10 - 4];
    glitch::scene::ISceneNode* sceneNode;     // 0x10
};

class Character : public LevelObject {
public:
    void changeWeapon(int id);
    bool isPlayer() const;
    void moveCovered(float x, float y);
    void updateSubAnimation();
    void lowerWeapon(bool immediate);

    unsigned char pad_0014[0x2c - 0x14];
    Data::AnimationSet animationSet;           // 0x2c
    unsigned char pad_002d[0x684 - 0x2d];
    int weaponRaised;                          // 0x684
    unsigned char pad_0688[0x6b0 - 0x688];
    Weapon* weapon;                            // 0x6b0
};

static const char kLeftHandWeaponNode[] = "l_h_weapon-node";
static const char kRightHandWeaponNode[] = "r_h_weapon-node";

void Character::changeWeapon(int id)
{
    if (GameObjectManager::isCritter(this))
        return;
    if (!isPlayer()) {
        if (weapon)
            GameObjectManager::s_gom->releaseWeapon(getCurrentWeapon());
        weapon = WeaponManager::createWeapon(id);
        glitch::scene::ISceneNode* hand = sceneNode->getSceneNodeFromUID(kRightHandWeaponNode);
        hand->removeAll();
        hand->addChild(weapon->node);
        hand->setVisible(true);
        if (__builtin_expect(weapon->isDouble(), 1)) {
            glitch::scene::ISceneNode* otherHand = sceneNode->getSceneNodeFromUID(kLeftHandWeaponNode);
            otherHand->removeAll();
            otherHand->addChild(weapon->secondNode);
            otherHand->setVisible(true);
        }
        weapon->show();
    }
    AnimationManager::getInstance()->getCombatAnimList(*this, *getCurrentWeapon());
    if (slot68()) {
        if (weaponRaised) {
            if (AnimationManager::getInstance()->getAnimation(animationSet, 1) > 0)
                playAnimation(1, 1.0f, false, 6, 125, 0);
        } else {
            moveCovered(0.0f, 0.0f);
        }
    } else {
        updateSubAnimation();
        if (weaponRaised)
            lowerWeapon(true);
    }
}
