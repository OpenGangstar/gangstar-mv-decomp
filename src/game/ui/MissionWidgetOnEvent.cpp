// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp (Widgets::Mission::OnEvent). Its MIT notice is
// retained in WCH-LICENSE.txt. Miami asks for confirmation instead of
// starting directly: it flags the ServiceMissions state (start over a mini
// save, replay of the current mission, plain start, or abort) and pushes the
// Confirm dialog with text 0x1024.

extern "C" int strcmp(const char*, const char*);

namespace glitch {
namespace core {
template<class T> class vector3d;
}
}

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);
};

class MenuState;

class MenuManager {
public:
    static MenuManager* getInstance();
    MenuState* getState(const char* name) const;
    void push(const char* name, bool keep);

    static bool s_swipeAction;
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    bool MiniSaveExists() const;

private:
    unsigned char storage[8];
};

namespace Menus {
class Dialog {
public:
    void SetMessage(int id);
};

struct ServiceMissionsFlags {
    unsigned char unknown0[112];
    bool confirmStart;
    bool confirmAbort;
    bool confirmReplay;
    bool confirmOverwrite;
};
}

namespace gameswf {
class character;
}

class RenderFX {
public:
    struct Event {
        int unknown0;
        const char* characterName;
        int type;
        unsigned char unknown0c[36 - 12];
        bool consumed;
    };
};


class MenuWidget {
public:
    virtual bool AutoHide() const;
    virtual void Show();
    virtual void Hide(bool animate);
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

protected:
    gameswf::character* character;
    RenderFX* renderFX;
    MenuState* listener;

private:
    bool visible;
    bool enabled;
};

namespace Widgets {

class Mission : public MenuWidget {
public:
    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

private:
    int currentMission;
    int selectedMission;
};

}

static const char startMissionButton[] = "btnStartMission";
static const char abortMissionButton[] = "btnAbortMission";
static const char serviceMissionsMenuName[] = "ServiceMissions";
static const char confirmMenuName[] = "Confirm";

static inline Menus::ServiceMissionsFlags* serviceMissionsFlags(MenuManager* manager)
{
    return reinterpret_cast<Menus::ServiceMissionsFlags*>(manager->getState(serviceMissionsMenuName));
}

void Widgets::Mission::OnEvent(RenderFX::Event& event)
{
    switch (event.type) {
    case 6: {
        const char* name = event.characterName;
        if (strcmp(name, startMissionButton) == 0) {
            if (!MenuManager::s_swipeAction) {
                MenuManager* manager = MenuManager::getInstance();
                SaveGame save;
                if (save.MiniSaveExists())
                    serviceMissionsFlags(manager)->confirmOverwrite = true;
                else if (selectedMission == currentMission)
                    serviceMissionsFlags(manager)->confirmReplay = true;
                else
                    serviceMissionsFlags(manager)->confirmStart = true;
                reinterpret_cast<Menus::Dialog*>(manager->getState(confirmMenuName))->SetMessage(0x1024);
                manager->push(confirmMenuName, false);
                event.consumed = true;
            }
        } else if (strcmp(name, abortMissionButton) == 0) {
            if (!MenuManager::s_swipeAction) {
                MenuManager* manager = MenuManager::getInstance();
                serviceMissionsFlags(manager)->confirmAbort = true;
                reinterpret_cast<Menus::Dialog*>(manager->getState(confirmMenuName))->SetMessage(0x1024);
                manager->push(confirmMenuName, false);
                event.consumed = true;
            }
        }
        break;
    }
    }
}
