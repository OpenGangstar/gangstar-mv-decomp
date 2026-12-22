// Reconstructed from Miami retail assembly.
// Script commands: CineFadeOut::init, TutorialShow::setup,
// ActorDriveBad::setup, ActorDriveWell::setup, RaceAddRival::setup and
// VarWait::setup.

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

inline void* operator new(unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

static const char scriptCommandsFile[] =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\Scripts\\ScriptCommands.cpp";

class IntVector {
public:
    unsigned int size() const { return finish - start; }
    int& operator[](unsigned int index) { return start[index]; }

    int* start;
    int* finish;
    int* endOfStorage;
};

class LevelObject {
public:
    virtual void levelSlot0();
};

class Character : public LevelObject {
};

class Path;

class Vehicle : public LevelObject {
public:
    unsigned char unknown004[640 - 4];
    Character* driver;                      // +640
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
    virtual Vehicle* getVehicle();          // +68
};

class Player : public SavePositionInterface, public Character {
public:
    static Player* s_player;
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    Character* spawnNPCInVehicle(Vehicle* vehicle, int type);
};

class CControlManager {
public:
    void unlock();
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown00000[0x179e4];
    CControlManager* controlManager;        // +0x179e4
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void useDriveBadBGInSpyGauge();
    void showSpyGauge(bool show);
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();

    void* unknown00;
    int level;                              // +4
};

class MenuState {
public:
    int GetDepth() const;
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void setTutorialIds(int first, int second);
    MenuState* getState(const char* name) const;
    void showTutorial();
    void popAll(bool instant);
};

class IMissionCondition {
};

class MissionConditionDriveWell : public IMissionCondition {
public:
    MissionConditionDriveWell(Vehicle* vehicle);

    unsigned char unknown00[36];
};

class Mission {
public:
    void registerCondition(IMissionCondition* condition);
    int getLastObjectiveText() const;
};

class Race {
public:
    void addOpponent(Character* character, const Path* path, float speed);
};

class StoryManager {
public:
    static StoryManager* getInstance();
    void missionSkipFadeOut();

    unsigned int flags;                     // +0
    Mission* mission;                       // +4
    Race* race;                             // +8
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    static int s_fadeTime;
    static int s_fadeIntensity;
    bool isInCinematic() const;
    void setVar(int index, int value) { vars[index] = value; }

    void* unknown000;
    int objectiveText;                      // +4
    unsigned char unknown008[956 - 8];
    int vars[1];                            // +956
};

class SaveGame {
public:
    static IntVector s_missionInterLockID;
    static IntVector s_missionInterLockValue;
};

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

class CineFadeOut : public Command {
public:
    void init();
};

void CineFadeOut::init()
{
    if (!ScriptManager::getInstance()->isInCinematic())
        Application::GetInstance()->controlManager->unlock();
    ScriptManager::s_fadeIntensity = 255;
    ScriptManager::s_fadeTime = -999;
    StoryManager::getInstance()->missionSkipFadeOut();
}

class TutorialShow : public Command {
public:
    void setup();

private:
    int second;                             // +16
    int first;                              // +20
};

void TutorialShow::setup()
{
    if (!(StoryManager::getInstance()->flags & 1))
        return;
    MenuManager* menu = MenuManager::getInstance();
    menu->setTutorialIds(first, second);
    if (menu->getState("Tutorial")->GetDepth() != 0)
        menu->popAll(true);
    MenuManager::getInstance()->showTutorial();
}

class ActorDriveBad : public Command {
public:
    void setup();

private:
    int timer;                              // +16
    float distance;                         // +20
    int count;                              // +24
    float accumulated;                      // +28
    float previous;                         // +32
    unsigned char unknown24[44 - 36];
    int wantedLevel;                        // +44
};

void ActorDriveBad::setup()
{
    timer = 0;
    distance = 1000.0f;
    count = 0;
    accumulated = 0.0f;
    previous = 0.0f;
    wantedLevel = WantedLevelManager::getInstance()->level;
    CHudManager* hud = CHudManager::s_hudManager;
    hud->useDriveBadBGInSpyGauge();
    hud->showSpyGauge(true);
    ScriptManager::getInstance()->objectiveText =
        StoryManager::getInstance()->mission->getLastObjectiveText();
}

class ActorDriveWell : public Command {
public:
    void setup();
};

void ActorDriveWell::setup()
{
    if (Player::s_player->getVehicle()) {
        Mission* mission = StoryManager::getInstance()->mission;
        mission->registerCondition(new (scriptCommandsFile, 971, 1)
            MissionConditionDriveWell(Player::s_player->getVehicle()));
    }
}

class RaceAddRival : public Command {
public:
    void setup();

private:
    unsigned char unknown10[4];
    const char* vehicleName;                // +20
    unsigned char unknown18[4];
    const char* pathName;                   // +28
    int speed;                              // +32
};

void RaceAddRival::setup()
{
    const Path* path = reinterpret_cast<const Path*>(script->findObject(pathName));
    Vehicle* vehicle = static_cast<Vehicle*>(script->findObject(vehicleName));
    Character* driver = vehicle->driver;
    if (!driver)
        driver = GameObjectManager::s_gom->spawnNPCInVehicle(vehicle, -1);
    StoryManager::getInstance()->race->addOpponent(driver, path, speed);
}

class VarWait : public Command {
public:
    void setup();
};

void VarWait::setup()
{
    for (int i = 0; i < SaveGame::s_missionInterLockID.size(); ++i)
        ScriptManager::getInstance()->setVar(SaveGame::s_missionInterLockID[i],
            SaveGame::s_missionInterLockValue[i]);
}

}
