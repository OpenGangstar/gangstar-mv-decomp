// Menus::ServiceCarRental::Update. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuState.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami no longer searches the octree for a spawn point: the rented vehicle
// is enabled and parked at the player's position. A declined confirmation
// plays sound 93.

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

class PhysicAttributes {
public:
    void SetPhysicInfo(const PhysicAttributes& other, int flags, int mode);
};

class LevelObject {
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
    virtual void OnSpawn();  // 17
    virtual void unknown18();
    virtual void unknown19();
    virtual void unknown20();
    virtual void unknown21();
    virtual void unknown22();
    virtual glitch::core::vector3d<float> GetPosition() const;  // 23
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
    virtual void Stop();    // 41
    virtual void enable();  // 42

    void showHighlight(int mode);

protected:
    unsigned char fields4[20];

public:
    PhysicAttributes* physics;  // 24
};

class Vehicle : public LevelObject {
public:
    void rent(bool rented);
};

class Character : public LevelObject {
public:
    void parkVehicle(const glitch::core::vector3d<float>& position, bool immediate);
};

class PlayerBase {
public:
    virtual ~PlayerBase();
};

class Player : public PlayerBase, public Character {
public:
    bool isRichAsCroesus() const;
    void setLastUsedVehicle(Vehicle* vehicle);
    void subCash(int amount);

    static Player* s_player;

private:
    unsigned char unknown28[0x74c - 28 - sizeof(PhysicAttributes*)];

public:
    int cash;  // 0x74c
};

class GameObjectManager {
public:
    Vehicle* CreateGameObjectFromMetatype(int metatype);

    static GameObjectManager* s_gom;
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

struct CarRentalOffer {
    unsigned char unknown0[8];
    int price;     // 8
    int metatype;  // 12
};

class MenuManager {
public:
    static MenuManager* getInstance();
    MenuState* getState(const char* name) const;

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

    static CarRentalOffer** s_CarRentalData;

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

class ServiceCarRental : public Services {
public:
    virtual ~ServiceCarRental();
    virtual void Update(int elapsed);

private:
    float scale;          // 112
    int selectedVehicle;  // 116
};

void ServiceCarRental::Update(int elapsed)
{
    MenuState::Update(elapsed);
    if (selectedVehicle < 0)
        return;
    MenuManager* manager = MenuManager::getInstance();
    Confirm* confirmation = static_cast<Confirm*>(manager->getState("Confirm"));
    if (confirmation->Confirmed()) {
        Player* player = Player::s_player;
        const int price = static_cast<int>(MenuManager::s_CarRentalData[selectedVehicle]->price * scale);
        if (player->isRichAsCroesus() || price <= player->cash) {
            Vehicle* vehicle = GameObjectManager::s_gom->CreateGameObjectFromMetatype(
                MenuManager::s_CarRentalData[selectedVehicle]->metatype);
            player->setLastUsedVehicle(vehicle);
            vehicle->showHighlight(1);
            vehicle->enable();
            vehicle->physics->SetPhysicInfo(*player->physics, 0, 0);
            vehicle->rent(true);
            vehicle->OnSpawn();
            vehicle->Stop();
            Player::s_player->parkVehicle(Player::s_player->GetPosition(), true);
            player->subCash(price);
            CHudManager::s_hudManager->cash->refresh();
            manager->getWidgetByIndex(16)->UpdateLocalization();
            SoundManager::getInstance()->fireAndForget(0x105, 0, false, 0);
        }
    } else {
        SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
    }
    selectedVehicle = -1;
}

}  // namespace Menus
