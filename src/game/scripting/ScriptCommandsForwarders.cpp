// Reconstructed from Miami retail assembly.
// Script command setup/skip/revert/update bodies that forward to one game
// system call.

class LevelObject;
class Vehicle;
class Checkpoint;
class IMissionCondition;

class Script {
public:
    void playScript(int id);

private:
    unsigned char unknown0[20];

public:
    LevelObject* target; // +20
};

class Item {
public:
    static void removeAllPlacedItems();
};

class SpawnZone {
public:
    static void EnableSpawns(bool enable);
    static void SetChasedVehicle(Vehicle* vehicle);
};

class Race {
public:
    void reset();
};

class Mission {
public:
    void removeCondition(IMissionCondition* condition);
};

class StoryManager {
public:
    static StoryManager* getInstance();
    void clearFailConditions();
    void missionObjective(int id, bool completed);

private:
    int unknown0;

public:
    Mission* mission; // +4
    Race* race;       // +8
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void setLockedVehicle(Vehicle* vehicle);

private:
    unsigned char unknown0[12];

public:
    int cinematic; // +12
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void forceWantedLevel(int level);
};

class Vehicle {
public:
    void explode(bool unknown0, bool unknown1);
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject* object, bool show, bool unknown);
};

namespace ScriptCommands {

bool UpdateCheckpoint(Checkpoint* checkpoint, bool unknown);

// Common command layout: the owning script at +4, followed by the command's
// data record.
class Command {
protected:
    void* vtable;
    Script* script;          // +4
    unsigned char unknown8[8];
};

class CineFadeIn : public Command {
public:
    void init();
    void skip();
};

void CineFadeIn::skip()
{
    init();
}

class CineFadeOut : public Command {
public:
    void init();
    void skip();
};

void CineFadeOut::skip()
{
    init();
}

class ItemRemoveAll : public Command {
public:
    void setup();
};

void ItemRemoveAll::setup()
{
    Item::removeAllPlacedItems();
}

class ItemPlace : public Command {
public:
    void revert();
};

void ItemPlace::revert()
{
    Item::removeAllPlacedItems();
}

class StoryWaitPhoto : public Command {
public:
    void end();
    void revert();
};

void StoryWaitPhoto::revert()
{
    end();
}

class SystemSpawnEnable : public Command {
public:
    void setup();

private:
    bool enable; // +16
};

void SystemSpawnEnable::setup()
{
    SpawnZone::EnableSpawns(enable);
}

class SystemPreventSpawnInFrontOfVehicle : public Command {
public:
    void revert();
};

void SystemPreventSpawnInFrontOfVehicle::revert()
{
    SpawnZone::SetChasedVehicle(0);
}

class StoryRemAllFail : public Command {
public:
    void setup();
};

void StoryRemAllFail::setup()
{
    StoryManager::getInstance()->clearFailConditions();
}

class ScriptPlay : public Command {
public:
    void setup();

private:
    int scriptId; // +16
};

void ScriptPlay::setup()
{
    script->playScript(scriptId);
}

class VehicleSetLock : public Command {
public:
    void revert();
};

void VehicleSetLock::revert()
{
    ScriptManager::getInstance()->setLockedVehicle(0);
}

class StoryWaitCheckpoint : public Command {
public:
    bool update(int elapsed);
};

bool StoryWaitCheckpoint::update(int)
{
    return UpdateCheckpoint(reinterpret_cast<Checkpoint*>(script->target), true);
}

class CineStop : public Command {
public:
    bool update(int elapsed);
};

bool CineStop::update(int)
{
    return ScriptManager::getInstance()->cinematic == 0;
}

class RaceStart : public Command {
public:
    void revert();
};

void RaceStart::revert()
{
    StoryManager::getInstance()->race->reset();
}

class StorySetWanted : public Command {
public:
    void setup();

private:
    int level; // +16
};

void StorySetWanted::setup()
{
    WantedLevelManager::getInstance()->forceWantedLevel(level);
}

class VehicleDestroy : public Command {
public:
    void skip();
    bool update(int elapsed);
};

void VehicleDestroy::skip()
{
    reinterpret_cast<Vehicle*>(script->target)->explode(false, false);
}

bool VehicleDestroy::update(int)
{
    reinterpret_cast<Vehicle*>(script->target)->explode(true, true);
    return true;
}

class StoryWaitStolen : public Command {
public:
    void skip();
};

void StoryWaitStolen::skip()
{
    CHudManager::displayOnMinimap(script->target, false, true);
}

class MissionObjective : public Command {
public:
    void setup();

private:
    int objective; // +16
};

void MissionObjective::setup()
{
    StoryManager::getInstance()->missionObjective(objective, false);
}

class ActorSneakFrom : public Command {
public:
    void revert();

private:
    unsigned char unknown16[12];
    IMissionCondition* condition; // +28
};

void ActorSneakFrom::revert()
{
    StoryManager::getInstance()->mission->removeCondition(condition);
}

}
