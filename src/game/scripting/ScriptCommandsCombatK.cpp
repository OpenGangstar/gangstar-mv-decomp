// Reconstructed from Miami retail assembly.
// Script commands: MissionChapterEndAchievement::setup,
// SystemWaitForStreaming::skip/setup, ActorDriveBad::revert,
// HudHighlight::update and ObjectSetRandomDestination::setup.

extern int g_collisionIterations;

class LevelObject {
public:
    static signed char s_type[];

    unsigned char unknown000[36];
    unsigned char type;                     // +36
    unsigned char unknown025[1104 - 37];
    bool destinationLocked;                 // +1104
};

class Character : public LevelObject {
public:
    void setRandomDestination();
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    static void displayOnMinimap(LevelObject* object, bool show, bool blink);
    void showSpyGauge(bool show);
    void blink(int element);
};

class AchievementManager {
public:
    static AchievementManager* s_achievementManager;
    void recordEndChapter(int chapter);
};

class StoryManager {
public:
    static StoryManager* getInstance();

    unsigned int flags;                     // +0
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void WaitForStreaming(bool wait);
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

class MissionChapterEndAchievement : public Command {
public:
    void setup();
    int getChapterID();
};

void MissionChapterEndAchievement::setup()
{
    AchievementManager::s_achievementManager->recordEndChapter(getChapterID());
}

class SystemWaitForStreaming : public Command {
public:
    void skip();
    void setup();

    static int s_numCollIter;
    static int s_elapsed;

private:
    bool waitForStreaming;                  // +16
    bool started;                           // +17
};

void SystemWaitForStreaming::skip()
{
    if (s_numCollIter) {
        g_collisionIterations = s_numCollIter;
        s_numCollIter = 0;
    }
}

void SystemWaitForStreaming::setup()
{
    s_elapsed = 0;
    started = true;
    if (waitForStreaming)
        ScriptManager::getInstance()->WaitForStreaming(true);
}

class ActorDriveBad : public Command {
public:
    void revert();

private:
    LevelObject* target;                    // +16
};

void ActorDriveBad::revert()
{
    CHudManager::displayOnMinimap(target, false, true);
    CHudManager::s_hudManager->showSpyGauge(false);
}

class HudHighlight : public Command {
public:
    bool update(int dt);

private:
    int element;                            // +16
};

bool HudHighlight::update(int dt)
{
    if (StoryManager::getInstance()->flags & 1)
        CHudManager::s_hudManager->blink(element);
    return true;
}

class ObjectSetRandomDestination : public Command {
public:
    void setup();

private:
    unsigned char unknown10[4];
    const char* objectName;                 // +20
};

void ObjectSetRandomDestination::setup()
{
    LevelObject* object = script->findObject(objectName);
    if (LevelObject::s_type[object->type] == 8 && !object->destinationLocked)
        static_cast<Character*>(object)->setRandomDestination();
}

}
