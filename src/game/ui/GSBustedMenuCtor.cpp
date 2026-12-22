// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSBustedMenu.cpp (GSBustedMenu::ctor). Its MIT notice is retained in
// WCH-LICENSE.txt. Miami reads the bribe cost from
// WeaponManager::s_weaponManager with the player's weapon inventory and uses
// message 0x3070.

class StateMachine;

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void pause();
};

class MenuState;

class MenuManager {
public:
    static MenuManager* getInstance();
    int getDepth() const;
    void hideTexts();
    MenuState* getState(const char* name) const;
    void push(const char* name, bool keep);
    int getRepairCost() const;
};

namespace Menus {
class Dialog {
public:
    void SetMessage(int id);
};

class ConfirmPayment : public Dialog {
public:
    void SetPrice(int price);
};
}

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    void clear();
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void hide();
};

struct WeaponInfos;

class WeaponManager {
public:
    static WeaponManager* s_weaponManager;
    int getKeepWeaponsWhenBustedCost(WeaponInfos& infos);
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
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void unknown14();
    virtual void unknown15();
    virtual void unknown16();
    virtual void unknown17();
    virtual void unknown18();
    virtual void unknown19();
    virtual void unknown20();
    virtual void unknown21();
    virtual void unknown22();
    virtual void unknown23();
    virtual void unknown24();
    virtual void unknown25();
    virtual void unknown26();
    virtual void unknown27();
    virtual void unknown28();
    virtual void unknown29();
    virtual void unknown30();
    virtual void unknown31();
    virtual void unknown32();
    virtual void unknown33();
    virtual void unknown34();
    virtual void unknown35();
    virtual WeaponInfos& getWeaponInfos();
};

class GSBustedMenu {
public:
    virtual ~GSBustedMenu();
    void ctor(const StateMachine* machine);

private:
    int bribeCost;
    int depth;
};

static const char copBribeMenuName[] = "CopBribe";

void GSBustedMenu::ctor(const StateMachine*)
{
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager::s_hudManager->hide();
    depth = MenuManager::getInstance()->getDepth();
    WeaponManager* weapons = WeaponManager::s_weaponManager;
    bribeCost = weapons->getKeepWeaponsWhenBustedCost(Player::s_player->getWeaponInfos());
    MenuManager::getInstance()->hideTexts();
    Menus::ConfirmPayment* dialog = reinterpret_cast<Menus::ConfirmPayment*>(MenuManager::getInstance()->getState(copBribeMenuName));
    dialog->SetMessage(0x3070);
    dialog->SetPrice(bribeCost);
    MenuManager::getInstance()->push(copBribeMenuName, false);
}
