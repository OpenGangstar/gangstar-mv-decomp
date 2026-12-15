// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/GameObjectManager.cpp:99. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI views only. Miami keeps the type-count pointer at +0x414
// and the three lists at +0x418/+0x424/+0x430 (list0, list2, list1).

class LevelObject;

class GameObjectList {
public:
    virtual ~GameObjectList();
    virtual void Add(LevelObject* object, bool flag);
    virtual LevelObject* Remove(LevelObject* object);
    LevelObject* GetFirst() const;
    LevelObject* GetGameObjectByName(const char* name, bool flag, bool respawnDead) const;

private:
    LevelObject* first; // +4
    LevelObject* last;  // +8
};

class LevelObject {
public:
    unsigned char unknown0[32];
    GameObjectList* objectList; // +32
};

class GameObjectManager {
public:
    void AddGameObjectOfType(int type);
    void RemoveGameObjectOfType(int type);
    LevelObject* Remove(LevelObject* object);
    GameObjectList* getObjectList(int list);
    LevelObject* GetFirst(int list);
    void Add(LevelObject* object, int list);
    LevelObject* GetGameObjectByName(const char* name, bool respawnDead) const;

private:
    unsigned char unknown0[0x414];
    int* typeCounts;      // +0x414
    GameObjectList list0; // +0x418
    GameObjectList list2; // +0x424
    GameObjectList list1; // +0x430
};

void GameObjectManager::AddGameObjectOfType(int type)
{
    ++typeCounts[type];
}

void GameObjectManager::RemoveGameObjectOfType(int type)
{
    --typeCounts[type];
}

LevelObject* GameObjectManager::Remove(LevelObject* object)
{
    // Miami adds a null check that WCH lacks.
    if (object->objectList)
        return object->objectList->Remove(object);
    return 0;
}

GameObjectList* GameObjectManager::getObjectList(int list)
{
    if (list == 0)
        return &list0;
    if (list == 2)
        return &list2;
    return &list1;
}

LevelObject* GameObjectManager::GetFirst(int list)
{
    switch (list) {
    case 0: return list0.GetFirst();
    case 1: return list1.GetFirst();
    default: return list2.GetFirst();
    }
}

void GameObjectManager::Add(LevelObject* object, int list)
{
    switch (list) {
    case 0: list0.Add(object, false); break;
    case 1: list1.Add(object, false); break;
    default: list2.Add(object, false); break;
    }
}

LevelObject* GameObjectManager::GetGameObjectByName(const char* name, bool respawnDead) const
{
    LevelObject* object = list0.GetGameObjectByName(name, true, respawnDead);
    if (object)
        return object;
    object = list2.GetGameObjectByName(name, true, respawnDead);
    if (object)
        return object;
    return list1.GetGameObjectByName(name, true, respawnDead);
}
