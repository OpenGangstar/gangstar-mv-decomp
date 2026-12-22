// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/input/CDrivingControlHandler.cpp:552. See src/game/world/WCH-LICENSE.txt.
// Miami splits the radio and attack buttons into per-handler methods and
// keeps the radio state in Vehicle::s_radioOn (reached through the
// player's vehicle). Player has its Character base at +4.

struct EvVirtualButton {
    unsigned char unobserved0[8];
    int state;  // +8
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void stopRadio();
    void playRadio(int station);
};

struct WeaponInfos;

class Weapon {
public:
    bool isMelee() const;
    int getClip() const;
    bool hasAmmo(WeaponInfos* infos) const;
    void playDrySound(class Character* owner);

    unsigned char unobserved0[163];
    bool triggerHeld;  // +163
};

class Vehicle {
public:
    static bool s_radioOn;
};

class Character {
public:
    virtual void unknownCharacterSlot0();
    void useWeapon(bool secondary);
};

class PlayerPrimary {
public:
    virtual void unknownPlayerSlot0();
    virtual void unknownPlayerSlot1();
    virtual void unknownPlayerSlot2();
    virtual void unknownPlayerSlot3();
    virtual void unknownPlayerSlot4();
    virtual void unknownPlayerSlot5();
    virtual void unknownPlayerSlot6();
    virtual void unknownPlayerSlot7();
    virtual void unknownPlayerSlot8();
    virtual void unknownPlayerSlot9();
    virtual void unknownPlayerSlot10();
    virtual void unknownPlayerSlot11();
    virtual void unknownPlayerSlot12();
    virtual void unknownPlayerSlot13();
    virtual void unknownPlayerSlot14();
    virtual void unknownPlayerSlot15();
    virtual void unknownPlayerSlot16();
    virtual Vehicle* getVehicle();         // slot 17 (+68)
    virtual Weapon* getCurrentWeapon();    // slot 18 (+72)
    virtual void unknownPlayerSlot19();
    virtual void unknownPlayerSlot20();
    virtual void unknownPlayerSlot21();
    virtual void unknownPlayerSlot22();
    virtual void unknownPlayerSlot23();
    virtual void unknownPlayerSlot24();
    virtual void unknownPlayerSlot25();
    virtual void unknownPlayerSlot26();
    virtual void unknownPlayerSlot27();
    virtual void unknownPlayerSlot28();
    virtual void unknownPlayerSlot29();
    virtual void unknownPlayerSlot30();
    virtual void unknownPlayerSlot31();
    virtual void unknownPlayerSlot32();
    virtual void unknownPlayerSlot33();
    virtual void unknownPlayerSlot34();
    virtual void unknownPlayerSlot35();
    virtual WeaponInfos* getWeaponInfos(); // slot 36 (+144)
};

class Player : public PlayerPrimary, public Character {
public:
    static Player* s_player;
};

class RadioToggle {
public:
    unsigned char unobserved0[96];
    bool toggled;  // +96
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    unsigned char unobserved0[116];
    RadioToggle* radioToggle;  // +116
};

class DrivingControlHandler {
public:
    void handleRadioToggleButton(const EvVirtualButton* button);
    void handleAttackButton(const EvVirtualButton* button);
};

class FlyingControlHandler {
public:
    void handleRadioToggleButton(const EvVirtualButton* button);
    void handleAttackButton(const EvVirtualButton* button);
};

void DrivingControlHandler::handleRadioToggleButton(const EvVirtualButton* button)
{
    switch (button->state) {
    case 1:
    case 2:
    case 3:
        break;
    default:
        if (CHudManager::s_hudManager->radioToggle->toggled) {
            SoundManager::getInstance()->stopRadio();
            Player::s_player->getVehicle()->s_radioOn = false;
        } else {
            SoundManager::getInstance()->playRadio(-1);
            Player::s_player->getVehicle()->s_radioOn = true;
        }
        break;
    }
}

void FlyingControlHandler::handleRadioToggleButton(const EvVirtualButton* button)
{
    if (button->state == 2) {
        bool toggled = CHudManager::s_hudManager->radioToggle->toggled;
        if (toggled) {
            SoundManager::getInstance()->playRadio(-1);
            Player::s_player->getVehicle()->s_radioOn = true;
        } else {
            SoundManager::getInstance()->stopRadio();
            Player::s_player->getVehicle()->s_radioOn = toggled;
        }
    }
}

void DrivingControlHandler::handleAttackButton(const EvVirtualButton* button)
{
    switch (button->state) {
    case 1:
        break;
    case 2:
    case 3:
        return;
    default:
        if (!Player::s_player->getCurrentWeapon()->isMelee()
            && Player::s_player->getCurrentWeapon()->getClip() <= 0
            && !Player::s_player->getCurrentWeapon()->hasAmmo(Player::s_player->getWeaponInfos()))
            Player::s_player->getCurrentWeapon()->playDrySound(Player::s_player);
        else
            Player::s_player->getCurrentWeapon()->triggerHeld = true;
        break;
    }
    Player::s_player->useWeapon(false);
}

void FlyingControlHandler::handleAttackButton(const EvVirtualButton* button)
{
    switch (button->state) {
    case 1:
        break;
    case 2:
    case 3:
        return;
    default:
        if (!Player::s_player->getCurrentWeapon()->isMelee()
            && Player::s_player->getCurrentWeapon()->getClip() <= 0
            && !Player::s_player->getCurrentWeapon()->hasAmmo(Player::s_player->getWeaponInfos()))
            Player::s_player->getCurrentWeapon()->playDrySound(Player::s_player);
        else
            Player::s_player->getCurrentWeapon()->triggerHeld = true;
        break;
    }
    Player::s_player->useWeapon(false);
}
