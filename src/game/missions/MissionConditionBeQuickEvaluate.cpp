// MissionConditionBeQuick::evaluate: mission countdown with on-screen timer.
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

class IMissionCondition {
protected:
    const void* vtable;
};

class MissionConditionBeQuick : public IMissionCondition {
public:
    bool evaluate(int elapsed);

protected:
    int remaining; // +4
};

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
