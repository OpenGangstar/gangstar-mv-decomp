// Character::onMeleeHitAnimationEnd(Character*, AnimationManager::Clip), Miami reconstruction
// from retail assembly. Animation-end callback for melee hits: chains up to three hit reactions,
// then plays the hit-return animation (103) with onMeleeHitReturnAnimationEnd as its callback.
// Partial ABI views only: virtual slots without a known name are placeholders named by slot index.

namespace glitch {
namespace core {
template<class T> class vector3d;
class quaternion;
} namespace scene { class ISceneNode; } }
typedef glitch::core::vector3d<float> CameraVector;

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

class Timer {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual unsigned int getTime();            // slot 4 (+16)
};

struct ApplicationSubsystem {
    unsigned char unobserved0[32];
    Timer* timer;                              // +32
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unobserved0[0x179bc];
    ApplicationSubsystem* subsystem;           // 0x179bc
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
};

class Character : public LevelObject {
public:
    static bool onMeleeHitAnimationEnd(Character* character, AnimationManager::Clip clip);
    static bool onMeleeHitReturnAnimationEnd(Character* character, AnimationManager::Clip clip);
    void setNextAnimation2(int animation, float speed, bool loop, int blend, int priority);

    unsigned char pad_0004[0x2c - 4];
    Data::AnimationSet animationSet;           // 0x2c
    unsigned char pad_002d[0x430 - 0x2d];
    bool meleeHitChaining;                     // 0x430
    unsigned char pad_0431[3];
    int meleeHitsPending;                      // 0x434
    int meleeHitIndex;                         // 0x438
    unsigned char pad_043c[0x688 - 0x43c];
    unsigned int lastMeleeHitTime;             // 0x688
};

bool Character::onMeleeHitAnimationEnd(Character* character, AnimationManager::Clip)
{
    bool result;
    if (character->meleeHitsPending == 0) {
        result = true;
        if (Application::GetInstance()->subsystem->timer->getTime() - character->lastMeleeHitTime < 250)
            return result;
    }
    if (character->meleeHitsPending > 0 && character->meleeHitChaining) {
        result = false;
        if (++character->meleeHitIndex > 2) {
            character->meleeHitIndex = -1;
            result = character->playAnimation(1, 1.0f, false, 1, 125, 0);
        }
        if (__builtin_expect(--character->meleeHitsPending <= 0, 0))
            character->meleeHitChaining = false;
        character->lastMeleeHitTime = Application::GetInstance()->subsystem->timer->getTime();
        return result;
    }
    if (character->meleeHitIndex < 0)
        return character->playAnimation(1, 1.0f, false, 1, 125, 0);
    AnimationManager::getInstance()->switchAnimation(character->animationSet, 103, character->animationSet,
                                                     character->meleeHitIndex + 113);
    result = false;
    if (AnimationManager::getInstance()->getAnimation(character->animationSet, 103) > 0)
        result = character->playAnimation(103, 1.0f, false, 1, 125, onMeleeHitReturnAnimationEnd);
    character->meleeHitIndex = -1;
    character->setNextAnimation2(1, 1.0f, false, 1, 125);
    return result;
}
