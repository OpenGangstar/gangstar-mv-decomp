// GSBustedMenu.cpp: one source for the retail translation unit GSBustedMenu.cpp
// (STT_FILE #1544), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the
// former GSBustedMenuCtor.cpp and GSBustedMenuUpdate.cpp units and the GSBustedMenu functions
// of GameMenuStateStructors.cpp and GSMenuStubs.cpp. Functions appear in retail address
// order. GSBustedMenu::dtor is folded in from the legacy-b pool worker (GSMenuStateDtors.cpp).
//
// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSBustedMenu.cpp and src/game/core/StateBase.h. Its MIT notice is retained in
// WCH-LICENSE.txt. Miami reads the bribe cost from WeaponManager::s_weaponManager with the
// player's weapon inventory, uses message 0x3070, plays sounds 96/93 through
// SoundManager::fireAndForget, keeps weapon 1 after locking the inventory and refreshes the
// player through Player virtuals before popping the state. The menu name is a plain string
// literal (as in WCH), so it lands in the pooled .rodata.str1.4.
//
// GSBustedMenu::ctor is the class's key function, so this TU emits the GSBustedMenu vtable.
// StateBase's virtuals are inline (retail WEAK) except as noted: its out-of-line declarations
// here keep the StateBase vtable and members external; only the inline StateBase destructor's
// vtable store survives in GSBustedMenu's destructors.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

namespace glitch {
namespace core {
template<class T> class vector3d;
}
}

class StateMachine {
public:
    static StateMachine* getInstance();
    void popState();
};

class StateBase {
public:
    virtual ~StateBase() {}
    virtual void ctor(const StateMachine*);
    virtual void dtor(const StateMachine*);
    virtual void pause(const StateMachine*);
    virtual void resume(const StateMachine*);
    virtual void update(StateMachine*);
    virtual void draw(const StateMachine*);
    virtual void draw2d(const StateMachine*);
    virtual void sleep(const StateMachine*);
    virtual void wakeup(const StateMachine*);
    virtual bool IsKindOf(int);
    virtual bool isDrawable();
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void pause();
    void resume();
};

class MenuState;

class MenuManager {
public:
    static MenuManager* getInstance();
    int getDepth() const;
    void hideTexts();
    void showTexts();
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

class Confirm {
public:
    bool Confirmed() const;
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
    void show();
};

struct WeaponInfos;

class WeaponManager {
public:
    static WeaponManager* s_weaponManager;
    int getKeepWeaponsWhenBustedCost(WeaponInfos& infos);
    void lockAllWeapons(WeaponInfos& infos);
    int unlockWeapon(int index, WeaponInfos& infos, bool giveAmmo);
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
    virtual void refresh();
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
    virtual void updateWeaponHud(bool force);
    virtual void unknown30();
    virtual void unknown31();
    virtual void unknown32();
    virtual void unknown33();
    virtual void unknown34();
    virtual void unknown35();
    virtual WeaponInfos& getWeaponInfos();

    void subCash(int amount);
    void addArmor(int amount);

    void setContextArmor(int armor)
    {
        contextArmor = armor;
        addArmor(0);
    }

private:
    unsigned char unknownFields[0x580 - 4];
    int contextArmor;
};

class GSBustedMenu : public StateBase {
public:
    GSBustedMenu();
    virtual void ctor(const StateMachine* machine);
    virtual ~GSBustedMenu();
    virtual void dtor(const StateMachine* machine);
    virtual void update(StateMachine* machine);
    virtual void draw(const StateMachine* machine);
    virtual void draw2d(const StateMachine* machine);

private:
    int bribeCost; // +4
    int depth;     // +8
};

GSBustedMenu::GSBustedMenu() : depth(0) {}

GSBustedMenu::~GSBustedMenu() {}

void GSBustedMenu::draw(const StateMachine*) {}

void GSBustedMenu::draw2d(const StateMachine*) {}

void GSBustedMenu::update(StateMachine*)
{
    if (depth < MenuManager::getInstance()->getDepth())
        return;
    bool confirmed = reinterpret_cast<Menus::Confirm*>(MenuManager::getInstance()->getState("CopBribe"))->Confirmed();
    if (confirmed) {
        SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
        Player::s_player->subCash(bribeCost);
        Player::s_player->updateWeaponHud(true);
    } else {
        SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
        WeaponManager* weapons = WeaponManager::s_weaponManager;
        weapons->lockAllWeapons(Player::s_player->getWeaponInfos());
        weapons->unlockWeapon(1, Player::s_player->getWeaponInfos(), true);
        Player::s_player->updateWeaponHud(true);
        Player::s_player->setContextArmor(0);
    }
    Player::s_player->refresh();
    StateMachine::getInstance()->popState();
}

void GSBustedMenu::dtor(const StateMachine*)
{
    MenuManager::getInstance()->showTexts();
    CHudManager::s_hudManager->show();
    ScriptManager::getInstance()->resume();
}

void GSBustedMenu::ctor(const StateMachine*)
{
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager::s_hudManager->hide();
    depth = MenuManager::getInstance()->getDepth();
    WeaponManager* weapons = WeaponManager::s_weaponManager;
    bribeCost = weapons->getKeepWeaponsWhenBustedCost(Player::s_player->getWeaponInfos());
    MenuManager::getInstance()->hideTexts();
    Menus::ConfirmPayment* dialog = reinterpret_cast<Menus::ConfirmPayment*>(MenuManager::getInstance()->getState("CopBribe"));
    dialog->SetMessage(0x3070);
    dialog->SetPrice(bribeCost);
    MenuManager::getInstance()->push("CopBribe", false);
}
