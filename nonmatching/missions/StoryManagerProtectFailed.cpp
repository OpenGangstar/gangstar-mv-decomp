// Reconstructed from Miami retail assembly (StoryManager.cpp, 0x2cde08).
// West Coast Hustle has no StoryManager; partial Miami ABI view only.
// Character/Vehicle field meanings are provisional.

class LevelObject;

// Miami LevelObject vtable slots used here.
struct LevelObjectDispatch {
    void* unknown0[13];
    bool (*isInState)(LevelObject*, int); // +52
    void* unknown56[79];
    bool (*canBeProtected)(LevelObject*); // +372
};

class LevelObject {
public:
    bool isEnabled() const;

    const LevelObjectDispatch* dispatch;
};

class Vehicle : public LevelObject {
public:
    unsigned char unknown4[0x124 - 0x4];
    bool unknown292; // +292
    unsigned char unknown293[0x385 - 0x125];
    bool unknown901; // +901
    unsigned char unknown902[0x3d4 - 0x386];
    float health;    // +980
};

class Character : public LevelObject {
public:
    unsigned char unknown4[0x584 - 0x4];
    unsigned int stateFlags; // +1412

    bool hasStateFlags(unsigned int mask) const { return (stateFlags & mask) == mask; }
};

class GameObjectManager {
public:
    static bool isVehicle(const LevelObject* object);
    static bool isCharacter(const LevelObject* object);
    static bool isBoat(LevelObject* object);
};

struct TargetEntry {
    LevelObject* object;
    int value;
};

class StoryManager {
public:
    bool protectFailed();
    void setFailureStringID(int id);

private:
    unsigned char unknown0[0x24];
    TargetEntry* protectStart;  // +36
    TargetEntry* protectFinish; // +40
};

bool StoryManager::protectFailed()
{
    for (TargetEntry* entry = protectStart; entry != protectFinish; ++entry) {
        LevelObject* object = entry->object;
        const bool vehicle = GameObjectManager::isVehicle(object);
        const bool character = GameObjectManager::isCharacter(object);
        if (character) {
            Character* character = static_cast<Character*>(object);
            if (character->hasStateFlags(0x4000) && !character->hasStateFlags(0x2000) &&
                !object->dispatch->canBeProtected(object)) {
                setFailureStringID(entry->value);
                return true;
            }
        }
        if (vehicle) {
            Vehicle* target = static_cast<Vehicle*>(object);
            if (target->unknown901 || (target->unknown292 && target->health <= 0.1f)) {
                setFailureStringID(entry->value);
                return true;
            }
        }
        if ((GameObjectManager::isBoat(object) && object->dispatch->isInState(object, 149)) ||
            !object->isEnabled()) {
            setFailureStringID(entry->value);
            return true;
        }
    }
    return false;
}
