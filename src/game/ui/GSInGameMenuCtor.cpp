// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSInGameMenu.cpp (GSInGameMenu::ctor). Its MIT notice is
// retained in WCH-LICENSE.txt. Miami starts looping sound 12, deactivates the
// HUD screen and parks the visible mission objective texts while the in-game
// menu is open.

class StateMachine;

namespace glitch {
namespace core {
template<class T> class vector3d;
}
}

class SoundManager {
public:
    static SoundManager* getInstance();
    int playEx(int id, const glitch::core::vector3d<float>* position, bool loop, float volume, int channel,
               bool fade, float pitch, void (*callback)());

private:
    unsigned char unknown0[636];

public:
    bool forcePlay;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void pause();
};

class Application {
public:
    static Application* GetInstance();
};

class MenuManager {
public:
    enum eText {
        TextUnknown = 0
    };

    static MenuManager* getInstance();
    int getDepth() const;
    void hideTexts();
    void setText(eText text, int id, int* arguments);
    int getTextId(eText text) const;
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    void clear();
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void lock();
    void deactivateScreen();
};

extern bool missionObjectiveDrawn;
extern bool newMissionObjectiveDrawn;
extern int missionObjectiveTextID;
extern int newMissionObjectiveTextID;

class GSInGameMenu {
public:
    virtual ~GSInGameMenu();
    void ctor(const StateMachine* machine);

private:
    int fadeTimer;
    int fadeTarget;
    int fadeAlpha;
    int menuDepth;
};

void GSInGameMenu::ctor(const StateMachine*)
{
    menuDepth = MenuManager::getInstance()->getDepth();
    fadeTarget = fadeAlpha = 150;
    fadeTimer = 0;
    Application::GetInstance();
    ScriptManager::getInstance()->pause();
    MenuManager::getInstance()->hideTexts();
    SoundManager* sound = SoundManager::getInstance();
    sound->forcePlay = true;
    sound->playEx(12, 0, true, 1.0f, 0, true, 1.0f, 0);
    sound->forcePlay = false;
    CHudManager* hud = CHudManager::s_hudManager;
    hud->lock();
    TouchScreenBase::s_touchScreenBase->clear();
    hud->deactivateScreen();

    MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(0), -1, 0);
    if (MenuManager::getInstance()->getTextId(static_cast<MenuManager::eText>(9)) != -1) {
        missionObjectiveTextID = MenuManager::getInstance()->getTextId(static_cast<MenuManager::eText>(9));
        MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(9), -1, 0);
        missionObjectiveDrawn = true;
    }
    if (MenuManager::getInstance()->getTextId(static_cast<MenuManager::eText>(10)) != -1) {
        newMissionObjectiveTextID = MenuManager::getInstance()->getTextId(static_cast<MenuManager::eText>(10));
        MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(10), -1, 0);
        newMissionObjectiveDrawn = true;
    }
}
