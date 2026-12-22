// Menus::ServiceWeaponShop::Update. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuState.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami items: type 133 is armour (1) or health (2); type 251 unlocks a
// weapon and switches to it, falling back to the previous weapon when the
// new one cannot be used from the current vehicle.

namespace glitch {
namespace core {
template <typename T>
class vector3d {
public:
    T X;
    T Y;
    T Z;
};
}  // namespace core
}  // namespace glitch

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int channel);
};

class Weapon {
public:
    int getWeaponType() const;
};

class WeaponInfos;

class Character {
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
    virtual int getMaxHealth() const;  // 32

    bool isInAVehicle() const;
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
    virtual Weapon* getCurrentWeapon();  // 18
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
    virtual void switchWeapon(int type);  // 29
    virtual void unknown30();
    virtual void unknown31();
    virtual void unknown32();
    virtual void unknown33();
    virtual void unknown34();
    virtual void unknown35();
    virtual WeaponInfos& getWeaponInfos();  // 36
};

class Player : public PlayerBase, public Character {
public:
    bool isRichAsCroesus() const;
    void subCash(int amount);
    void addArmor(int amount);

    static Player* s_player;

private:
    unsigned char unknown8[0x57c - 8];

public:
    int health;        // 0x57c
    int armorContext;  // 0x580

private:
    unsigned char unknown584[0x74c - 0x584];

public:
    int cash;  // 0x74c
};

class WeaponManager {
public:
    int unlockWeapon(int type, WeaponInfos& infos, bool notify);
    bool isWeaponUsableFromVehicle(Character& character, Weapon* weapon);

    static WeaponManager* s_weaponManager;
};

class Application {
public:
    static Application* GetInstance();
    WeaponManager* GetWeaponManager() const { return WeaponManager::s_weaponManager; }
};

class HudCashCounter {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void refresh();  // 3
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

private:
    unsigned char unknown0[184];

public:
    HudCashCounter* cash;  // 184
};

class MenuWidget {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void UpdateLocalization();  // 6
};

class MenuState {
public:
    virtual ~MenuState();
    virtual void Update(int elapsed);
};

struct WeaponShopEntry {
    int price;  // 0
    int code;   // 4: type in the low half, value in the high half
    unsigned char unknown8[12];
};

class MenuManager {
public:
    static MenuManager* getInstance();
    MenuState* getState(const char* name) const;

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

    static WeaponShopEntry s_WeaponShopData[];

private:
    unsigned char unknown0[488];
    MenuWidget** widgets;  // 488
    int widgetCount;       // 492
};

namespace Menus {

class Confirm : public MenuState {
public:
    bool Confirmed() const;
};

class Services : public MenuState {
public:
    virtual ~Services();

private:
    unsigned char unknown4[108];
};

class ServiceWeaponShop : public Services {
public:
    virtual ~ServiceWeaponShop();
    virtual void Update(int elapsed);
    void Refresh();

private:
    float scale;         // 112
    bool inGame;         // 116
    int selectedWeapon;  // 120
};

void ServiceWeaponShop::Update(int elapsed)
{
    MenuState::Update(elapsed);
    if (selectedWeapon < 0)
        return;
    MenuManager* manager = MenuManager::getInstance();
    Confirm* confirmation = static_cast<Confirm*>(manager->getState("Confirm"));
    if (confirmation->Confirmed()) {
        Player* player = Player::s_player;
        const int price = static_cast<int>(MenuManager::s_WeaponShopData[selectedWeapon].price * scale);
        if (player->isRichAsCroesus() || price <= player->cash) {
            const int code = MenuManager::s_WeaponShopData[selectedWeapon].code;
            const int value = code >> 16;
            switch (code & 0xffff) {
            case 133:
                switch (value) {
                case 1:
                    player->armorContext = 0;
                    player->addArmor(200);
                    break;
                case 2:
                    player->health = player->getMaxHealth();
                    break;
                }
                break;
            case 251: {
                WeaponManager* weapons = Application::GetInstance()->GetWeaponManager();
                const int type = weapons->unlockWeapon(value, Player::s_player->getWeaponInfos(), true);
                Weapon* previous = Player::s_player->getCurrentWeapon();
                Player::s_player->switchWeapon(type);
                if (Player::s_player->isInAVehicle()
                    && !weapons->isWeaponUsableFromVehicle(*Player::s_player, Player::s_player->getCurrentWeapon())) {
                    if (previous)
                        Player::s_player->switchWeapon(previous->getWeaponType());
                    else
                        Player::s_player->switchWeapon(1);
                }
                break;
            }
            }
            player->subCash(price);
            CHudManager::s_hudManager->cash->refresh();
            manager->getWidgetByIndex(16)->UpdateLocalization();
            SoundManager::getInstance()->fireAndForget(0x109, 0, false, 0);
            Refresh();
        }
    } else {
        SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
    }
    selectedWeapon = -1;
}

}  // namespace Menus
