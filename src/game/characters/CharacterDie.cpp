// Character::die(bool, bool), Miami reconstruction from retail assembly.
// Picks the death animation (a special one when killed while idle/aiming and not in a vehicle),
// plays the death sound, removes collisions, shows the blood puddle, records achievements and
// releases the driven vehicle. The second argument is unused. Partial ABI view; unnamed members
// are named by offset.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
};
}
namespace scene {
class ISceneNode {
public:
    core::vector3d<float> getAbsolutePosition() const;
};
}
}

class Character;

class CharacterAnimator {
public:
    bool isCurrentMainAnimation(int animation) const;
    unsigned char storage[4];
};

class AchievementManager {
public:
    void recordNumPplBurntStat();
    void recordDeath(Character& character);
    static AchievementManager* const s_achievementManager;
};

class Vehicle {
public:
    void setDriver(Character* driver);
    Character* getDriver() const { return driver; }
    unsigned char unobserved0[640];
    Character* driver; // 640
};

struct Owner {
    unsigned char unobserved0[284];
    unsigned int flags; // 284: bit 0 allows the idle death animation
};

struct VehicleSeat {
    unsigned char unobserved0[292];
    bool exposed; // 292
};

class Toggle {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17();
    virtual void setVisible(bool visible); // slot 18 (+72)
};

class Attachment {
public:
    unsigned char unobserved0[140];
    Toggle* toggle; // 140
};

class LevelObject {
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
    virtual Attachment* slot18(); // +72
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
    virtual void slot51(int sound); // +204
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
    virtual VehicleSeat* slot67(); // +268
    virtual void slot68();
    virtual void slot69();
    virtual void slot70();
    virtual void slot71(); // +284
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
    virtual void slot96();
    virtual void slot97();
    virtual void slot98(int animation, float speed, bool flag, int layer, int priority, int extra); // +392
    int GetMetatype();
};

class Character : public LevelObject {
public:
    void die(bool idleDeath, bool unused);

    bool isInAVehicle() const;
    bool isCurrentPlayer() const;
    void removeSubAnimation(int layer);
    void removeCollisions();
    void showBloodPuddle(const glitch::core::vector3d<float>& position, bool idleDeath);
    void removeBloodPuddle();

    unsigned char unobserved4[12];
    Owner* owner;                          // 16
    unsigned char unobserved20[24];
    CharacterAnimator animator;            // 44
    unsigned char unobserved48[704];
    glitch::scene::ISceneNode* sceneNode;  // 752
    unsigned char unobserved756[349];
    bool b1105;                            // 1105
    unsigned char unobserved1106[43];
    bool b1149;                            // 1149
    unsigned char unobserved1150[14];
    int state;                             // 1164
    unsigned char unobserved1168[200];
    Vehicle* vehicle;                      // 1368
    unsigned char unobserved1372[40];
    unsigned int stateFlags;               // 1412
    unsigned char unobserved1416[36];
    int subAnimation;                      // 1452
    unsigned char unobserved1456[181];
    bool b1637;                            // 1637
    unsigned char unobserved1638[127];
    bool burning;                          // 1765
};

class Player : public Character {
public:
    static Player* s_player;
};

void Character::die(bool idleDeath, bool)
{
    slot71();
    b1149 = false;
    if (!subAnimation)
        removeSubAnimation(0);

    if (idleDeath && !animator.isCurrentMainAnimation(74) && !animator.isCurrentMainAnimation(73)
        && !animator.isCurrentMainAnimation(72) && !animator.isCurrentMainAnimation(26)
        && !animator.isCurrentMainAnimation(27) && !animator.isCurrentMainAnimation(28)
        && !animator.isCurrentMainAnimation(29) && !animator.isCurrentMainAnimation(30)
        && !animator.isCurrentMainAnimation(94) && !isInAVehicle() && (owner->flags & 1)
        && !subAnimation) {
        slot98(89, 1.0f, false, 6, 125, 0);
        stateFlags |= 0x2000;
    } else {
        slot98(72, 1.0f, false, 6, 125, 0);
        stateFlags |= 0x4000;
    }

    if (isInAVehicle() && slot67()->exposed) {
        slot51(29);
    } else {
        if (state == 4)
            slot51(24);
        if (state != 5)
            slot51(14);
    }

    removeCollisions();
    glitch::core::vector3d<float> position = sceneNode->getAbsolutePosition();
    showBloodPuddle(position, idleDeath);

    if (isCurrentPlayer()) {
        if (Player::s_player->slot18() && Player::s_player->slot18()->toggle)
            Player::s_player->slot18()->toggle->setVisible(false);
        removeBloodPuddle();
    }

    if (GetMetatype() != 4) {
        if (burning)
            AchievementManager::s_achievementManager->recordNumPplBurntStat();
        AchievementManager::s_achievementManager->recordDeath(*this);
    }

    if (vehicle && vehicle->getDriver() == this)
        vehicle->setDriver(0);
    b1105 = false;
    b1637 = false;
    stateFlags &= ~1u;
}
