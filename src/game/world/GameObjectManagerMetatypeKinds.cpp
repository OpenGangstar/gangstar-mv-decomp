// Reconstructed from Miami retail assembly.
// Static metatype classification tables. The metatype ids are Miami data ids.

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

bool GameObjectManager::isCop(int metatype)
{
    switch (metatype) {
    case 59: case 60: case 61:
    case 90: case 91: case 92:
    case 168: case 169: case 170: case 171:
    case 190: case 191:
    case 196:
        return true;
    default:
        return false;
    }
}

bool GameObjectManager::isCritter(int metatype)
{
    switch (metatype) {
    case 4:
    case 118:
        return true;
    default:
        return false;
    }
}

bool GameObjectManager::isBoat(int metatype)
{
    switch (metatype) {
    case 58: case 59:
    case 96:
    case 184:
    case 193:
    case 253:
        return true;
    default:
        return false;
    }
}

bool GameObjectManager::isMoto(int metatype)
{
    switch (metatype) {
    case 66:
    case 75:
    case 137:
        return true;
    default:
        return false;
    }
}

bool GameObjectManager::isHelicopter(int metatype)
{
    switch (metatype) {
    case 62:
    case 129:
        return true;
    default:
        return false;
    }
}
