// Character::setMoveAnimation(float, bool), Miami reconstruction from retail assembly.
// Picks the locomotion animation for a normalised move speed and plays it looped at the speed
// scale returned by calculateScale. Returns that scale.
// Partial ABI views only: virtual slots without a known name are placeholders named by slot index.

namespace Data {
struct AnimationSet {
    int unobserved[1];
};
}

class AnimationManager {
public:
    static AnimationManager* getInstance();
    void switchAnimation(Data::AnimationSet& destination, int destinationId,
                         const Data::AnimationSet& source, int sourceId) const;
};

class Weapon {
public:
    bool isTwoHanded() const;
};

class Character {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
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
    virtual void slot51();
    virtual void slot52();
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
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
    virtual Weapon* getCurrentWeapon();      // slot 79 (+316)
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
    virtual void slot96();
    virtual void slot97();
    virtual void playAnimation(int animation, float speed, bool loop, int blend, int priority, bool queued); // slot 98 (+392)

    float calculateScale(float speed);
    float setMoveAnimation(float speed, bool alternate);

    unsigned char unobserved4[40];
    Data::AnimationSet animationSet;           // +44
    unsigned char unobserved30[0x4a8 - 0x30];
    bool field4a8;                             // 0x4a8
    unsigned char unobserved4a9[0x665 - 0x4a9];
    bool field665;                             // 0x665
    bool running;                              // 0x666
};

float Character::setMoveAnimation(float speed, bool alternate)
{
    float scale = calculateScale(speed);
    int animation;
    if (field665) {
        running = false;
        if (speed > 0.0f) {
            animation = 133;
        } else {
            scale = 1.0f;
            animation = 134;
        }
    } else {
        if (running && speed > 0.5f) {
            Weapon* weapon = getCurrentWeapon();
            if (weapon && getCurrentWeapon()->isTwoHanded())
                AnimationManager::getInstance()->switchAnimation(animationSet, 131, animationSet, 132);
            else
                AnimationManager::getInstance()->switchAnimation(animationSet, 131, animationSet, 131);
            field4a8 = false;
            animation = 131;
        } else {
            running = false;
            if (speed > 0.5f) {
                animation = alternate ? 123 : 3;
            } else if (speed > 0.0f) {
                animation = alternate ? 164 : 5;
            } else {
                scale = 1.0f;
                animation = 83;
            }
        }
    }
    playAnimation(animation, scale, true, 1, 125, false);
    return scale;
}
