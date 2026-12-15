// Reconstructed from Miami retail assembly.
// Null-safe object wrappers over the static metatype classifications.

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

bool GameObjectManager::isHelicopter(LevelObject* object)
{
    return object && isHelicopter(object->GetMetatype());
}

bool GameObjectManager::isMoto(LevelObject* object)
{
    return object && isMoto(object->GetMetatype());
}

bool GameObjectManager::isBoat(LevelObject* object)
{
    return object && isBoat(object->GetMetatype());
}

bool GameObjectManager::isCritter(LevelObject* object)
{
    return object && isCritter(object->GetMetatype());
}

bool GameObjectManager::isCop(LevelObject* object)
{
    return object && isCop(object->GetMetatype());
}

bool GameObjectManager::isCop(const Character* character)
{
    return character && isCop(character->GetMetatype());
}
