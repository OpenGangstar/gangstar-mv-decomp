// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSSideMissionMenu.cpp (GSSideMissionMenu::ctor). Its MIT notice is retained in
// WCH-LICENSE.txt. Miami reaches the touch screen, HUD
// and player through their static instances.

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

class Vehicle {
public:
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
    virtual void unknown36();
    virtual void unknown37();
    virtual void unknown38();
    virtual void unknown39();
    virtual void unknown40();
    virtual void Stop();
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
    virtual Vehicle* getVehicle();
};

class SideMission {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual int getStartMessage();
};

class SideMissionManager {
public:
    static SideMission* s_currentMission;
};

class GSSideMissionMenu {
public:
    virtual ~GSSideMissionMenu();
    void ctor(const StateMachine* machine);

private:
    int state;
    int fadeDuration;
    int timer;
    int menuDepth;
    Vehicle* stoppedVehicle;
};

static const char sideMissionConfirmName[] = "Confirm";

void GSSideMissionMenu::ctor(const StateMachine*)
{
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager::s_hudManager->hide();
    menuDepth = MenuManager::getInstance()->getDepth();
    MenuManager::getInstance()->hideTexts();
    Menus::Dialog* confirm = reinterpret_cast<Menus::Dialog*>(MenuManager::getInstance()->getState(sideMissionConfirmName));
    confirm->SetMessage(SideMissionManager::s_currentMission->getStartMessage());
    MenuManager::getInstance()->push(sideMissionConfirmName, false);
    stoppedVehicle = Player::s_player->getVehicle();
    if (stoppedVehicle)
        stoppedVehicle->Stop();
}
