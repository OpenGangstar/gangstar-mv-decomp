// Reconstructed from Miami retail assembly.
// Script command-list helpers and state transitions, plus small forwarders.

class IScriptCommand;
class IEvent;

class Player {
public:
    enum eContext {
        CONTEXT_ANY = -1
    };
};

class Script {
public:
    enum eState {
        STATE_LOCKED = 0,
        STATE_FROZEN = 1,
        STATE_RUNNING = 2
    };
    void addCommand(IScriptCommand* command);
    bool ended() const;
    void lock();
    void freeze(int position);
    void run();
    void rewind(int position);
    void setState(eState state, Player::eContext context);

private:
    int capacity;              // +0
    int count;                 // +4
    int current;               // +8
    int unknown12;
    IScriptCommand** commands; // +16
};

void Script::addCommand(IScriptCommand* command)
{
    if (count < capacity) {
        commands[count++] = command;
    }
}

bool Script::ended() const
{
    return current == count;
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

class EventManager {
public:
    void raise(const IEvent& event);
    void raise(const IEvent* event);
};

void EventManager::raise(const IEvent* event)
{
    raise(*event);
}

namespace ScriptCommands {

class StoryWaitCheckpoint {
public:
    const char* getCheckpointName() const;

private:
    unsigned char unknown0[20];
    const char* checkpointName; // +20
};

const char* StoryWaitCheckpoint::getCheckpointName() const
{
    return checkpointName;
}

}
