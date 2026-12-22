// Menus::ServiceMissions::Update. Reconstructed from Miami retail assembly.
//
// Four confirmations can be pending: start, abort, restart and replay of the
// selected mission. Each is cleared and, when the player confirmed, carried
// out on the mission widget (6) before returning to the map.

namespace glitch {
namespace core {
template <typename T>
class vector3d {
public:
    T X;
    T Y;
    T Z;
};
}  // namespace core
}  // namespace glitch

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int channel);
};

class Script {
public:
    int getMissionID() const;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isChapterStartup(const Script* script) const;

private:
    unsigned char unknown0[20];

public:
    Script* currentScript;  // 20
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    int MiniSaveCurrentMissionID() const;
    void MiniSaveLoad();

private:
    int unknown0;
    int unknown4;
};

class GS3DStuff {
public:
    static void streamingInit();
};

class MenuWidget {
public:
    virtual ~MenuWidget();
};

namespace Widgets {

class Mission : public MenuWidget {
public:
    void Start();
    void Abort();

private:
    unsigned char unknown4[16];

public:
    Script* script;   // 20
    Script* running;  // 24
};

}  // namespace Widgets

class MenuState {
public:
    virtual ~MenuState();
    virtual void Update(int elapsed);
};

class MenuManager {
public:
    static MenuManager* getInstance();
    MenuState* getState(const char* name) const;
    void popTo(const char* name, bool animate, bool notify);
    void closeTutorial();

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

private:
    unsigned char unknown0[488];
    MenuWidget** widgets;  // 488
    int widgetCount;       // 492
    unsigned char unknown496[8];

public:
    bool missionSelected;  // 504
};

namespace Menus {

void arrowFix();

static const char confirmMenuName[] = "Confirm";
static const char mapMenuName[] = "Map";

class Confirm : public MenuState {
public:
    bool Confirmed() const;
};

class Services : public MenuState {
public:
    virtual ~Services();

private:
    unsigned char unknown4[108];
};

class ServiceMissions : public Services {
public:
    virtual ~ServiceMissions();
    virtual void Update(int elapsed);

private:
    bool startPending;    // 112
    bool abortPending;    // 113
    bool restartPending;  // 114
    bool replayPending;   // 115
};

void ServiceMissions::Update(int)
{
    MenuManager* manager = MenuManager::getInstance();
    Confirm* confirmation = static_cast<Confirm*>(manager->getState(confirmMenuName));
    if (startPending) {
        startPending = false;
        if (confirmation->Confirmed()) {
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            static_cast<Widgets::Mission*>(manager->getWidgetByIndex(6))->Start();
            arrowFix();
            manager->popTo(mapMenuName, true, true);
            manager->closeTutorial();
            manager->missionSelected = true;
            GS3DStuff::streamingInit();
        } else {
            SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
        }
    }
    if (abortPending) {
        abortPending = false;
        if (confirmation->Confirmed()) {
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            static_cast<Widgets::Mission*>(manager->getWidgetByIndex(6))->Abort();
            arrowFix();
            manager->popTo(mapMenuName, true, true);
            manager->closeTutorial();
            if (ScriptManager::getInstance()->isChapterStartup(ScriptManager::getInstance()->currentScript))
                manager->missionSelected = true;
        } else {
            SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
            arrowFix();
        }
    }
    if (restartPending) {
        restartPending = false;
        if (confirmation->Confirmed()) {
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            Widgets::Mission* mission = static_cast<Widgets::Mission*>(manager->getWidgetByIndex(6));
            mission->Abort();
            mission->Start();
            arrowFix();
            manager->popTo(mapMenuName, true, true);
            manager->closeTutorial();
            manager->missionSelected = true;
            GS3DStuff::streamingInit();
        } else {
            SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
            arrowFix();
        }
    }
    if (replayPending) {
        replayPending = false;
        if (confirmation->Confirmed()) {
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            Widgets::Mission* mission = static_cast<Widgets::Mission*>(manager->getWidgetByIndex(6));
            SaveGame save;
            if (mission->running == mission->script)
                mission->Abort();
            if (save.MiniSaveCurrentMissionID() != mission->script->getMissionID()) {
                mission->Start();
            } else {
                save.MiniSaveLoad();
                mission->running = mission->script;
            }
            arrowFix();
            manager->popTo(mapMenuName, true, true);
            manager->closeTutorial();
            manager->missionSelected = true;
            GS3DStuff::streamingInit();
        } else {
            SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
            arrowFix();
        }
    }
}

}  // namespace Menus
