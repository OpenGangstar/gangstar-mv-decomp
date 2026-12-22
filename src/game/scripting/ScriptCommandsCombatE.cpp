// Reconstructed from Miami retail assembly.
// Script commands: ObjectSetPath::setup, RaceWaitEnded::update,
// SystemWaitForStreaming::update and VehicleChasePlayer::setup.

class Path;
class Vehicle;

class LevelObject {
public:
    virtual void levelSlot0();
    virtual void levelSlot1();
    virtual void levelSlot2();
    virtual void levelSlot3();
    virtual void levelSlot4();
    virtual void levelSlot5();
    virtual void levelSlot6();
    virtual void setActive(bool active);                // +28
    virtual void levelSlot8();
    virtual void setTarget(LevelObject* target);        // +36
    virtual void levelSlot10();
    virtual void levelSlot11();
    virtual void levelSlot12();
    virtual void levelSlot13();
    virtual void setBehavior(int behavior, bool on);    // +56
    virtual void levelSlot15();
    virtual void levelSlot16();
    virtual void levelSlot17();
    virtual void levelSlot18();
    virtual void levelSlot19();
    virtual void levelSlot20();
    virtual void levelSlot21();
    virtual void levelSlot22();
    virtual void levelSlot23();
    virtual void levelSlot24();
    virtual void levelSlot25();
    virtual void levelSlot26();
    virtual void levelSlot27();
    virtual void levelSlot28();
    virtual void levelSlot29();
    virtual void levelSlot30();
    virtual void levelSlot31();
    virtual void levelSlot32();
    virtual void levelSlot33();
    virtual void levelSlot34();
    virtual void levelSlot35();
    virtual void levelSlot36();
    virtual void levelSlot37();
    virtual void levelSlot38();
    virtual void levelSlot39();
    virtual void levelSlot40();
    virtual void levelSlot41();
    virtual void respawn();                             // +168

    bool isEnabled() const;
};

class Character : public LevelObject {
public:
    void setFollowPath(const Path* path, bool loop, int start);
    void clearFollowPath();
    void setTaggedVehicle(Vehicle* vehicle);
    void initInVehicle(Vehicle* vehicle);
    void setDriveRecklessly(bool reckless);

    unsigned char unknown004[0x450 - 4];
    bool avoidTraffic;                      // +0x450
    bool chasing;                           // +0x451
    unsigned char unknown452[0x4f0 - 0x452];
    int chaseTimer;                         // +0x4f0
    unsigned char unknown4f4[0x64c - 0x4f4];
    Character* target;                      // +0x64c
};

class Vehicle : public LevelObject {
public:
    void setSpeed();

    unsigned char unknown004[0x280 - 4];
    Character* driver;                      // +0x280
};

class SavePositionInterface {
public:
    virtual void savePosition();
};

class Player : public SavePositionInterface, public Character {
public:
    static Player* s_player;
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    static bool isCharacter(const LevelObject* object);
    static bool isVehicle(const LevelObject* object);
    Character* spawnNPCInVehicle(Vehicle* vehicle, int seat);
};

class Race {
public:
    bool evaluate();
    bool isPlayerWinner() const;
    void reset();
};

class StoryManager {
public:
    static StoryManager* getInstance();
    static int s_raceTimer;
    void missionObjective(int text, bool show);
    void missionFail();

    void* unknown00;
    void* mission;                          // +4
    Race* race;                             // +8
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void unlock();
    void restoreWantedLevel();
};

class MenuManager {
public:
    enum eText {
        TextRaceTimer = 13,
        ET_FORCE_32BIT = 0x7fffffff
    };

    static MenuManager* getInstance();
    void setText(eText text, int value, int* arguments);
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool areBlockingCommandsSkipped() const;
    void showLoading();
    void hideLoading();
};

class GS3DStuff {
public:
    static bool IsAllStreamingDone();
};

namespace glf {
class Thread {
public:
    static void Sleep(unsigned int milliseconds);
};
}

extern bool g_forceStreamingSleep;
extern int g_collisionIterations;

class Script {
public:
    LevelObject* findObject(const char* name) const;
};

namespace ScriptCommands {

class Command {
protected:
    void* vtable;
    Script* script;                         // +4
    unsigned char unknown08[8];
};

class ObjectSetPath : public Command {
public:
    void setup();

private:
    bool loop;                              // +16
    unsigned char unknown11[7];
    const char* pathName;                   // +24
    unsigned char unknown1c[4];
    const char* objectName;                 // +32
    Character* character;                   // +36
};

void ObjectSetPath::setup()
{
    LevelObject* object = script->findObject(objectName);
    const Path* path = reinterpret_cast<const Path*>(script->findObject(pathName));
    character = 0;
    Character* driver;
    if (GameObjectManager::isCharacter(object)) {
        driver = static_cast<Character*>(object);
        character = driver;
    } else if (GameObjectManager::isVehicle(object)) {
        Vehicle* vehicle = static_cast<Vehicle*>(object);
        driver = vehicle->driver;
        if (!driver)
            driver = GameObjectManager::s_gom->spawnNPCInVehicle(vehicle, -1);
        vehicle->setSpeed();
        driver->setTaggedVehicle(vehicle);
    }
    if (path)
        driver->setFollowPath(path, loop, 0);
    else
        driver->clearFollowPath();
    driver->setActive(false);
}

class RaceWaitEnded : public Command {
public:
    bool update(int dt);
};

bool RaceWaitEnded::update(int dt)
{
    Race* race = StoryManager::getInstance()->race;
    ScriptManager* manager = ScriptManager::getInstance();
    if (race->evaluate() && !manager->areBlockingCommandsSkipped()) {
        if (StoryManager::s_raceTimer < 0)
            MenuManager::getInstance()->setText(MenuManager::TextRaceTimer, -1, 0);
        StoryManager::s_raceTimer -= dt;
        return false;
    }
    bool won = race->isPlayerWinner();
    MenuManager::getInstance()->setText(MenuManager::TextRaceTimer, -1, 0);
    race->reset();
    if (!won) {
        StoryManager::getInstance()->missionFail();
    } else {
        WantedLevelManager::getInstance()->unlock();
        WantedLevelManager::getInstance()->restoreWantedLevel();
    }
    StoryManager::getInstance()->missionObjective(-1, true);
    return won;
}

class SystemWaitForStreaming : public Command {
public:
    static int s_numCollIter;
    static int s_elapsed;

    bool update(int dt);

private:
    unsigned char unknown10;
    bool skipFrame;                         // +17
};

bool SystemWaitForStreaming::update(int dt)
{
    bool done;
    if (!skipFrame && GS3DStuff::IsAllStreamingDone()) {
        g_forceStreamingSleep = true;
        if (s_numCollIter) {
            g_collisionIterations = s_numCollIter;
            s_numCollIter = 0;
        }
        done = true;
        if (s_elapsed > 2999)
            ScriptManager::getInstance()->hideLoading();
    } else {
        g_forceStreamingSleep = false;
        if (!s_numCollIter) {
            s_numCollIter = g_collisionIterations;
            g_collisionIterations = 1500;
        }
        if (s_elapsed > 2999)
            ScriptManager::getInstance()->showLoading();
        else
            s_elapsed += dt;
        glf::Thread::Sleep(16);
        done = false;
    }
    skipFrame = false;
    return done;
}

class VehicleChasePlayer : public Command {
public:
    void setup();

private:
    unsigned char unknown10[4];
    const char* driverName;                 // +20
    unsigned char unknown18[4];
    const char* vehicleName;                // +28
};

void VehicleChasePlayer::setup()
{
    Character* driver = static_cast<Character*>(script->findObject(driverName));
    Vehicle* vehicle = static_cast<Vehicle*>(script->findObject(vehicleName));
    Player* player = Player::s_player;
    if (!driver->isEnabled()) {
        driver->respawn();
        driver->initInVehicle(vehicle);
    }
    driver->setActive(false);
    driver->avoidTraffic = false;
    driver->chasing = true;
    driver->setTarget(player);
    driver->target = player;
    driver->chaseTimer = 0;
    driver->setBehavior(118, true);
    driver->setBehavior(96, true);
    driver->setDriveRecklessly(true);
}

}
