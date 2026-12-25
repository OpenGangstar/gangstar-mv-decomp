// Reconstructed from Miami retail assembly.
// Application::HandleEvent reacts to glf application events: orientation
// changes, focus loss and sleep-timer resets.

namespace glf {

struct Event {
    unsigned int value;

    unsigned int getType() const { return value & 0xffffff; }
};

}

namespace glitch {
namespace video {

enum E_ORIENTATION {
    EOO_0,
    EOO_90,
    EOO_180,
    EOO_270
};

}
}

extern bool gAfterPostPostInit;
extern bool gIsSuspended;

void showStatusBar(bool show);

class GS3DStuff {
public:
    static void SetCurrentOrientation(glitch::video::E_ORIENTATION orientation);

    static bool b_isAutoOri;
    static int s_orientation;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class MenuManager {
public:
    static MenuManager* getInstance();
    bool isInGameMenu() const;
    void popAll(bool animate);
};

class CHudManager {
public:
    bool isLocked() const;
    bool isMinimapVisible();

    static CHudManager* s_hudManager;
};

class Player {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void slot03();
    virtual void slot04();
    virtual bool isActive();                // +0x14

    static Player* s_player;
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void pauseAllSounds();
};

class GSInGameMenu {
public:
    static void switchFadein(bool fade);
};

class StateMachine {
public:
    static StateMachine* getInstance();
    template <class T> T* pushState();

    static bool s_isInMainMenu;
};

class Application {
public:
    bool HandleEvent(glf::Event event, const void* data);

    static bool s_inInterrupt;
    static int g_sleepTimer;
    static bool s_isInIGMFirst;
    static bool s_isInLoadingAll;
};

bool Application::HandleEvent(glf::Event event, const void* data)
{
    switch (event.getType()) {
    case 3:
        ScriptManager::getInstance()->isInCinematic();
        if (!gAfterPostPostInit) {
            if (GS3DStuff::b_isAutoOri)
                GS3DStuff::SetCurrentOrientation(glitch::video::EOO_270);
        } else if (GS3DStuff::b_isAutoOri) {
            GS3DStuff::SetCurrentOrientation(glitch::video::EOO_270);
            if (MenuManager::getInstance()->isInGameMenu() && s_isInIGMFirst)
                showStatusBar(GS3DStuff::s_orientation == 3);
        }
        break;
    case 4:
        ScriptManager::getInstance()->isInCinematic();
        if (!gAfterPostPostInit) {
            if (GS3DStuff::b_isAutoOri)
                GS3DStuff::SetCurrentOrientation(glitch::video::EOO_90);
        } else if (GS3DStuff::b_isAutoOri) {
            GS3DStuff::SetCurrentOrientation(glitch::video::EOO_90);
            if (MenuManager::getInstance()->isInGameMenu() && s_isInIGMFirst)
                showStatusBar(GS3DStuff::s_orientation == 3);
        }
        break;
    case 8:
        g_sleepTimer = 0;
        break;
    case 9:
        if (!gAfterPostPostInit) {
            s_inInterrupt = true;
            g_sleepTimer = 0;
            gIsSuspended = true;
            break;
        }
        {
            CHudManager* hud = CHudManager::s_hudManager;
            if ((hud->isMinimapVisible() && !hud->isLocked()) || (Player::s_player && Player::s_player->isActive())) {
                SoundManager::getInstance()->pauseAllSounds();
                GSInGameMenu::switchFadein(false);
                StateMachine::getInstance()->pushState<GSInGameMenu>();
            } else if (!StateMachine::s_isInMainMenu && MenuManager::getInstance()->isInGameMenu()
                       && !s_isInIGMFirst) {
                SoundManager::getInstance()->pauseAllSounds();
                GSInGameMenu::switchFadein(true);
                MenuManager::getInstance()->popAll(false);
                StateMachine::getInstance()->pushState<GSInGameMenu>();
            }
        }
        if (!s_isInLoadingAll) {
            s_inInterrupt = true;
            g_sleepTimer = 1;
        } else {
            s_inInterrupt = true;
            g_sleepTimer = 0;
            gIsSuspended = true;
        }
        break;
    }
    return false;
}
