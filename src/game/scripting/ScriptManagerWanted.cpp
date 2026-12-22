// Reconstructed from Miami retail assembly.
// ScriptManager::showLoading and ScriptManager::lockWantedLevel.

struct WantedLevelLock {
    int level;                              // +0
    int previousLevel;                      // +4
    int unknown08;
    int duration;                           // +12
    bool expired;                           // +16
    bool keepAfterMission;                  // +17
    bool active;                            // +18
};

extern WantedLevelLock wll;

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();

    void* unknown00;
    int level;                              // +4
};

class StateMachine {
public:
    static bool s_isInMainMenu;
};

class MenuManager {
public:
    enum eText {
        TextLoading = 22,
        ET_FORCE_32BIT = 0x7fffffff
    };

    static MenuManager* getInstance();
    void setText(eText text, int value, int* arguments);
};

class ScriptManager {
public:
    void showLoading();
    void lockWantedLevel(int level, int duration, bool keepAfterMission);
};

void ScriptManager::showLoading()
{
    if (!StateMachine::s_isInMainMenu)
        MenuManager::getInstance()->setText(MenuManager::TextLoading, 0x6000, 0);
}

void ScriptManager::lockWantedLevel(int level, int duration, bool keepAfterMission)
{
    wll.level = level;
    wll.previousLevel = WantedLevelManager::getInstance()->level;
    wll.duration = duration;
    wll.keepAfterMission = keepAfterMission;
    wll.active = true;
    wll.expired = false;
}
