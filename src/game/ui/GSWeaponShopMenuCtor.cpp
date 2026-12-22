// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSWeaponShopMenu.cpp (GSWeaponShopMenu::ctor). Its MIT notice is retained in
// WCH-LICENSE.txt. Miami reaches the player, touch screen and HUD through
// their static instances and deactivates the HUD screen instead of touching
// the camera inputs.

class StateMachine;

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void pause();
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void hideTexts();
    void push(const char* name, bool keep);
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    void clear();
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void hide();
    void deactivateScreen();
};

class Player {
public:
    static Player* s_player;

    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void Stop();
};

class GSWeaponShopMenu {
public:
    virtual ~GSWeaponShopMenu();
    void ctor(const StateMachine* machine);
};

static const char menuName[] = "InGameWeaponShop";

void GSWeaponShopMenu::ctor(const StateMachine*)
{
    Player::s_player->Stop();
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager* hud = CHudManager::s_hudManager;
    hud->hide();
    MenuManager::getInstance()->hideTexts();
    MenuManager::getInstance()->push(menuName, false);
    hud->deactivateScreen();
}
