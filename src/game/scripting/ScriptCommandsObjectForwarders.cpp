// Reconstructed from Miami retail assembly.
// Object and actor commands that resolve a named object in the owning script
// before calling into the character, spawn, story or HUD systems.

class Vehicle;

class LevelObject {
public:
    void showHighlight(int colour);

    void* vtable;
};

class Character : public LevelObject {
public:
    void setDriveRecklessly(bool enable);
    void setCanFight(bool enable);
    void setCanFightPlayer(bool enable);
    void resetCollisions();
    void removeCollisions();

    unsigned char unknown4[1512];
    int followPathIndex; // +1516
};

// Player's LevelObject base sits after a four-byte primary base.
struct PlayerPrimaryBase {
    void* vtable;
};

class Player : public PlayerPrimaryBase, public LevelObject {
public:
    static void switchPlayer(Player* player);
};

class GameObjectManager {
public:
    static bool isCharacter(const LevelObject* object);
};

class SpawnZone {
public:
    static void SetChasedVehicle(Vehicle* vehicle);
};

class StoryManager {
public:
    static StoryManager* getInstance();
    void addProtectTarget(LevelObject* object, int unknown);
    void removeProtectTarget(LevelObject* object);
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject* object, bool show, bool unknown);
};

class Script {
public:
    LevelObject* findObject(const char* name) const;
};

namespace ScriptCommands {

class Command {
protected:
    void* vtable;
    Script* script;          // +4
    unsigned char unknown8[8];
};

class ActorDriveRecklessly : public Command {
public:
    void setup();

private:
    bool enable;             // +16
    unsigned char unknown17[7];
    const char* actorName;   // +24
};

void ActorDriveRecklessly::setup()
{
    static_cast<Character*>(script->findObject(actorName))->setDriveRecklessly(enable);
}

class ActorCanFight : public Command {
public:
    void setup();

private:
    bool canFight;           // +16
    bool canFightPlayer;     // +17
    unsigned char unknown18[6];
    const char* actorName;   // +24
};

void ActorCanFight::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    actor->setCanFight(canFight);
    actor->setCanFightPlayer(canFightPlayer);
}

class ObjectToProtect : public Command {
public:
    void setup();
    void revert();

private:
    int unknown16;           // +16
    int unknown20;
    const char* objectName;  // +24
};

void ObjectToProtect::revert()
{
    LevelObject* object = script->findObject(objectName);
    StoryManager::getInstance()->removeProtectTarget(object);
}

void ObjectToProtect::setup()
{
    LevelObject* object = script->findObject(objectName);
    StoryManager::getInstance()->addProtectTarget(object, unknown16);
}

class ObjectEnableCollisions : public Command {
public:
    void setup();

private:
    int unknown16;
    const char* objectName;  // +20
};

void ObjectEnableCollisions::setup()
{
    LevelObject* object = script->findObject(objectName);
    if (GameObjectManager::isCharacter(object)) {
        static_cast<Character*>(object)->resetCollisions();
    }
}

class ObjectDisableCollisions : public Command {
public:
    void setup();

private:
    int unknown16;
    const char* objectName;  // +20
};

void ObjectDisableCollisions::setup()
{
    LevelObject* object = script->findObject(objectName);
    if (GameObjectManager::isCharacter(object)) {
        static_cast<Character*>(object)->removeCollisions();
    }
}

class SystemPreventSpawnInFrontOfVehicle : public Command {
public:
    void setup();

private:
    bool prevent;            // +16
    unsigned char unknown17[7];
    const char* vehicleName; // +24
};

void SystemPreventSpawnInFrontOfVehicle::setup()
{
    Vehicle* vehicle = reinterpret_cast<Vehicle*>(script->findObject(vehicleName));
    if (prevent) {
        SpawnZone::SetChasedVehicle(vehicle);
    } else {
        SpawnZone::SetChasedVehicle(0);
    }
}

class PlayerWaitForTargetInSniperSight : public Command {
public:
    void revert();

private:
    unsigned char unknown16[8];
    LevelObject* target;     // +24
};

void PlayerWaitForTargetInSniperSight::revert()
{
    target->showHighlight(-1);
    CHudManager::displayOnMinimap(target, false, true);
}

class ActorFollowPath : public Command {
public:
    void revert();

private:
    int unknown16;
    const char* actorName;   // +20
};

void ActorFollowPath::revert()
{
    static_cast<Character*>(script->findObject(actorName))->followPathIndex = -1;
}

class PlayerSwitch : public Command {
public:
    void setup();

private:
    int unknown16;
    const char* playerName;  // +20
};

void PlayerSwitch::setup()
{
    Player::switchPlayer(static_cast<Player*>(script->findObject(playerName)));
}

}
