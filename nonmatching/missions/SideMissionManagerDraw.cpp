// SideMissionManager::draw: side-mission timer text.
// Reconstructed from Miami retail assembly.
// Nonmatching candidate; see the .md file next to this source.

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
    static bool s_isInMenu;
};

class Mission {
public:
    int getState() const;
};

class StoryManager {
public:
    static StoryManager* getInstance();

    int unknown0;
    Mission* mission;       // +4
};

class SideMission {
public:
    int getTimer();
};

class SideMissionManager {
public:
    static bool isInSideMission();
    static void draw();

    static SideMission* s_currentMission;
};

void SideMissionManager::draw()
{
    if (s_currentMission && StoryManager::getInstance()->mission->getState() != 4) {
        int timer;
        if (isInSideMission() && (timer = s_currentMission->getTimer()) >= 0 && !ScriptManager::s_isInMenu) {
            char text[12];
            sprintf(text, "%02d:%02d.%02d", timer / 60000, (timer / 1000) % 60, (timer % 1000) / 10);
            MenuManager::getInstance()->setText(MenuManager::MissionTimerText, text, 0);
        } else if (MenuManager::getInstance()->getText(MenuManager::MissionTimerText)) {
            MenuManager::getInstance()->setText(MenuManager::MissionTimerText, 0, 0);
        }
    }
}
