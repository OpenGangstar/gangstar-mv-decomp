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
// evaluate counts the timer down while the player is outside the distance and
// shows it on screen. It is the key function, so this unit emits the vtable.
// Retail builds the file with -fstack-protector (evaluate guards its text).
// Retail builds the file with -fno-data-sections: the header statics
// glitch::ps::vHalf and the gameloft::ai transition tables share the TU's
// .bss and .rodata blocks; their initialisers make up the static
// initializer.
// Partial Miami ABI views; slot and field names are placeholders.

extern "C" int sprintf(char* buffer, const char* format, ...);

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d& other) const { return (*this - other).getLengthSQ(); }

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

class ISceneNode;

class LevelObject {
public:
    enum { TypeVehicle = 9 };

    UNOBSERVED_SLOTS10()
    UNOBSERVED_SLOTS10(1)
    UNOBSERVED_SLOT(20) UNOBSERVED_SLOT(21) UNOBSERVED_SLOT(22)
    virtual glitch::core::vector3d<float> GetPosition() const; // +92
    UNOBSERVED_SLOT(24) UNOBSERVED_SLOT(25) UNOBSERVED_SLOT(26)
    UNOBSERVED_SLOT(27) UNOBSERVED_SLOT(28) UNOBSERVED_SLOT(29)
    UNOBSERVED_SLOTS10(3)
    UNOBSERVED_SLOTS10(4)
    UNOBSERVED_SLOTS10(5)
    UNOBSERVED_SLOT(60) UNOBSERVED_SLOT(61) UNOBSERVED_SLOT(62) UNOBSERVED_SLOT(63)
    UNOBSERVED_SLOT(64) UNOBSERVED_SLOT(65) UNOBSERVED_SLOT(66)
    virtual LevelObject* getVehicle(); // +268

    void showHighlight(int duration);
    bool isHighlighted() const { return state && (state->flags & 1); }
    int getType() const { return s_type[typeId]; }
    // Vehicles always count as placed. The test has to be one inline function:
    // its result gives retail's branch estimate for the distance calculation.
    bool hasPosition() const { return s_type[typeId] == TypeVehicle || sceneNode != 0; }

    static signed char s_type[];

    unsigned char unobserved004[0x10 - 0x4];
    ISceneNode* sceneNode; // +0x10
    ObjectState* state;   // +0x14
    unsigned char unobserved018[0x24 - 0x18];
    unsigned char typeId; // +0x24
};

class Character : public LevelObject {
public:
    bool isInAVehicle() const;
};

class PlayerPrimary {
public:
    UNOBSERVED_SLOTS10()
    UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11) UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13)
    UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15) UNOBSERVED_SLOT(16)
    virtual LevelObject* getVehicle() const; // +68
};

#undef UNOBSERVED_SLOTS10
#undef UNOBSERVED_SLOT

class Player : public PlayerPrimary, public Character {
public:
    using PlayerPrimary::getVehicle;
    Character* character() { return this; }

    static Player* s_player;
};

class StringManager {
public:
    const char* getString(int id) const;
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unobserved000[0x179e0];
    StringManager* stringManager; // +0x179e0
};

class ScriptManager {
public:
    static bool s_isInMenu;
};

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
    const char* getText(eText slot) const;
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
    MissionConditionStayWithin(LevelObject* target, int distance, int messageId);
    virtual ~MissionConditionStayWithin();
    virtual void draw();
    virtual int cause() const;

private:
    LevelObject* target;  // +4
    int distanceSquared;  // +8
    int timer;            // +0xc
    int timerLimit;       // +0x10
    int messageId;        // +0x14, shown while the player is too far away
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

static inline void showMissionTimer(char* text, int time)
{
    sprintf(text, "%02d:%02d.%02d", time / 60000, (time / 1000) % 60, (time % 1000) / 10);
}

bool MissionConditionStayWithin::evaluate(int elapsed)
{
    int distance = -1;
    if (target->hasPosition()) {
        Player* player = Player::s_player;
        float distanceSQ;
        if (player->character()->isInAVehicle())
            distanceSQ = Player::s_player->getVehicle()->GetPosition().getDistanceFromSQ(target->GetPosition());
        else
            distanceSQ = Player::s_player->character()->GetPosition().getDistanceFromSQ(target->GetPosition());
        distance = static_cast<int>(distanceSQ / 10000.0f);
    }

    if (distance > distanceSquared) {
        timer -= elapsed;
        if (!MenuManager::getInstance()->getText(MenuManager::StayWithinText))
            MenuManager::getInstance()->setText(MenuManager::StayWithinText,
                Application::GetInstance()->stringManager->getString(messageId), 0);
    } else {
        timer = timerLimit;
        if (MenuManager::getInstance()->getText(MenuManager::StayWithinText))
            MenuManager::getInstance()->setText(MenuManager::StayWithinText, 0, 0);
    }

    if (timer != timerLimit && !ScriptManager::s_isInMenu) {
        if (timer < 0)
            timer = 0;
        char text[12];
        showMissionTimer(text, timer);
        MenuManager::getInstance()->setText(MenuManager::MissionTimerText, text, 0);
    } else {
        MenuManager::getInstance()->setText(MenuManager::MissionTimerText, 0, 0);
    }
    return timer > 0;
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

MissionConditionStayWithin::MissionConditionStayWithin(LevelObject* target, int distance, int messageId)
    : target(target), distanceSquared(0), timer(10000), timerLimit(10000)
{
    target->showHighlight(1);
    if (this->target->getType() != 9)
        CHudManager::displayOnMinimap(this->target, true, true);
    int radius = distance / 100;
    this->messageId = messageId;
    distanceSquared = radius * radius;
}
