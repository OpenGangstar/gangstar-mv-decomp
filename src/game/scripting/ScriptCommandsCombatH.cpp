// Reconstructed from Miami retail assembly.
// Script commands: StoryWaitCheckpointVehicle::revert,
// StoryWaitCheckpoint::revert/skip, ActorSneakFrom::setup,
// ActorStayWithin::setup, CineStart::canStartCinematic and
// PlayerWaitForTargetInSniperSight::update.

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

inline void* operator new(unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

static const char scriptCommandsFile[] =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\Scripts\\ScriptCommands.cpp";

class LevelObject {
public:
    virtual void levelSlot0();
    virtual void levelSlot1();
    virtual void levelSlot2();
    virtual void levelSlot3();
    virtual void levelSlot4();
    virtual void levelSlot5();
    virtual void levelSlot6();
    virtual void levelSlot7();
    virtual void levelSlot8();
    virtual void levelSlot9();
    virtual void levelSlot10();
    virtual void levelSlot11();
    virtual void levelSlot12();
    virtual void levelSlot13();
    virtual void levelSlot14();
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
    virtual void levelSlot42();
    virtual void disable();                 // +172

    bool isEnabled() const;
    void showHighlight(int mode);

    static signed char s_type[];

    unsigned char unknown004[36 - 4];
    unsigned char type;                     // +36
};

class Character : public LevelObject {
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
    virtual bool isStateAllowed(int state);  // +44
    virtual void playerSlot12();
    virtual void playerSlot13();
    virtual void playerSlot14();
    virtual void playerSlot15();
    virtual void playerSlot16();
    virtual void playerSlot17();
    virtual void playerSlot18();
    virtual void playerSlot19();
    virtual void removeCheckpoint(LevelObject* object); // +80
};

class Player : public SavePositionInterface, public Character {
public:
    static Player* s_player;
    LevelObject* getTargetInSniperScope();
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject* object, bool show, bool blink);
};

class CControlManager {
public:
    bool isInTransition();
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown00000[0x179e4];
    CControlManager* controlManager;        // +0x179e4
};

class MenuManager {
public:
    static MenuManager* getInstance();

    unsigned char unknown000[508];
    int activeMenu;                         // +508
};

class IMissionCondition {
};

class MissionConditionSneakFrom : public IMissionCondition {
public:
    MissionConditionSneakFrom(Character* character, bool flag);

    unsigned char unknown00[16];
};

class MissionConditionStayWithin : public IMissionCondition {
public:
    MissionConditionStayWithin(LevelObject* object, int minimum, int maximum);

    unsigned char unknown00[24];
};

class Mission {
public:
    void registerCondition(IMissionCondition* condition);
};

class StoryManager {
public:
    static StoryManager* getInstance();

    void* unknown00;
    Mission* mission;                       // +4
};

class ScriptManager {
public:
    static ScriptManager* getInstance();

    void* unknown00;
    int objectiveText;                      // +4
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

class StoryWaitCheckpointVehicle : public Command {
public:
    void revert();

private:
    unsigned char unknown10[4];
    const char* objectName;                 // +20
};

void StoryWaitCheckpointVehicle::revert()
{
    if (LevelObject::s_type[script->findObject(objectName)->type] != 22) {
        LevelObject* object = script->findObject(objectName);
        object->disable();
        CHudManager::displayOnMinimap(object, false, true);
    }
}

class StoryWaitCheckpoint : public Command {
public:
    void revert();
    void skip();

private:
    unsigned char unknown10[4];
    const char* objectName;                 // +20
};

void StoryWaitCheckpoint::revert()
{
    if (LevelObject::s_type[script->findObject(objectName)->type] != 22) {
        LevelObject* object = script->findObject(objectName);
        object->disable();
        CHudManager::displayOnMinimap(object, false, true);
    }
}

void StoryWaitCheckpoint::skip()
{
    LevelObject* object = script->target;
    if (object->isEnabled())
        object->disable();
    Player::s_player->removeCheckpoint(object);
    ScriptManager::getInstance()->objectiveText = -1;
    CHudManager::displayOnMinimap(object, false, true);
}

class ActorSneakFrom : public Command {
public:
    void setup();

private:
    bool flag;                              // +16
    unsigned char unknown11[7];
    const char* actorName;                  // +24
    IMissionCondition* condition;           // +28
};

void ActorSneakFrom::setup()
{
    Character* character = static_cast<Character*>(script->findObject(actorName));
    condition = new (scriptCommandsFile, 2291, 1) MissionConditionSneakFrom(character, flag);
    StoryManager::getInstance()->mission->registerCondition(condition);
}

class ActorStayWithin : public Command {
public:
    void setup();

private:
    int minimum;                            // +16
    int maximum;                            // +20
    unsigned char unknown18[4];
    const char* objectName;                 // +28
};

void ActorStayWithin::setup()
{
    LevelObject* object = script->findObject(objectName);
    Mission* mission = StoryManager::getInstance()->mission;
    mission->registerCondition(new (scriptCommandsFile, 1359, 1)
        MissionConditionStayWithin(object, minimum, maximum));
}

class CineStart : public Command {
public:
    bool canStartCinematic();
};

bool CineStart::canStartCinematic()
{
    if (!Player::s_player->isStateAllowed(36))
        return false;
    if (Application::GetInstance()->controlManager->isInTransition())
        return false;
    return MenuManager::getInstance()->activeMenu == 0;
}

class PlayerWaitForTargetInSniperSight : public Command {
public:
    bool update(int dt);

private:
    unsigned char unknown10[8];
    LevelObject* target;                    // +24
};

bool PlayerWaitForTargetInSniperSight::update(int dt)
{
    if (target != Player::s_player->getTargetInSniperScope())
        return false;
    target->showHighlight(-1);
    CHudManager::displayOnMinimap(target, false, true);
    return true;
}

}
