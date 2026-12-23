// Reconstructed from Miami retail assembly.
// MissionConditionStayWithin.cpp translation unit (retail file symbol
// index 6491). Class shapes follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/MissionCondition*.{h,cpp}; draw, the structors and the
// destructors are from legacy-a's units.
// The condition fails when the player strays too far from the target. The
// constructor highlights the target and shows it on the minimap (except type
// 9 objects); the destructor undoes both and clears the timer texts. draw
// moves the highlight to the vehicle the target character drives.
// evaluate() is declared first, so it stays the key function and this unit
// emits no vtable.
// Retail builds the file with -fno-data-sections: the header statics
// glitch::ps::vHalf and the gameloft::ai transition tables share the TU's
// .bss and .rodata blocks; their initialisers make up the static
// initializer.
// Partial Miami ABI views; slot and field names are placeholders.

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

struct ObjectState {
    unsigned char unobserved000[0x11c];
    unsigned int flags; // +0x11c
};

class LevelObject {
public:
    UNOBSERVED_SLOTS10()
    UNOBSERVED_SLOTS10(1)
    UNOBSERVED_SLOTS10(2)
    UNOBSERVED_SLOTS10(3)
    UNOBSERVED_SLOTS10(4)
    UNOBSERVED_SLOTS10(5)
    UNOBSERVED_SLOT(60) UNOBSERVED_SLOT(61) UNOBSERVED_SLOT(62) UNOBSERVED_SLOT(63)
    UNOBSERVED_SLOT(64) UNOBSERVED_SLOT(65) UNOBSERVED_SLOT(66)
    virtual LevelObject* getVehicle(); // +268

    void showHighlight(int duration);
    bool isHighlighted() const { return state && (state->flags & 1); }
    int getType() const { return s_type[typeId]; }

    static signed char s_type[];

    unsigned char unobserved004[0x14 - 0x4];
    ObjectState* state;   // +0x14
    unsigned char unobserved018[0x24 - 0x18];
    unsigned char typeId; // +0x24
};

#undef UNOBSERVED_SLOTS10
#undef UNOBSERVED_SLOT

class GameObjectManager {
public:
    static bool isCharacter(const LevelObject* object);
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject* object, bool display, bool blink);
};

class MenuManager {
public:
    enum eText {
        MissionTimerText = 16,
        StayWithinText = 17,
        TextForceWidth = 0x7fffffff
    };

    static MenuManager* getInstance();
    void setText(eText slot, const char* text, int* arguments);
};

class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const;
};

class MissionConditionStayWithin : public IMissionCondition {
public:
    virtual bool evaluate(int elapsed);
    MissionConditionStayWithin(LevelObject* target, int distance, int timeLimit);
    virtual ~MissionConditionStayWithin();
    virtual void draw();
    virtual int cause() const;

private:
    LevelObject* target;  // +4
    int distanceSquared;  // +8
    int timer;            // +0xc
    int timerLimit;       // +0x10
    int timeLimit;        // +0x14
};

int MissionConditionStayWithin::cause() const
{
    return 0x305d;
}

void MissionConditionStayWithin::draw()
{
    if (!GameObjectManager::isCharacter(target))
        return;
    LevelObject* character = target;
    if (character->getVehicle()) {
        if (target->isHighlighted()) {
            target->showHighlight(-1);
            character->getVehicle()->showHighlight(1);
        }
    } else if (!target->isHighlighted()) {
        target->showHighlight(1);
    }
}

MissionConditionStayWithin::~MissionConditionStayWithin()
{
    CHudManager::displayOnMinimap(target, false, true);
    target->showHighlight(-1);
    if (GameObjectManager::isCharacter(target)) {
        LevelObject* character = target;
        if (character->getVehicle())
            character->getVehicle()->showHighlight(-1);
    }
    MenuManager::getInstance()->setText(MenuManager::MissionTimerText, static_cast<const char*>(0), 0);
    MenuManager::getInstance()->setText(MenuManager::StayWithinText, static_cast<const char*>(0), 0);
}

MissionConditionStayWithin::MissionConditionStayWithin(LevelObject* target, int distance, int timeLimit)
    : target(target), distanceSquared(0), timer(10000), timerLimit(10000)
{
    target->showHighlight(1);
    if (this->target->getType() != 9)
        CHudManager::displayOnMinimap(this->target, true, true);
    int radius = distance / 100;
    this->timeLimit = timeLimit;
    distanceSquared = radius * radius;
}
