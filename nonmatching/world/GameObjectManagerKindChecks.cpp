// Reconstructed from Miami retail assembly.
// Kind checks map LevelObject::s_type through switches that GCC converts
// into byte lookup tables. Switching on the object-type enum keeps forwprop
// from narrowing the switch to signed char.

class LevelObject;

enum ObjectType { OBJECT_TYPE_COUNT = 31, OBJECT_TYPE_FORCE_DWORD = 0x7fffffff };

class GameObjectList {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual LevelObject* RemoveAndDestroy(LevelObject* object);
};

class LevelObject {
public:
    static signed char s_type[];

    char unknown0[32];
    GameObjectList* objectList; // +32
    unsigned char metatype;     // +36
};

class GameObjectManager {
public:
    static bool isVehicle(const LevelObject* object);
    static bool isCharacter(const LevelObject* object);
    static bool isProjectile(const LevelObject* object);
    LevelObject* RemoveAndDestroy(LevelObject* object);
    void RemoveGameObjectOfType(int type);
};

bool GameObjectManager::isVehicle(const LevelObject* object)
{
    if (!object)
        return false;
    switch (static_cast<ObjectType>(LevelObject::s_type[object->metatype])) {
    case 2:
    case 3:
    case 4:
    case 5:
    case 6:
        return true;
    default:
        return false;
    }
}

bool GameObjectManager::isCharacter(const LevelObject* object)
{
    if (!object)
        return false;
    switch (static_cast<ObjectType>(LevelObject::s_type[object->metatype])) {
    case 1:
    case 8:
    case 11:
    case 25:
        return true;
    default:
        return false;
    }
}

bool GameObjectManager::isProjectile(const LevelObject* object)
{
    if (!object)
        return false;
    switch (static_cast<ObjectType>(LevelObject::s_type[object->metatype])) {
    case 18:
    case 19:
    case 20:
        return true;
    default:
        return false;
    }
}

LevelObject* GameObjectManager::RemoveAndDestroy(LevelObject* object)
{
    if (!object)
        return 0;
    RemoveGameObjectOfType(LevelObject::s_type[object->metatype]);
    return object->objectList->RemoveAndDestroy(object);
}
