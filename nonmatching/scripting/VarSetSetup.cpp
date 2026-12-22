// Reconstructed from Miami retail assembly.
// Script commands: VarSet::setup, ActorArrestTarget::update,
// ActorSpyTarget::setup and CineFadeIn::init.

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

inline void* operator new(unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

static const char scriptCommandsFile[] =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\Scripts\\ScriptCommands.cpp";

// STLport vector<int, GameAllocator<int> > push_back; the out-of-line
// overflow path is GCC's constant-propagated clone of _M_insert_overflow.
class IntVector;

void IntVectorInsertOverflow(IntVector* vector, int* position, const int& value)
    __asm__("_ZNSt6vectorIi13GameAllocatorIiEE18_M_insert_overflowEPiRKiRKSt11__true_typejb.clone.0");

class IntVector {
public:
    void push_back(const int& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            IntVectorInsertOverflow(this, finish, value);
        }
    }

private:
    int* start;
    int* finish;
    int* endOfStorage;
};

class SaveGame {
public:
    static IntVector s_missionInterLockID;
    static IntVector s_missionInterLockValue;
};

class LevelObject {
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
    virtual void setAlert(int reason);      // +204
};

class Character : public LevelObject {
public:
    unsigned char unknown004[0x64c - 4];
    Character* target;                      // +0x64c
};

class SavePositionInterface {
public:
    virtual void savePosition();
};

class Player : public SavePositionInterface, public Character {
public:
    static Player* s_player;
    void _SetTarget(LevelObject* target, bool force);

    unsigned char unknown654[0x749 - 0x654];
    bool targetLocked;                      // +0x749
    unsigned char unknown74a[0x750 - 0x74a];
    bool arresting;                         // +0x750
};

class IMissionCondition {
};

class MissionConditionStayBetween : public IMissionCondition {
public:
    MissionConditionStayBetween(LevelObject* object, float minimum, float maximum);

    unsigned char unknown00[28];
};

class Mission {
public:
    void registerCondition(IMissionCondition* condition);
};

class StoryManager {
public:
    static StoryManager* getInstance();
    void missionResumeFadeOut();

    void* unknown00;
    Mission* mission;                       // +4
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
    void show();
};

class StateMachine {
public:
    static bool s_isInMainMenu;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    static int s_fadeTime;
    static int s_fadeIntensity;
    bool isInCinematic() const;

    unsigned char unknown000[0x3bc];
    int vars[1];                            // +0x3bc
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

class VarSet : public Command {
public:
    void setup();

private:
    int index;                              // +16
    int value;                              // +20
};

void VarSet::setup()
{
    ScriptManager::getInstance()->vars[index] = value;
    SaveGame::s_missionInterLockID.push_back(index);
    SaveGame::s_missionInterLockValue.push_back(value);
}

class ActorArrestTarget : public Command {
public:
    bool update(int dt);

private:
    unsigned char unknown10[4];
    const char* objectName;                 // +20
};

bool ActorArrestTarget::update(int dt)
{
    Character* object = static_cast<Character*>(script->findObject(objectName));
    Character* target = object->target;
    Player* player = Player::s_player;
    if (target == player) {
        if (player->targetLocked) {
            player->arresting = false;
        } else {
            player->_SetTarget(0, true);
            player->arresting = true;
        }
        object->setAlert(8);
    }
    return true;
}

class ActorSpyTarget : public Command {
public:
    void setup();

private:
    int minimum;                            // +16
    int maximum;                            // +20
    unsigned char unknown18[4];
    const char* objectName;                 // +28
};

void ActorSpyTarget::setup()
{
    LevelObject* object = script->findObject(objectName);
    Mission* mission = StoryManager::getInstance()->mission;
    mission->registerCondition(new (scriptCommandsFile, 1346, 1)
        MissionConditionStayBetween(object, minimum, maximum));
}

class CineFadeIn : public Command {
public:
    void init();
};

void CineFadeIn::init()
{
    if (!ScriptManager::getInstance()->isInCinematic() && !StateMachine::s_isInMainMenu) {
        Application::GetInstance()->controlManager->unlock();
        CHudManager::s_hudManager->show();
    }
    ScriptManager::s_fadeTime = -999;
    ScriptManager::s_fadeIntensity = -999;
    StoryManager::getInstance()->missionResumeFadeOut();
}

}
