// MissionConditionStayWithin::evaluate: keep the player near a target.
// Reconstructed from Miami retail assembly.
// Nonmatching candidate; see the .md file next to this source.
// Partial Miami ABI view only; slot and field names are provisional.

extern "C" int sprintf(char* buffer, const char* format, ...);

namespace glitch {
namespace core {
template <typename T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d& other) const { return (*this - other).getLengthSQ(); }

    T X, Y, Z;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

#define UNOBSERVED_SLOT(n) virtual void unobservedSlot##n();

class ISceneNode;

class LevelObject {
public:
    enum { TypeVehicle = 9 };
    static signed char s_type[];

    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3)
    UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5) UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7)
    UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15)
    UNOBSERVED_SLOT(16) UNOBSERVED_SLOT(17) UNOBSERVED_SLOT(18) UNOBSERVED_SLOT(19)
    UNOBSERVED_SLOT(20) UNOBSERVED_SLOT(21) UNOBSERVED_SLOT(22)
    virtual vector3df GetPosition() const;          // +92

    int unknown4;
    int unknown8;
    int unknown12;
    ISceneNode* sceneNode;                          // +16
    unsigned char unknown20[0x24 - 0x14];
    unsigned char type;                             // +36
};

class Character : public LevelObject {
public:
    bool isInAVehicle() const;
};

class PlayerPrimary {
public:
    UNOBSERVED_SLOT(30) UNOBSERVED_SLOT(31) UNOBSERVED_SLOT(32) UNOBSERVED_SLOT(33)
    UNOBSERVED_SLOT(34) UNOBSERVED_SLOT(35) UNOBSERVED_SLOT(36) UNOBSERVED_SLOT(37)
    UNOBSERVED_SLOT(38) UNOBSERVED_SLOT(39) UNOBSERVED_SLOT(40) UNOBSERVED_SLOT(41)
    UNOBSERVED_SLOT(42) UNOBSERVED_SLOT(43) UNOBSERVED_SLOT(44) UNOBSERVED_SLOT(45)
    UNOBSERVED_SLOT(46)
    virtual LevelObject* getVehicle() const;        // +68
};

#undef UNOBSERVED_SLOT

class Player : public PlayerPrimary, public Character {
public:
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

    unsigned char unknown0[0x179e0];
    StringManager* stringManager;                   // +0x179e0
};

class MenuManager {
public:
    enum eText {
        MissionTimerText = 16,
        StayWithinText = 17
    };

    static MenuManager* getInstance();
    void setText(eText id, const char* text, int* params);
    const char* getText(eText id) const;
};

class ScriptManager {
public:
    static bool s_isInMenu;
};

class IMissionCondition {
public:
    virtual ~IMissionCondition();
    virtual bool evaluate(int elapsed) = 0;
};

class MissionConditionStayWithin : public IMissionCondition {
public:
    virtual ~MissionConditionStayWithin();
    virtual bool evaluate(int elapsed);

private:
    LevelObject* target;    // +4
    int distanceSquared;    // +8
    int timer;              // +12
    int timerLimit;         // +16
    int timeLimit;          // +20
};

static inline void showMissionTimer(char* text, int time)
{
    sprintf(text, "%02d:%02d.%02d", time / 60000, (time / 1000) % 60, (time % 1000) / 10);
}

bool MissionConditionStayWithin::evaluate(int elapsed)
{
    int distance = -1;
    if (LevelObject::s_type[target->type] == LevelObject::TypeVehicle || target->sceneNode) {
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
                Application::GetInstance()->stringManager->getString(timeLimit), 0);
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
