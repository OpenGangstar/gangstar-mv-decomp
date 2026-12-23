// MissionConditionDriveWell.cpp: one source for the retail translation unit
// MissionConditionDriveWell.cpp (STT_FILE #6290), verified in miami_tu_v1. It merges
// the draw hook of the former split unit MissionTrivial.cpp and pool work (the
// constructors, from MissionConditionConstructors.cpp, and the destructors, from
// MissionConditionDriveWellDestructors.cpp) on one class view. Functions appear in
// retail address order. Not defined here yet: evaluate, the key function, so the
// vtable stays external for now (see
// nonmatching/missions/MissionConditionDriveWellEvaluate.md).
//
// Reconstructed from Miami retail assembly; class shapes follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984 src/game/missions/IMissionCondition.h and
// MissionConditionDriveWell.{h,cpp}. See src/game/world/WCH-LICENSE.txt. LevelObject,
// Vehicle, CHudManager and WantedLevelManager are minimal partial views.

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
    UNOBSERVED_SLOT(30) UNOBSERVED_SLOT(31) UNOBSERVED_SLOT(32)
    virtual int getMaxHealth() const; // +132
};

#undef UNOBSERVED_SLOTS10
#undef UNOBSERVED_SLOT

class Vehicle : public LevelObject {
};

class CHudManager {
public:
    void showSpyGauge(bool show);
    void useSpyBGInSpyGauge();
    void useDriveWellBGInSpyGauge();

    static CHudManager* s_hudManager;
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();

    int unknown00;
    int wantedLevel; // +4
};

class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const;
};

class MissionConditionDriveWell : public IMissionCondition {
public:
    virtual bool evaluate(int elapsed);
    MissionConditionDriveWell(Vehicle* vehicle);
    virtual ~MissionConditionDriveWell();
    virtual void draw();

private:
    Vehicle* vehicle;    // +4
    int maxHealth;       // +8
    int wantedLevel;     // +0xc
    float limit;         // +0x10
    int unknown14;
    int unknown18;
    int unknown1c;
    int unknown20;
};

void MissionConditionDriveWell::draw()
{
}

MissionConditionDriveWell::MissionConditionDriveWell(Vehicle* vehicle)
    : vehicle(vehicle)
{
    maxHealth = vehicle->getMaxHealth();
    wantedLevel = WantedLevelManager::getInstance()->wantedLevel;
    limit = 1000.0f;
    unknown14 = 0;
    unknown18 = 0;
    unknown1c = 0;
    unknown20 = 0;
    CHudManager* hud = CHudManager::s_hudManager;
    hud->showSpyGauge(true);
    hud->useDriveWellBGInSpyGauge();
}

MissionConditionDriveWell::~MissionConditionDriveWell()
{
    CHudManager* hud = CHudManager::s_hudManager;
    hud->showSpyGauge(false);
    hud->useSpyBGInSpyGauge();
}
