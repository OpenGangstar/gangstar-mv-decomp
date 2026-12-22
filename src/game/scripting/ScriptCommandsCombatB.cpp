// Reconstructed from Miami retail assembly.
// Script commands: ActorSetWeapon::removeWeapon, RaceStart::setup,
// ActorGetIn::skip and ActorGetOut::setup.

class Vehicle;
class Path;
struct WeaponInfos;

class LevelObject {
public:
    static unsigned char s_type[];

    enum Type {
        TypeCharacter = 8,
        TypePlayer = 11
    };
};

class Character : public LevelObject {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void unknownSlot15();
    virtual void unknownSlot16();
    virtual void unknownSlot17();
    virtual void unknownSlot18();
    virtual void unknownSlot19();
    virtual void unknownSlot20();
    virtual void unknownSlot21();
    virtual void unknownSlot22();
    virtual void unknownSlot23();
    virtual void unknownSlot24();
    virtual void unknownSlot25();
    virtual void unknownSlot26();
    virtual void unknownSlot27();
    virtual void unknownSlot28();
    virtual void unknownSlot29();
    virtual void unknownSlot30();
    virtual void unknownSlot31();
    virtual void unknownSlot32();
    virtual void unknownSlot33();
    virtual void unknownSlot34();
    virtual void unknownSlot35();
    virtual void unknownSlot36();
    virtual void unknownSlot37();
    virtual void unknownSlot38();
    virtual void unknownSlot39();
    virtual void unknownSlot40();
    virtual void unknownSlot41();
    virtual void unknownSlot42();
    virtual void unknownSlot43();
    virtual void unknownSlot44();
    virtual void unknownSlot45();
    virtual void unknownSlot46();
    virtual void unknownSlot47();
    virtual void unknownSlot48();
    virtual void unknownSlot49();
    virtual void unknownSlot50();
    virtual void unknownSlot51();
    virtual void unknownSlot52();
    virtual void unknownSlot53();
    virtual void unknownSlot54();
    virtual void unknownSlot55();
    virtual void unknownSlot56();
    virtual void unknownSlot57();
    virtual void unknownSlot58();
    virtual void unknownSlot59();
    virtual void unknownSlot60();
    virtual void unknownSlot61();
    virtual void unknownSlot62();
    virtual void unknownSlot63();
    virtual void unknownSlot64();
    virtual void unknownSlot65();
    virtual void unknownSlot66();
    virtual Vehicle* getVehicle();          // +268

    bool isPlayer() const;
    bool isCurrentPlayer() const;
    void moveToVehicle(Vehicle* vehicle);
    void stopDriving();
    void setTaggedVehicle(Vehicle* vehicle);
    void lowerWeapon(bool instant);

    unsigned char unknown004[36 - 4];
    unsigned char typeIndex;                // +36
    unsigned char unknown025[0x454 - 37];
    bool scripted;                          // +0x454
    unsigned char unknown455[0x670 - 0x455];
    int vehicleExitMode;                    // +0x670
};

class SavePositionInterface {
public:
    virtual void playerSlot0();
    virtual void playerSlot1();
    virtual void playerSlot2();
    virtual void playerSlot3();
    virtual void playerSlot4();
    virtual void playerSlot5();
    virtual void playerSlot6();
    virtual void playerSlot7();
    virtual void playerSlot8();
    virtual void playerSlot9();
    virtual void playerSlot10();
    virtual void playerSlot11();
    virtual void playerSlot12();
    virtual void playerSlot13();
    virtual void playerSlot14();
    virtual void playerSlot15();
    virtual void playerSlot16();
    virtual void playerSlot17();
    virtual void playerSlot18();
    virtual void playerSlot19();
    virtual void playerSlot20();
    virtual void playerSlot21();
    virtual void playerSlot22();
    virtual void playerSlot23();
    virtual void playerSlot24();
    virtual void enterVehicle(Vehicle* vehicle);        // +100
    virtual void playerSlot26();
    virtual void playerSlot27();
    virtual void playerSlot28();
    virtual void playerSlot29();
    virtual void playerSlot30();
    virtual void playerSlot31();
    virtual void playerSlot32();
    virtual void playerSlot33();
    virtual void playerSlot34();
    virtual void playerSlot35();
    virtual WeaponInfos& getWeaponInfos();              // +144
};

class Player : public SavePositionInterface, public Character {
public:
    static Player* s_player;
    void delockTarget();
    void stopDriving(bool instant);
};

class WeaponManager {
public:
    static WeaponManager* s_weaponManager;
    void lockWeapon(int slot, WeaponInfos& infos);
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void storeWantedLevel();
    void resetWantedLevel();
    void lock(int level);
};

class Race {
public:
    void setPlayerPath(const Path* path);
    void ready();
};

class StoryManager {
public:
    static StoryManager* getInstance();
    static int s_raceTimer;
    void missionObjective(int text, bool show);

    void* unknown00;
    void* mission;                          // +4
    Race* race;                             // +8
};

class Script {
public:
    LevelObject* findObject(const char* name) const;

    unsigned char unknown00[20];
    LevelObject* target;                    // +20
};

namespace ScriptCommands {

class Command {
protected:
    void* vtable;
    Script* script;                         // +4
    unsigned char unknown08[8];
};

class ActorSetWeapon : public Command {
public:
    void removeWeapon(Character* character, int slot);
    void restorePreviousWeapon(Character* character, int slot);
};

void ActorSetWeapon::removeWeapon(Character* character, int slot)
{
    if (character->isPlayer() && slot != 1) {
        Player* player = static_cast<Player*>(character);
        WeaponManager::s_weaponManager->lockWeapon(slot, player->getWeaponInfos());
        player->delockTarget();
    }
    restorePreviousWeapon(character, slot);
    character->lowerWeapon(true);
}

class RaceStart : public Command {
public:
    void setup();

private:
    unsigned char unknown10[4];
    const char* objectName;                 // +20
};

void RaceStart::setup()
{
    script->target = script->findObject(objectName);
    StoryManager::s_raceTimer = 3000;
    StoryManager::getInstance()->race->setPlayerPath(reinterpret_cast<const Path*>(script->target));
    StoryManager::getInstance()->race->ready();
    WantedLevelManager* wanted = WantedLevelManager::getInstance();
    wanted->storeWantedLevel();
    wanted->resetWantedLevel();
    wanted->lock(0);
    StoryManager::getInstance()->missionObjective(12604, true);
}

class ActorGetIn : public Command {
public:
    void skip();

private:
    bool scripted;                          // +16
    bool instant;                           // +17
    unsigned char unknown12[6];
    const char* actorName;                  // +24
    unsigned char unknown1c[4];
    const char* vehicleName;                // +32
};

void ActorGetIn::skip()
{
    Character* character = static_cast<Character*>(script->findObject(actorName));
    Vehicle* vehicle = reinterpret_cast<Vehicle*>(script->findObject(vehicleName));
    if (instant)
        character->vehicleExitMode = 1;
    else
        character->vehicleExitMode = 2;
    signed char type = (signed char)LevelObject::s_type[character->typeIndex];
    if (type == LevelObject::TypeCharacter)
        character->moveToVehicle(vehicle);
    else if (type == LevelObject::TypePlayer)
        static_cast<Player*>(character)->enterVehicle(vehicle);
    character->scripted = scripted;
}

class ActorGetOut : public Command {
public:
    void setup();

private:
    bool instant;                           // +16
    unsigned char unknown11[7];
    const char* actorName;                  // +24
};

void ActorGetOut::setup()
{
    Character* character = static_cast<Character*>(script->findObject(actorName));
    if (character->getVehicle()) {
        if (instant)
            character->vehicleExitMode = 1;
        else
            character->vehicleExitMode = 2;
        if (character->isCurrentPlayer()) {
            Player::s_player->stopDriving(instant);
        } else {
            character->stopDriving();
            character->setTaggedVehicle(0);
        }
    }
}

}
