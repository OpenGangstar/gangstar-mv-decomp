// Reconstructed from Miami retail assembly.
// A teleport stops minimap tracking and empties the teleport list. GCC
// specialised the list's resize(0, value) into an IPA clone that takes only
// the fill value; it is declared here under its retail name.

class LevelObject {
public:
    virtual ~LevelObject();
};

class Checkpoint : public LevelObject {
public:
    virtual ~Checkpoint();
};

class Teleport;

void TeleportsResizeToEmpty(Teleport* const& value)
    __asm__("_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EE6resizeEjRKS1_.clone.1");

class MiniMap {
public:
    void deregisterForMapTracking(LevelObject* object);
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    char unknown0[156];
    MiniMap* miniMap; // +156
};

class Teleport : public Checkpoint {
public:
    virtual void unlock();
    virtual ~Teleport();
};

Teleport::~Teleport()
{
    MiniMap* miniMap = CHudManager::s_hudManager->miniMap;
    if (miniMap)
        miniMap->deregisterForMapTracking(this);
    TeleportsResizeToEmpty(0);
}
