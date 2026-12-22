// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/GameObjectList.cpp. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view: vptr, head +4, count +8.

class LevelObject;

class GameObjectList {
public:
    GameObjectList();
    virtual void slot0();
    virtual ~GameObjectList();
    void Clear();

private:
    LevelObject* head; // +4
    int count;         // +8
};

GameObjectList::GameObjectList()
{
    head = 0;
    count = 0;
}

GameObjectList::~GameObjectList()
{
    Clear();
}
