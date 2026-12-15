// Reconstructed from Miami retail assembly (StoryManager.cpp, 0x2cdd6c-0x2ce5ac).
// West Coast Hustle has no StoryManager; partial Miami ABI view only.
// The three target lists are STLport vectors using GameAllocator
// (CustomAlloc/CustomFree); only the inlined operations used here are modelled.

extern "C" void* memmove(void*, const void*, unsigned int);
void CustomFree(void* pointer, int hint);

class LevelObject;

template<class T> class GameVector {
public:
    ~GameVector()
    {
        if (start)
            CustomFree(start, 0);
    }

    unsigned int size() const { return finish - start; }

    void clear()
    {
        if (start != finish)
            finish = start;
    }

    void erase(T* position)
    {
        T* next = position + 1;
        if (next != finish) {
            const int bytes = reinterpret_cast<char*>(finish) - reinterpret_cast<char*>(next);
            if (bytes != 0)
                memmove(position, next, bytes);
        }
        --finish;
    }

    T* start;
    T* finish;
    T* endOfStorage;
};

struct TargetEntry {
    LevelObject* object;
    int value;
};

// Owned objects released through their deleting destructor (vtable +4).
class Mission {
public:
    virtual ~Mission();
};

class StoryManager {
public:
    ~StoryManager();

    const GameVector<TargetEntry>& getEscapeList() const;
    int getNumHitTargets() const;
    bool isProtected(LevelObject* object);
    void setDetected(bool detected);
    bool isDetected() const;
    void setFailureStringID(int id);
    int getFailureStringID() const;
    void clearProtectList();
    void clearEscapeList();
    void removeProtectTarget(LevelObject* object);
    void removeEscapeTarget(const LevelObject* object);
    void removeHitTarget(LevelObject* object);

private:
    int unknown0;
    Mission* mission;                       // +4
    Mission* unknown8;                      // +8
    GameVector<LevelObject*> hitTargets;    // +12
    GameVector<TargetEntry> escapeTargets;  // +24
    GameVector<TargetEntry> protectTargets; // +36
    bool detected;                          // +48
    int failureStringID;                    // +52
};

const GameVector<TargetEntry>& StoryManager::getEscapeList() const
{
    return escapeTargets;
}

int StoryManager::getNumHitTargets() const
{
    return hitTargets.size();
}

bool StoryManager::isProtected(LevelObject* object)
{
    for (TargetEntry* entry = protectTargets.start; entry != protectTargets.finish; ++entry) {
        if (entry->object == object)
            return true;
    }
    return false;
}

void StoryManager::setDetected(bool value)
{
    detected = value;
}

bool StoryManager::isDetected() const
{
    return detected;
}

void StoryManager::setFailureStringID(int id)
{
    failureStringID = id;
}

int StoryManager::getFailureStringID() const
{
    return failureStringID;
}

StoryManager::~StoryManager()
{
    delete mission;
    delete unknown8;
}

void StoryManager::clearProtectList()
{
    protectTargets.clear();
}

void StoryManager::clearEscapeList()
{
    escapeTargets.clear();
}

void StoryManager::removeProtectTarget(LevelObject* object)
{
    for (TargetEntry* entry = protectTargets.start; entry != protectTargets.finish; ++entry) {
        if (entry->object == object) {
            protectTargets.erase(entry);
            return;
        }
    }
}

void StoryManager::removeEscapeTarget(const LevelObject* object)
{
    for (TargetEntry* entry = escapeTargets.start; entry != escapeTargets.finish; ++entry) {
        if (entry->object == object) {
            escapeTargets.erase(entry);
            return;
        }
    }
}

void StoryManager::removeHitTarget(LevelObject* object)
{
    for (LevelObject** entry = hitTargets.start; entry != hitTargets.finish; ++entry) {
        if (*entry == object) {
            hitTargets.erase(entry);
            return;
        }
    }
}
