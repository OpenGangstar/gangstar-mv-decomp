// The Script.cpp translation unit (file symbol 6563, Game/Scripts/Script.cpp),
// reconstructed from Miami retail assembly. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/scripting/Script.cpp; see
// src/game/world/WCH-LICENSE.txt.
//
// Merged from script-accessors, script-destructor, script-peek-command,
// script-reset, script-set-state and the Script parts of
// script-state-forwarders. nextCommand, suspend, resume, rewind, rewindTo,
// playScript, setUpCheats, getMissionID and finalize come from the misc-1 pool
// worker, and the constructors from the legacy-a pool worker. update is
// open; _GLOBAL__I_ is not selectable.
//
// The ARM EABI toolchain uses short enums, so each enum is forced to word size.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// Shared header statics of gameloft::ai: the vehicle state transition tables.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}

extern "C" void* memset(void* destination, int value, unsigned int size);
extern "C" int strcmp(const char* a, const char* b);

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

#define SCRIPT_FILE "..\\..\\..\\project_vs2008/..\\sources\\Game\\Scripts\\Script.cpp"

// Partial view: only the slots findObject calls are established.
class LevelObject {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual LevelObject* getSource();       // 6 (+0x18)
    virtual void slot7();
    virtual LevelObject* getDestination();  // 8 (+0x20)
    virtual void slot9();
    virtual LevelObject* getTarget();       // 10 (+0x28)
    virtual void slot11();
    virtual LevelObject* getVehicle();      // 12 (+0x30)
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual LevelObject* getFollowedVehicle(); // 67 (+0x10c)
};

class Character : public LevelObject {
public:
    unsigned char unknown004[0x4f0 - 4];
    Character* followTarget;       // +0x4f0
    unsigned char unknown4f4[0x584 - 0x4f4];
    unsigned int flags;            // +0x584
    unsigned char unknown588[0x5f0 - 0x588];
    LevelObject guardZone;         // +0x5f0
    unsigned char unknown5f4[0x64c - 0x5f4];
    LevelObject* target;           // +0x64c
};

class GameObjectManager {
public:
    static bool isCharacter(const LevelObject* object);
};

// The constant pointer is what makes GCC keep the loaded value on the stack in Script::update.
class EventManager {
public:
    static EventManager* const s_eventManager;
    void refresh();
};

class IScriptCommand {
public:
    virtual bool setup();
    virtual void skip();
    virtual bool update(int elapsed);
    virtual void end();
    virtual void revert();
    virtual void suspend();
    virtual void resume();
    virtual int getType() const;
};

namespace ScriptCommands {
class VarWait : public IScriptCommand {
public:
    void setVariableId();
};

class MissionStart : public IScriptCommand {
public:
    int getMissionID();
};

class MissionStoreID : public IScriptCommand {
public:
    int getMissionID();
};
}  // namespace ScriptCommands

// Unidentified base at +0, before the game object part.
class PlayerBase {
public:
    virtual void slot0();
};

class Player : public PlayerBase, public LevelObject {
public:
    enum eContext {
        CONTEXT_ANY = -1,
        CONTEXT_FORCE_32BIT = 0x7fffffff
    };

    static Player* s_player;

    unsigned char unknown008[0x728 - 8];
    LevelObject* teleport;  // +0x728
    unsigned char unknown72c[0x754 - 0x72c];
    int context;  // +0x754
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char* GetDefaultFilename();
    void SampleAndSave(const char* filename);

private:
    int unknown0;
    int unknown4;
};

class Script {
public:
    enum eType {
        TYPE_MISSION = 0,
        TYPE_FORCE_32BIT = 0x7fffffff
    };
    enum eState {
        STATE_LOCKED = 0,
        STATE_FROZEN = 1,
        STATE_RUNNING = 2,
        STATE_WAITING = 3,
        STATE_SUSPENDED = 4,
        STATE_FORCE_32BIT = 0x7fffffff
    };
    enum {
        COMMAND_MISSION_START = 99,
        COMMAND_MISSION_STORE_ID = 103,
        COMMAND_VAR_WAIT = 167
    };

    Script(int capacity, eType type);
    ~Script();

    void addCommand(IScriptCommand* command);
    bool nextCommand();
    bool ended() const;
    void reset(eState state);
    void rewind(int commandType);
    void setState(eState state, Player::eContext context);
    void suspend();
    eState getState() const;
    void resume();
    IScriptCommand* peekCommand(int offset) const;
    void lock();
    void freeze(int position);
    void run();
    void setParent(Script* script);
    Script* getParent() const;
    void rewindTo(int commandType);
    void setUpCheats();
    int getMissionID() const;
    void playScript(int id);
    void finalize();
    void update(int elapsed);
    LevelObject* findObject(const char* name) const;

private:
    int capacity;               // +0
    int count;                  // +4
    int current;                // +8
    eType type;                 // +12
    IScriptCommand** commands;  // +16
    LevelObject* target;        // +20
    eState state;               // +24
    Script* parent;             // +28
    int context;                // +32
    bool skippable;             // +36
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    static LevelObject* findObject(const char* name);
    Script* getScript(int id, Script::eType type) const;
    const Script* getSaveOnScriptEnd() const;
    bool areBlockingCommandsSkipped() const;
    void setSaveOnScriptEnd(const Script* script);
};

void Script::addCommand(IScriptCommand* command)
{
    if (count < capacity) {
        commands[count++] = command;
    }
}

bool Script::nextCommand()
{
    if (++current < count) {
        commands[current]->setup();
        return true;
    }
    return false;
}

bool Script::ended() const
{
    return current == count;
}

void Script::reset(eState newState)
{
    current = -1;
    state = newState;
}

// Reverts commands back to (and including) the last command of the requested
// type, resetting the script when none is left.
void Script::rewind(int commandType)
{
    if (!ended()) {
        while (current >= 0) {
            int index = current--;
            commands[index]->revert();
            if (commands[index]->getType() == commandType) {
                return;
            }
        }
    }
    reset(STATE_LOCKED);
}

void Script::setState(eState newState, Player::eContext newContext)
{
    state = newState;
    if (newState == STATE_RUNNING) {
        if (newContext == Player::CONTEXT_ANY)
            newContext = static_cast<Player::eContext>(Player::s_player->context);
        else if (newContext != Player::s_player->context)
            state = STATE_FROZEN;
        context = newContext;
    }
}

void Script::suspend()
{
    commands[current]->suspend();
    setState(STATE_SUSPENDED, Player::CONTEXT_ANY);
}

Script::eState Script::getState() const
{
    return state;
}

void Script::resume()
{
    if (getState() == STATE_SUSPENDED) {
        commands[current]->resume();
        setState(STATE_RUNNING, Player::CONTEXT_ANY);
    }
}

// Miami clamps a negative index to the first command instead of rejecting it.
IScriptCommand* Script::peekCommand(int offset) const
{
    int index = current + offset;
    if (index < 0)
        index = 0;
    if (index < count)
        return commands[index];
    return 0;
}

void Script::lock()
{
    rewind(-1);
    setState(STATE_LOCKED, Player::CONTEXT_ANY);
}

void Script::freeze(int position)
{
    rewind(position);
    setState(STATE_FROZEN, Player::CONTEXT_ANY);
}

void Script::run()
{
    setState(STATE_RUNNING, Player::CONTEXT_ANY);
}

void Script::setParent(Script* script)
{
    parent = script;
}

Script* Script::getParent() const
{
    return parent;
}

void Script::rewindTo(int commandType)
{
    if (!ended()) {
        while (current >= 0 && commands[current]->getType() != commandType) {
            commands[current--]->revert();
        }
    }
}

void Script::setUpCheats()
{
    for (int i = 0; i < count; ++i) {
        if (commands[i]->getType() == COMMAND_VAR_WAIT) {
            static_cast<ScriptCommands::VarWait*>(commands[i])->setVariableId();
        }
    }
}

int Script::getMissionID() const
{
    for (int i = 0; i < count; ++i) {
        if (commands[i]->getType() == COMMAND_MISSION_START) {
            return static_cast<ScriptCommands::MissionStart*>(commands[i])->getMissionID();
        }
    }
    for (int i = 0; i < count; ++i) {
        if (commands[i]->getType() == COMMAND_MISSION_STORE_ID) {
            return static_cast<ScriptCommands::MissionStoreID*>(commands[i])->getMissionID();
        }
    }
    return -1;
}

void Script::playScript(int id)
{
    Script* child = ScriptManager::getInstance()->getScript(id, type);
    child->setParent(this);
    child->setState(STATE_RUNNING, Player::CONTEXT_ANY);
    setState(STATE_WAITING, Player::CONTEXT_ANY);
}

void Script::finalize()
{
    rewind(-1);
    setState(STATE_LOCKED, Player::CONTEXT_ANY);
    Script* parent = getParent();
    if (parent) {
        parent->setState(STATE_RUNNING, Player::CONTEXT_ANY);
    }
    if (this == ScriptManager::getInstance()->getSaveOnScriptEnd()) {
        ScriptManager::getInstance()->setSaveOnScriptEnd(0);
        SaveGame save;
        save.SampleAndSave(SaveGame::GetDefaultFilename());
    }
}

void Script::update(int elapsed)
{
    EventManager* eventManager = EventManager::s_eventManager;
    ScriptManager* manager = ScriptManager::getInstance();
    if (getState() == STATE_RUNNING) {
        if (!ended()) {
            if (current == -1)
                nextCommand();
        }

        bool advanced = true;
        while (getState() == STATE_RUNNING && !ended() && advanced) {
            if (manager->areBlockingCommandsSkipped()) {
                if (!skippable) {
                    advanced = false;
                    continue;
                }
                commands[current]->skip();
            } else {
                advanced = commands[current]->update(elapsed);
                if (!advanced)
                    continue;
            }
            commands[current]->end();
            nextCommand();
            eventManager->refresh();
        }
    }
    if (ended())
        finalize();
}

// The command array is allocated through the tagged allocator and cleared. GCC expands the
// functions from here on last to first, so the constructor and destructor come before findObject:
// retail's string pool holds findObject's names before the constructor's path.
Script::Script(int capacity, eType type)
    : capacity(capacity), count(0), current(-1), type(type), commands(0), target(0),
      state(STATE_LOCKED), parent(0), context(-1), skippable(false)
{
    if (capacity > 0) {
        commands = static_cast<IScriptCommand**>(CustomAlloc(capacity * sizeof(int), SCRIPT_FILE, 64, 2));
        memset(commands, 0, this->capacity * sizeof(int));
    } else {
        this->capacity = 0;
    }
}

// Miami deletes each command directly (no ScriptManager::cleanCommand call) and
// clears the command array pointer.
Script::~Script()
{
    if (commands) {
        for (int i = 0; i < count; ++i)
            delete commands[i];
        delete[] commands;
        commands = 0;
    }
}

// Names that other files' string pools own in retail, as named arrays so that each can be
// placed on its own.
static const char kPlayer[] __attribute__((section(".rodata._ZL7kPlayer"))) = "Player";
static const char kCover[] __attribute__((section(".rodata._ZL6kCover"))) = "Cover";
static const char kTarget[] __attribute__((section(".rodata._ZL7kTarget"))) = "Target";

// Resolves the reserved object names against the script's target object, then
// asks the manager.
LevelObject* Script::findObject(const char* name) const
{
    if (strcmp(name, kPlayer) == 0)
        return Player::s_player;
    if (strcmp(name, "Null") == 0)
        return 0;
    if (strcmp(name, "Subject") == 0)
        return target;
    if (strcmp(name, "Source") == 0)
        return target ? target->getSource() : 0;
    if (strcmp(name, "Destination") == 0)
        return target ? target->getDestination() : 0;
    if (strcmp(name, "GuardZone") == 0) {
        if (target && GameObjectManager::isCharacter(target))
            return &static_cast<Character*>(target)->guardZone;
        return 0;
    }
    if (strcmp(name, kCover) == 0)
        return 0;
    if (strcmp(name, kTarget) == 0) {
        if (target) {
            if (target->getTarget())
                return target->getTarget();
            if (GameObjectManager::isCharacter(target))
                return static_cast<Character*>(target)->target;
        }
        return 0;
    }
    if (strcmp(name, "Vehicle") == 0)
        return target ? target->getVehicle() : 0;
    if (strcmp(name, "FollowTargetVehicle") == 0) {
        if (GameObjectManager::isCharacter(target)) {
            Character* followed = static_cast<Character*>(target)->followTarget;
            if (GameObjectManager::isCharacter(followed) && (followed->flags & 0x400)
                && followed->getFollowedVehicle())
                return followed->getFollowedVehicle();
        }
        return 0;
    }
    if (strcmp(name, "FollowTargetTarget") == 0) {
        if (GameObjectManager::isCharacter(target)) {
            Character* followed = static_cast<Character*>(target)->followTarget;
            if (GameObjectManager::isCharacter(followed))
                return followed->target;
        }
        return 0;
    }
    if (strcmp(name, "Teleport") == 0)
        return Player::s_player->teleport;
    return ScriptManager::findObject(name);
}
