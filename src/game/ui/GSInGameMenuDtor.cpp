// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSInGameMenu.cpp (GSInGameMenu::dtor). Its MIT notice is
// retained in WCH-LICENSE.txt. Miami refreshes an on-foot player, stops sound
// 12, reactivates the HUD screen and restores the pending mission objective
// texts when the in-game menu closes.

class StateMachine;

class SoundManager {
public:
    static SoundManager* getInstance();
    void stop(int sound, int channel, float fade);
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void resume();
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
    void showTexts();
    bool isCurrentState(const char* name) const;
    void setText(eText text, int id, int* arguments);
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    void clear();
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void unlock();
    void activateScreen();
};

class Character {
public:
    bool isInAVehicle() const;

private:
    void* vtable;
};

class PlayerBase {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void refresh();
};

class Player : public PlayerBase, public Character {
public:
    static Player* s_player;

    unsigned char unknownFields[0x459 - 8];
    bool hidden;
    bool frozen;
};

extern bool missionObjectiveDrawn;
extern bool newMissionObjectiveDrawn;
extern int missionObjectiveTextID;
extern int newMissionObjectiveTextID;

class GSInGameMenu {
public:
    virtual ~GSInGameMenu();
    void dtor(const StateMachine* machine);
};

static const char blockingTutorialMenuName[] = "BlockingTutorial";

void GSInGameMenu::dtor(const StateMachine*)
{
    if (!Player::s_player->isInAVehicle() && !Player::s_player->hidden && !Player::s_player->frozen)
        Player::s_player->refresh();
    SoundManager::getInstance()->stop(12, -1, 0.0f);

    MenuManager* menuManager = MenuManager::getInstance();
    menuManager->showTexts();
    Application::GetInstance();
    ScriptManager::getInstance()->resume();
    CHudManager* hud;
    if (!menuManager->isCurrentState(blockingTutorialMenuName)) {
        hud = CHudManager::s_hudManager;
        hud->unlock();
    } else {
        hud = CHudManager::s_hudManager;
    }
    TouchScreenBase::s_touchScreenBase->clear();
    hud->activateScreen();

    if (missionObjectiveDrawn) {
        MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(9), missionObjectiveTextID, 0);
        missionObjectiveTextID = -1;
        missionObjectiveDrawn = false;
    }
    if (newMissionObjectiveDrawn) {
        MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(10), newMissionObjectiveTextID, 0);
        newMissionObjectiveTextID = -1;
        newMissionObjectiveDrawn = false;
    }
}
