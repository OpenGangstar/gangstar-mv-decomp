// Reconstructed from Miami retail assembly.
// EventManager::setup.

class EventManager {
public:
    EventManager();
    ~EventManager();

    static EventManager* setup();

    unsigned char unknown00[64];
};

EventManager* EventManager::setup()
{
    static EventManager instance;
    return &instance;
}
