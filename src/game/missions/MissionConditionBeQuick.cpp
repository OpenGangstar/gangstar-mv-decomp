// MissionConditionBeQuick.cpp: one source for the retail translation unit
// MissionConditionBeQuick.cpp (STT_FILE #6263, retail path
// sources/Game/Scripts/MissionConditionBeQuick.cpp), verified in per-TU mode
// (miami_tu_v1). It merges the former unit MissionConditionBeQuickEvaluate and this
// file's function from MissionTrivial on one class view. Functions appear in retail
// address order. Retail compiled this file with -fstack-protector (evaluate's text
// buffer is guarded).
//
// It also defines the destructors (formerly the closed
// miami_mission_condition_be_quick_dtors_v2 profile unit) and emits the vtable. The
// retail-WEAK IMissionCondition D1, D0 and cause come in through the interface's weak
// vtable (a declared COMDAT referrer).
//
// Reconstructed from Miami retail assembly.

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

extern "C" int sprintf(char* buffer, const char* format, ...);

class MenuManager {
public:
    enum eText {
        MissionTimerText = 16
    };

    static MenuManager* getInstance();
    void setText(eText id, const char* text, int* params);
    const char* getText(eText id) const;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;

    static bool s_isInMenu;
};

// The mission condition interface: header inlines only, so retail keeps its vtable, its
// D1/D0 and cause as weak copies in this file (no D2; discarded here).
class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const { return -1; }
};

// A countdown: the mission fails when the time runs out.
class MissionConditionBeQuick : public IMissionCondition {
public:
    explicit MissionConditionBeQuick(int time);
    virtual ~MissionConditionBeQuick();
    virtual bool evaluate(int elapsed);
    virtual void draw();

protected:
    int remaining; // +4
};

MissionConditionBeQuick::MissionConditionBeQuick(int time) : remaining(time) {}

void MissionConditionBeQuick::draw()
{
}

// Counts down and shows the remaining time as mm:ss.cc unless a cinematic or a menu is
// up (then any timer text is cleared); at zero the timer text is cleared and the
// condition fails.
bool MissionConditionBeQuick::evaluate(int elapsed)
{
    if (remaining <= 0) {
        MenuManager::getInstance()->setText(MenuManager::MissionTimerText, 0, 0);
        return false;
    }

    if (!ScriptManager::getInstance()->isInCinematic() && !ScriptManager::s_isInMenu) {
        char text[12];
        int time = remaining;
        sprintf(text, "%02d:%02d.%02d", time / 60000, (time / 1000) % 60, (time % 1000) / 10);
        MenuManager::getInstance()->setText(MenuManager::MissionTimerText, text, 0);
        remaining -= elapsed;
    } else if (MenuManager::getInstance()->getText(MenuManager::MissionTimerText)) {
        MenuManager::getInstance()->setText(MenuManager::MissionTimerText, 0, 0);
    }
    return true;
}

// Clears the mission timer text.
MissionConditionBeQuick::~MissionConditionBeQuick()
{
    MenuManager::getInstance()->setText(MenuManager::MissionTimerText, 0, 0);
}
