// Reconstructed from Miami retail assembly.
// Small forwarders (the Script helpers are in tu-script).
// EventManager::raise(const IEvent*) moved to the EventManager.cpp TU unit.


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
