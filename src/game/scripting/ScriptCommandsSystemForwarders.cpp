// Reconstructed from Miami retail assembly.
// Story, wanted-level, sound and script-control commands built from a few
// manager calls.

class LevelObject;

class Script {
public:
    enum eType {
        TYPE_MISSION = 0
    };
    void lock();
    void run();
};

class ScriptManager {
public:
    enum State {
        STATE_NONE = 0,
        STATE_SKIPPING = 3
    };
    static ScriptManager* getInstance();
    void lockWantedLevel(int unknown0, int unknown1, bool lock);
    Script* getScript(int id, Script::eType type) const;
    void setState(State state);

private:
    unsigned char unknown0[956];

public:
    int variables[1]; // +956
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void forceWantedLevel(int level);
    void unlock();
    void restoreWantedLevel();

private:
    int unknown0;

public:
    int wantedLevel; // +4
};

class MenuManager {
public:
    static MenuManager* getInstance();
    int getDepth() const;
    void closeTutorial();
};

class StoryManager {
public:
    static StoryManager* getInstance();
    void updateHitList(bool killed);
    int getNumHitTargets() const;
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void stop(int id, int instance, float fadeTime);
};

namespace ScriptCommands {

class Command {
protected:
    void* vtable;
    Script* script;          // +4
    unsigned char unknown8[8];
};

class StoryLockWantedLevel : public Command {
public:
    void setup();
    void revert();

private:
    bool lock;               // +16
    unsigned char unknown17[3];
    int unknown20;           // +20
    int unknown24;           // +24
};

void StoryLockWantedLevel::setup()
{
    ScriptManager::getInstance()->lockWantedLevel(unknown24, unknown20, lock);
}

void StoryLockWantedLevel::revert()
{
    ScriptManager::getInstance()->lockWantedLevel(unknown24, unknown20, false);
}

class ScriptLock : public Command {
public:
    void setup();

private:
    int scriptId; // +16
};

void ScriptLock::setup()
{
    ScriptManager::getInstance()->getScript(scriptId, Script::TYPE_MISSION)->lock();
}

class ScriptUnlock : public Command {
public:
    void setup();

private:
    int scriptId; // +16
};

void ScriptUnlock::setup()
{
    ScriptManager::getInstance()->getScript(scriptId, Script::TYPE_MISSION)->run();
}

class StoryDropWanted : public Command {
public:
    void setup();

private:
    int level; // +16
};

void StoryDropWanted::setup()
{
    WantedLevelManager* manager = WantedLevelManager::getInstance();
    if (level < manager->wantedLevel) {
        manager->forceWantedLevel(level);
    }
}

class StoryRaiseWanted : public Command {
public:
    void setup();

private:
    int level; // +16
};

void StoryRaiseWanted::setup()
{
    WantedLevelManager* manager = WantedLevelManager::getInstance();
    if (level > manager->wantedLevel) {
        manager->forceWantedLevel(level);
    }
}

class VarWait : public Command {
public:
    void setVariableId();
    bool update(int elapsed);

private:
    int variableId; // +16
    int value;      // +20
};

void VarWait::setVariableId()
{
    ScriptManager::getInstance()->variables[variableId] = value;
}

bool VarWait::update(int)
{
    int current = ScriptManager::getInstance()->variables[variableId];
    return value == current;
}

class TutorialHide : public Command {
public:
    void setup();
};

void TutorialHide::setup()
{
    if (MenuManager::getInstance()->getDepth() > 0) {
        MenuManager::getInstance()->closeTutorial();
    }
}

class CineStop : public Command {
public:
    void skip();
};

void CineStop::skip()
{
    ScriptManager::getInstance()->setState(ScriptManager::STATE_SKIPPING);
    ScriptManager::getInstance()->setState(ScriptManager::STATE_NONE);
}

class RaceWaitEnded : public Command {
public:
    void skip();
};

void RaceWaitEnded::skip()
{
    WantedLevelManager::getInstance()->unlock();
    WantedLevelManager::getInstance()->restoreWantedLevel();
}

class StoryWaitBeaten : public Command {
public:
    bool update(int elapsed);
};

bool StoryWaitBeaten::update(int)
{
    StoryManager* story = StoryManager::getInstance();
    story->updateHitList(false);
    return story->getNumHitTargets() == 0;
}

class StoryWaitKilled : public Command {
public:
    bool update(int elapsed);
};

bool StoryWaitKilled::update(int)
{
    StoryManager* story = StoryManager::getInstance();
    story->updateHitList(true);
    return story->getNumHitTargets() == 0;
}

class SystemPlaySfx : public Command {
public:
    void revert();

private:
    int soundId; // +16
};

void SystemPlaySfx::revert()
{
    SoundManager::getInstance()->stop(soundId, -1, 500.0f);
}

class SystemStopSfx : public Command {
public:
    bool update(int elapsed);

private:
    int soundId; // +16
};

bool SystemStopSfx::update(int)
{
    SoundManager::getInstance()->stop(soundId, -1, 500.0f);
    return true;
}

class SystemPlayMusic : public Command {
public:
    void revert();

private:
    int unknown16;
    int musicId; // +20
};

void SystemPlayMusic::revert()
{
    SoundManager::getInstance()->stop(musicId, -1, 1000.0f);
}

class SystemStopMusic : public Command {
public:
    bool update(int elapsed);

private:
    int musicId; // +16
};

bool SystemStopMusic::update(int)
{
    SoundManager::getInstance()->stop(musicId, -1, 1000.0f);
    return true;
}

}
