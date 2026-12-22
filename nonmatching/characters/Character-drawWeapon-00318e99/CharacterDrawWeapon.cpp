// Character::drawWeapon(), Miami reconstruction from retail assembly.
// Plays the weapon-draw animation for the character's situation (cover, on foot, boat or moto),
// unless a hit-reaction animation (121 or 103) is still running.
// Partial ABI views only: virtual slots without a known name are placeholders named by slot index.

namespace glitch {
namespace core {
template<class T> class vector3d;
class quaternion;
} namespace scene { class ISceneNode; } }
typedef glitch::core::vector3d<float> CameraVector;

namespace Data { class AnimationSet; }

class Weapon {
public:
    bool isGrenade() const;
};

class Character;
class LevelObject;

class WeaponManager {
public:
    bool isWeaponUsableFromVehicle(Character& character, Weapon* weapon);
    static WeaponManager* s_weaponManager;
};

class GameObjectManager {
public:
    static bool isBoat(LevelObject* object);
    static bool isMoto(LevelObject* object);
};

class CharacterAnimator {
public:
    bool isCurrentAnimation(int animation, bool upperBody) const;
    bool isAnimationEnded(bool upperBody) const;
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
};

class Character : public LevelObject {
public:
    void drawWeapon();
    bool isBehindCover() const;
    bool isInAVehicle() const;
    void setNextAnimation2(int animation, float speed, bool loop, int blend, int priority);

    unsigned char pad_0004[0x2c - 4];
    CharacterAnimator animator;                // 0x2c
    unsigned char pad_002d[0x3d6 - 0x2d];
    bool coverFlag3d6;                         // 0x3d6
    unsigned char pad_03d7[0x558 - 0x3d7];
    LevelObject* vehicle;                      // 0x558
    unsigned char pad_055c[0x584 - 0x55c];
    unsigned int stateFlags;                   // 0x584
    unsigned char pad_0588[0x6f0 - 0x588];
    bool flag6f0;                              // 0x6f0
};

void Character::drawWeapon()
{
    if (__builtin_expect(animator.isCurrentAnimation(121, slot68()), 1) && !__builtin_expect(animator.isAnimationEnded(slot68()), 1))
        return;
    if (animator.isCurrentMainAnimation(103) && !animator.isMainAnimationEnded())
        return;
    if (__builtin_expect(slot68(), 1)) {
        if (isBehindCover()) {
            int animation = coverFlag3d6 ? 85 : 87;
            if (!flag6f0 || !getCurrentWeapon()->isGrenade()) {
                playAnimation(animation, 1.0f, false, 6, 125, 0);
                setNextAnimation2(1, 1.0f, true, 1, 125);
            }
        }
    } else if (!isInAVehicle()) {
        if (!(stateFlags & 0x10000))
            playAnimation(1, 1.0f, false, 6, 125, 0);
    } else if (WeaponManager::s_weaponManager->isWeaponUsableFromVehicle(*this, getCurrentWeapon())) {
        if (GameObjectManager::isBoat(vehicle) || GameObjectManager::isMoto(vehicle))
            playAnimation(2, 1.0f, false, 6, 125, 0);
    }
}
