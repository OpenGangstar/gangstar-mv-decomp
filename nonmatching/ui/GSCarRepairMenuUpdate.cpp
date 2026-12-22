// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSCarRepairMenu.cpp (GSCarRepairMenu::update). Its MIT notice
// is retained in WCH-LICENSE.txt. Miami pokes the vehicle through virtual
// slot 52 every frame, plays sounds 96/93/98 through fireAndForget, uses
// 500/2000 ms phases and detaches the driver while the vehicle is repaired.

namespace glitch {
namespace core {
template<class T> class vector3d;
}
namespace scene {
class ISceneNode;
}
}

class StateMachine {
public:
    static StateMachine* getInstance();
    double getTimeStamp() const;
    void popState();
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);
};

class MenuState;

class MenuManager {
public:
    static MenuManager* getInstance();
    int getDepth() const;
    MenuState* getState(const char* name) const;
    int getRepairCost() const;
};

namespace Menus {
class Confirm {
public:
    bool Confirmed() const;
};
}

class Player {
public:
    static Player* s_player;
    void subCash(int amount);
};

class AchievementManager {
public:
    static AchievementManager* s_achievementManager;
    void recordRepair(int cost);
};

class Character {
public:
    void reparentNodeAndInheritOrientation(glitch::scene::ISceneNode* parent, glitch::scene::ISceneNode* node);
    void reparentToWorld();

    unsigned char unknown0[16];
    glitch::scene::ISceneNode* node;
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
    virtual void unknown41();
    virtual void unknown42();
    virtual void unknown43();
    virtual void unknown44();
    virtual void unknown45();
    virtual void unknown46();
    virtual void unknown47();
    virtual void unknown48();
    virtual void unknown49();
    virtual void unknown50();
    virtual void unknown51();
    virtual void refreshDamage();

    void repair(bool full);

    unsigned char unknownFields[336 - 4];
    glitch::scene::ISceneNode* seatNode;
    unsigned char unknown154[344 - 340];
    glitch::scene::ISceneNode* driverNode;
    unsigned char unknown15c[640 - 348];
    Character* driver;
};

class GSCarRepairMenu {
public:
    virtual ~GSCarRepairMenu();
    void update(StateMachine* machine);

private:
    int state;
    int fadeDuration;
    int timer;
    int menuDepth;
    Vehicle* vehicle;
};

static const char carRepairMenuName[] = "CarRepair";

void GSCarRepairMenu::update(StateMachine* machine)
{
    vehicle->refreshDamage();
    if (menuDepth < MenuManager::getInstance()->getDepth())
        return;
    timer = static_cast<int>(timer - machine->getTimeStamp());
    switch (state) {
    default: {
        bool confirmed = reinterpret_cast<Menus::Confirm*>(MenuManager::getInstance()->getState(carRepairMenuName))->Confirmed();
        if (!confirmed || !vehicle) {
            SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
            StateMachine::getInstance()->popState();
            break;
        }
        SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
        Player* player = Player::s_player;
        player->subCash(MenuManager::getInstance()->getRepairCost());
        AchievementManager* achievements = AchievementManager::s_achievementManager;
        achievements->recordRepair(MenuManager::getInstance()->getRepairCost());
        state = 1;
        timer = 500;
        fadeDuration = 500;
        break;
    }
    case 1:
        if (timer < 0) {
            state = 2;
            timer = 2000;
        fadeDuration = 2000;
            SoundManager::getInstance()->fireAndForget(98, 0, false, 0);
            Character* driver = vehicle->driver;
            if (driver) {
                driver->reparentNodeAndInheritOrientation(vehicle->seatNode, driver->node);
                driver->reparentToWorld();
                vehicle->repair(false);
                driver->reparentNodeAndInheritOrientation(vehicle->driverNode, driver->node);
            } else {
                vehicle->repair(false);
            }
        }
        break;
    case 2:
        if (timer < 0) {
            state = 3;
            timer = 500;
            fadeDuration = 500;
        }
        break;
    case 3:
        if (timer < 0)
            StateMachine::getInstance()->popState();
        break;
    }
}
