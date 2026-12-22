// Character::meleeKick(), Miami reconstruction from retail assembly (no WCH counterpart).
// Follows the meleeAttack pattern (CharacterMeleeAttack.cpp): plays one of the two kick
// animations, then damages the target when it is in range. Targets of type 8 or 11 are knocked
// back with Character::meleeKicked, and the player is also pushed along its front.
// Partial ABI views only: virtual slots without a known name are placeholders named by slot index.

extern "C" long lrand48();

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    vector3d operator*(T v) const { return vector3d(X * v, Y * v, Z * v); }
    vector3d& normalize();
};
class quaternion;
} namespace scene { class ISceneNode; } }
typedef glitch::core::vector3d<float> CameraVector;
typedef glitch::core::vector3d<float> Vector3;

namespace Data { class AnimationSet { public: unsigned char unobserved[1]; }; }

class Character;

class AnimationManager {
public:
    struct Clip {
        int unobserved[4];
    };

    static AnimationManager* getInstance();
    void switchAnimation(Data::AnimationSet& set, int animation, const Data::AnimationSet& source, int replacement) const;
    int getAnimation(const Data::AnimationSet& set, int animation) const;
};

typedef bool (*AnimationEndCallback)(Character*, AnimationManager::Clip);

class ITimer {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual int getTime() const;               // slot 4 (+16)
};

class IrrlichtDevice {
public:
    unsigned char unknown0[32];
    ITimer* timer;                             // 0x20
};

class CControlManager {
public:
    bool isLocked() const;
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    IrrlichtDevice* device;                    // 0x179bc
    unsigned char unknown179c0[0x179e4 - 0x179c0];
    CControlManager* controls;                 // 0x179e4
};

class CharacterSFXManager {
public:
    static CharacterSFXManager* getInstance();
    void playMeleeWooshSFX(Character* character, int combo) const;
    void playMeleeAttackSFX(Character* character, int combo) const;
};

class b2Body {
public:
    unsigned char unobserved0[64];
    float linearVelocityX;                     // +64
    float linearVelocityY;                     // +68
};

class CharacterAnimator {
public:
    bool isCurrentMainAnimation(int animation) const;
    bool isMainAnimationEnded() const;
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
    virtual void applyDamage(int damage, int type, LevelObject* source); // slot 46 (+184)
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
    virtual bool isMeleeBlocked(); // slot 68 (+272)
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
    virtual void slot96(int, bool, bool, int); // slot 96 (+384)
    virtual void slot97();
    virtual bool playAnimation(int animation, float speed, bool loop, int blend, int priority, AnimationEndCallback callback); // slot 98 (+392)

    static signed char s_type[256];

    unsigned char pad_0004[36 - 4];
    unsigned char typeIndex;                   // +36

};

class Character : public LevelObject {
public:
    void meleeKick();
    void meleeKicked();
    bool isCurrentPlayer() const;
    bool isInMeleeRange() const;
    void turnToward(const Vector3& position, bool immediate);
    static bool onMeleeKickAnimationEnd(Character* character, AnimationManager::Clip clip);

    unsigned char pad_0025[0x2c - 0x25];
    Data::AnimationSet animationSet;           // 0x2c (CharacterAnimator)
    unsigned char pad_002d[0x430 - 0x2d];
    bool meleeChained;                         // 0x430
    int meleeHits;                             // 0x434
    int meleeCombo;                            // 0x438
    unsigned char pad_043c[0x550 - 0x43c];
    b2Body* collisionBody;                     // 0x550
    unsigned char pad_0554[0x64c - 0x554];
    LevelObject* target;                       // 0x64c
    unsigned char pad_0650[0x684 - 0x650];
    int lastCombatTime;                        // 0x684

    CharacterAnimator& animator() { return *reinterpret_cast<CharacterAnimator*>(&animationSet); }
};

void Character::meleeKick()
{
    if (isMeleeBlocked() || (isCurrentPlayer() && Application::GetInstance()->controls->isLocked())) {
        meleeHits = 0;
        meleeCombo = -1;
        meleeChained = false;
        return;
    }
    if (animator().isCurrentMainAnimation(103) && !animator().isMainAnimationEnded())
        return;
    AnimationManager::getInstance()->switchAnimation(animationSet, 103, animationSet, lrand48() % 2 + 38);
    if (AnimationManager::getInstance()->getAnimation(animationSet, 103) <= 0)
        return;
    playAnimation(103, 1.0f, false, 1, 125, onMeleeKickAnimationEnd);
    lastCombatTime = Application::GetInstance()->device->timer->getTime() + 2000;
    if (!isInMeleeRange()) {
        CharacterSFXManager::getInstance()->playMeleeWooshSFX(this, meleeCombo);
        return;
    }
    CharacterSFXManager::getInstance()->playMeleeWooshSFX(this, meleeCombo);
    CharacterSFXManager::getInstance()->playMeleeAttackSFX(this, meleeCombo);
    turnToward(target->GetPosition(), false);
    switch (s_type[target->typeIndex]) {
    case 8:
    case 11:
        static_cast<Character*>(target)->meleeKicked();
        if (isCurrentPlayer()) {
            Vector3 position = GetPosition();
            Vector3 targetPosition = target->GetPosition();
            const float y = position.Y - targetPosition.Y;
            const float z = position.Z - targetPosition.Z;
            const float x = position.X - targetPosition.X;
            Vector3 away(x, y, z);
            away.normalize();
            Vector3 front = GetFront();
            b2Body* body = collisionBody;
            body->linearVelocityY = front.Y * 1000.0f;
            body->linearVelocityX = front.X * 1000.0f;
        }
        break;
    }
    target->applyDamage(10, 1, this);
}
