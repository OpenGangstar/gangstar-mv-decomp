// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/GameObjectManager.cpp:503. See src/game/world/WCH-LICENSE.txt.

class LevelObject;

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
    LevelObject* RemoveAndDestroy(LevelObject* object);
    void RemoveGameObjectOfType(int type);
};

LevelObject* GameObjectManager::RemoveAndDestroy(LevelObject* object)
{
    if (!object)
        return 0;
    RemoveGameObjectOfType(LevelObject::s_type[object->metatype]);
    return object->objectList->RemoveAndDestroy(object);
}
