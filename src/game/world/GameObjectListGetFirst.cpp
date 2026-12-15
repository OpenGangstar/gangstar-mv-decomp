// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/GameObjectList.cpp:71. See src/game/world/WCH-LICENSE.txt.
// Kept in its own unit so the out-of-line Miami calls are not inlined.
class LevelObject;

class GameObjectList {
public:
    LevelObject* GetFirst() const;

private:
    void* vtable;       // +0
    LevelObject* first; // +4
    LevelObject* last;  // +8
};

LevelObject* GameObjectList::GetFirst() const
{
    return first;
}
