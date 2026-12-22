// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSBustedMenu.cpp (GSBustedMenu::update). Its MIT notice is
// retained in WCH-LICENSE.txt. Miami plays sounds 96/93 through
// SoundManager::fireAndForget, keeps weapon 1 after locking the inventory and
// refreshes the player through Player virtuals before popping the state.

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

class StateMachine {
public:
    static StateMachine* getInstance();
    void popState();
};

class MenuState;

class MenuManager {
public:
    static MenuManager* getInstance();
    int getDepth() const;
    MenuState* getState(const char* name) const;
};

namespace Menus {
class Confirm {
public:
    bool Confirmed() const;
};
}

struct WeaponInfos;

class WeaponManager {
public:
    static WeaponManager* s_weaponManager;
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

class GSBustedMenu {
public:
    virtual ~GSBustedMenu();
    void update(StateMachine* machine);

private:
    int bribeCost;
    int depth;
};

static const char copBribeMenuName[] = "CopBribe";

void GSBustedMenu::update(StateMachine*)
{
    if (depth < MenuManager::getInstance()->getDepth())
        return;
    bool confirmed = reinterpret_cast<Menus::Confirm*>(MenuManager::getInstance()->getState(copBribeMenuName))->Confirmed();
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
