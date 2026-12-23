// MissionConditionSneakFrom.cpp translation unit (retail
// sources/Game/Scripts/MissionConditionSneakFrom.cpp), merged from
// mission-trivial, with the constructors and destructors folded in from the
// legacy-a pool worker. Class shape follows gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/missions/IMissionCondition.h;
// MIT notice in src/game/world/WCH-LICENSE.txt. Bodies are reconstructed from
// Miami retail assembly. The condition fails once the watched character has
// noticed the player (or the player's vehicle) for two seconds.
// Retail builds the file with -fno-data-sections: the header statics
// glitch::ps::vHalf and the gameloft::ai transition tables share the TU's
// .bss and .rodata blocks; their initialisers make up the static initializer.
// That header block follows the char-mission worker's
// MissionConditionStayWithin.cpp (7142800).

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

#define UNOBSERVED_SLOT(n) virtual void unobservedSlot##n();
#define UNOBSERVED_SLOTS10(t)                                                   \
    UNOBSERVED_SLOT(t##0) UNOBSERVED_SLOT(t##1) UNOBSERVED_SLOT(t##2)           \
    UNOBSERVED_SLOT(t##3) UNOBSERVED_SLOT(t##4) UNOBSERVED_SLOT(t##5)           \
    UNOBSERVED_SLOT(t##6) UNOBSERVED_SLOT(t##7) UNOBSERVED_SLOT(t##8)           \
    UNOBSERVED_SLOT(t##9)

class LevelObject {
public:
    UNOBSERVED_SLOTS10()
    UNOBSERVED_SLOTS10(1)
    UNOBSERVED_SLOTS10(2)
    UNOBSERVED_SLOT(30) UNOBSERVED_SLOT(31) UNOBSERVED_SLOT(32) UNOBSERVED_SLOT(33)
    virtual bool isDead();              // +136

    void showHighlight(int duration);
};

class Character : public LevelObject {
public:
    unsigned char unobserved04[0x64c - 0x4];
    Character* seenTarget;              // +0x64c
};

// Player's primary base. Only the consumed slot is named.
class IMapTrackable {
public:
    UNOBSERVED_SLOTS10()
    UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11) UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13)
    UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15) UNOBSERVED_SLOT(16)
    virtual Character* getDisguise();   // +68
};

#undef UNOBSERVED_SLOTS10
#undef UNOBSERVED_SLOT

class Player : public IMapTrackable, public Character {
public:
    static Player* s_player;
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject* object, bool display, bool blink);
};

class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const;
};

class MissionConditionSneakFrom : public IMissionCondition {
public:
    MissionConditionSneakFrom(Character* target, bool highlight);
    virtual ~MissionConditionSneakFrom();
    virtual bool evaluate(int elapsed);
    virtual void draw() {}
    virtual int cause() const;

private:
    Character* target; // +4
    int timer;         // +8
    bool spotted;      // +0xc
};

bool MissionConditionSneakFrom::evaluate(int elapsed)
{
    if (!target || target->isDead())
        return false;
    if (spotted) {
        timer -= elapsed;
    } else {
        Character* seen = target->seenTarget;
        Player* player = Player::s_player;
        if (seen == player || (seen && player->getDisguise() == seen)) {
            spotted = true;
            timer = 2000;
        }
    }
    return !spotted || timer > 0;
}

int MissionConditionSneakFrom::cause() const
{
    return 0x305e;
}

MissionConditionSneakFrom::~MissionConditionSneakFrom()
{
    CHudManager::displayOnMinimap(target, false, true);
    target->showHighlight(-1);
}

MissionConditionSneakFrom::MissionConditionSneakFrom(Character* target, bool highlight)
    : target(target), timer(0), spotted(false)
{
    target->showHighlight(2);
    CHudManager::displayOnMinimap(this->target, true, true);
    if (!highlight)
        this->target->showHighlight(-1);
}
