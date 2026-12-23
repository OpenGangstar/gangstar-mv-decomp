// MissionConditionBeQuick.cpp: one source for the retail translation unit
// MissionConditionBeQuick.cpp (STT_FILE #6263, retail path
// sources/Game/Scripts/MissionConditionBeQuick.cpp), verified in per-TU mode
// (miami_tu_v1). It merges the former unit MissionConditionBeQuickEvaluate and this
// file's function from MissionTrivial on one class view. Functions appear in retail
// address order. Retail compiled this file with -fstack-protector (evaluate's text
// buffer is guarded).
//
// Not selected here: the destructors (closed miami_mission_condition_be_quick_dtors_v2
// profile, unit mission-condition-be-quick-destructors); the retail-WEAK
// IMissionCondition destructors and cause (no matched caller; cause stays in unit
// mission-trivial); and the static initializer.
//
// Reconstructed from Miami retail assembly.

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

// The mission condition interface. Its members are declared here only.
class IMissionCondition {
public:
    virtual ~IMissionCondition();
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
};

// A countdown: the mission fails when the time runs out.
class MissionConditionBeQuick : public IMissionCondition {
public:
    explicit MissionConditionBeQuick(int time);
    // Defined in this file by unit mission-condition-be-quick-destructors; declared
    // first, it is the key function and keeps the vtable out of this source.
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
