// Player::canDetect(Character*), Miami reconstruction from retail assembly.
// Detection test used by the player character: the current player needs the target on screen,
// within weapon range and inside the HUD screen zones (or melee contact); an AI-controlled player
// accepts its melee partner and otherwise falls back to Character::canDetect.
// Partial ABI views only: virtual slots without a known name are placeholders named by slot index.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
};
class quaternion;
} namespace scene { class ISceneNode; } }
typedef glitch::core::vector3d<float> CameraVector;
typedef glitch::core::vector3d<float> Vector3;

class PhysicAttributes;
class LevelObject;

class Weapon {
public:
    int getRangeSQ() const;
    bool isMelee() const;
};

class GameObjectManager {
public:
    static bool isCharacter(const LevelObject* object);
};

class HudScreen {
public:
    bool isInsideScreenInnerZone(LevelObject* object) const;
    bool isInsideScreenOuterZone(LevelObject* object) const;
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

    unsigned char unobserved0[144];
    HudScreen* screen;                         // +144
};

class LevelObject {
public:
    bool isVisibleOnScreen();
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
    virtual LevelObject* getVehicle();        // slot 67 (+268)
    virtual void slot68();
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
    virtual Weapon* getCurrentWeapon();       // slot 79 (+316)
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
    virtual void playAnimation(int animation, float speed, bool loop, int blend, int priority, bool queued); // slot 98 (+392)

    unsigned char pad_0004[0x18 - 4];
    PhysicAttributes* physicAttributes;        // 0x18
};

class Character : public LevelObject {
public:
    bool isCurrentPlayer() const;
    bool isInAVehicle() const;
    bool canDetect(Character* target);

    unsigned char pad_001c[0x4f0 - 0x1c];
    LevelObject* aiTarget;                     // 0x4f0
    unsigned char pad_04f4[0x64c - 0x4f4];
    Character* meleePartner;                   // 0x64c
    unsigned char pad_0650[0x688 - 0x650];
    int meleeState;                            // 0x688
};

class PlayerInterface {
public:
    virtual void p0(); virtual void p1(); virtual void p2(); virtual void p3();
    virtual void p4(); virtual void p5(); virtual void p6(); virtual void p7();
    virtual void p8(); virtual void p9(); virtual void p10(); virtual void p11();
    virtual void p12(); virtual void p13(); virtual void p14(); virtual void p15();
    virtual void p16(); virtual void p17();
    virtual Weapon* getActiveWeapon();         // slot 18 (+72)
};

class Player : public PlayerInterface, public Character {
public:
    bool canDetect(Character* target);
};

bool Player::canDetect(Character* target)
{
    if (isCurrentPlayer()) {
        if (target->isInAVehicle()) {
            if (!target->getVehicle()->isVisibleOnScreen())
                return false;
        }
        if (!target->isVisibleOnScreen())
            return false;
        {
            const Vector3 delta = GetPosition() - target->GetPosition();
            const float range = (float)getActiveWeapon()->getRangeSQ();
            if (range < delta.getLengthSQ())
                return false;
        }
        CHudManager* hud = CHudManager::s_hudManager;
        Character* partner = meleePartner;
        if (target == partner && hud->screen->isInsideScreenOuterZone(target))
            return true;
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
        Character* self = this;
        Character* targetPartner = target->meleePartner;
        return targetPartner == self;
    }

    if (aiTarget && GameObjectManager::isCharacter(aiTarget)) {
        if (static_cast<Character*>(aiTarget)->meleePartner == target || aiTarget == target->meleePartner)
            return true;
        const Vector3 delta = GetPosition() - target->GetPosition();
        const float range = (float)(getActiveWeapon()->getRangeSQ() * 2);
        if (range < delta.getLengthSQ())
            return false;
    }
    return Character::canDetect(target);
}
