// Reconstructed from Miami retail assembly (StoryManager.cpp, 0x2ce338 and
// 0x2ce5b0). West Coast Hustle has no StoryManager; partial Miami ABI view
// only. Vehicle and LevelObject field meanings are provisional.

extern "C" void* memmove(void*, const void*, unsigned int);
void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int hint);

class LevelObject;

template<class T> inline const T& maxOf(const T& a, const T& b)
{
    return a < b ? b : a;
}

template<class T> inline T* copyTrivial(const T* first, const T* last, T* result)
{
    const int bytes = reinterpret_cast<const char*>(last) - reinterpret_cast<const char*>(first);
    if (bytes != 0)
        result = reinterpret_cast<T*>(static_cast<char*>(memmove(result, first, bytes)) + bytes);
    return result;
}

template<class T> class GameVector {
public:
    void push_back(const T& value)
    {
        T* position = finish;
        if (position != endOfStorage) {
            *position = value;
            ++finish;
            return;
        }
        const unsigned int oldSize = position - start;
        unsigned int length = 1;
        if (oldSize != 0)
            length = oldSize;
        length += oldSize;
        T* newStart = static_cast<T*>(CustomAlloc(length * sizeof(T)));
        T* newFinish = copyTrivial(start, position, newStart);
        *newFinish = value;
        ++newFinish;
        CustomFree(start, 0);
        start = newStart;
        finish = newFinish;
        endOfStorage = newStart + length;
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

// Miami LevelObject vtable slots used here.
struct LevelObjectDispatch {
    void* unknown0[13];
    bool (*isInState)(LevelObject*, int); // +52
    void* unknown56[20];
    bool (*isDead)(LevelObject*); // +136
};

class LevelObject {
public:
    bool isEnabled() const;
    void showHighlight(int);

    const LevelObjectDispatch* dispatch;
};

class Vehicle : public LevelObject {
public:
    unsigned char unknown4[0x124 - 0x4];
    bool unknown292; // +292
    unsigned char unknown293[0x385 - 0x125];
    bool unknown901; // +901
};

class Character : public LevelObject {
public:
    bool isKnockedOut() const;
};

class GameObjectManager {
public:
    static bool isVehicle(const LevelObject* object);
    static bool isCharacter(const LevelObject* object);
    static bool isBoat(LevelObject* object);
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject* object, bool shown, bool);
};

struct TargetEntry {
    LevelObject* object;
    int value;
};

class StoryManager {
public:
    void updateHitList(bool keepKnockedOut);
    void addHitTarget(LevelObject* object);

private:
    int unknown0;
    void* mission;                          // +4
    void* unknown8;                         // +8
    GameVector<LevelObject*> hitTargets;    // +12
    GameVector<TargetEntry> escapeTargets;  // +24
    GameVector<TargetEntry> protectTargets; // +36
    bool detected;                          // +48
    int failureStringID;                    // +52
};

void StoryManager::updateHitList(bool keepKnockedOut)
{
    LevelObject** it = hitTargets.start;
    while (hitTargets.finish != it) {
        LevelObject* target = *it;
        bool remove;
        if (!target->isEnabled()) {
            remove = true;
        } else if (GameObjectManager::isVehicle(target)) {
            Vehicle* vehicle = static_cast<Vehicle*>(target);
            remove = vehicle->unknown901 ||
                     (GameObjectManager::isBoat(target) && target->dispatch->isInState(target, 149)) ||
                     vehicle->unknown292;
        } else {
            remove = target->dispatch->isDead(target) ||
                     (GameObjectManager::isCharacter(target) && !keepKnockedOut &&
                      static_cast<Character*>(target)->isKnockedOut());
        }

        if (remove) {
            target->showHighlight(-1);
            CHudManager::displayOnMinimap(target, false, true);
            hitTargets.erase(it);
        } else {
            ++it;
        }
    }
}

void StoryManager::addHitTarget(LevelObject* object)
{
    hitTargets.push_back(object);
}
