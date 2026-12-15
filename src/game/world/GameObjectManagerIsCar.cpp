// Reconstructed from Miami retail assembly.
// Separate unit: the linked verifier binds the object wrappers as external calls.

class LevelObject {
public:
    int GetMetatype();
    int GetMetatype() const;
};

class Character : public LevelObject {
};

class GameObjectManager {
public:
    static bool isCop(int metatype);
    static bool isCritter(int metatype);
    static bool isBoat(int metatype);
    static bool isMoto(int metatype);
    static bool isHelicopter(int metatype);
    static bool isVehicle(const LevelObject* object);
    static bool isHelicopter(LevelObject* object);
    static bool isMoto(LevelObject* object);
    static bool isBoat(LevelObject* object);
    static bool isCar(LevelObject* object);
    static bool isCritter(LevelObject* object);
    static bool isCop(LevelObject* object);
    static bool isCop(const Character* character);
};

bool GameObjectManager::isCar(LevelObject* object)
{
    if (!isVehicle(object))
        return false;
    return !isMoto(object) && !isBoat(object) && !isHelicopter(object);
}
