// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/GameObjectList.cpp:41 and :125. See src/game/world/WCH-LICENSE.txt.
// Separate unit: the linked verifier binds InsertAfter and GetNext as external
// calls, and Miami keeps both out of line.

// Partial Miami view: only the list link fields are used.
class LevelObject {
public:
    unsigned char unknown0[12];
    LevelObject* next;               // +12 (unused here)
    unsigned char unknown16[16];     // +16
    class GameObjectList* objectList; // +32
};

// Observed condition slot 0.
class IterationCondition {
public:
    virtual bool IsRespected(LevelObject& object, int context) const = 0;
};

class GameObjectList {
public:
    virtual ~GameObjectList();
    virtual void Add(LevelObject* object, bool flag);
    void InsertAfter(LevelObject* object, LevelObject* previous);
    LevelObject* GetNext(const IterationCondition& condition, const LevelObject* object,
                         bool flag, int* context = 0) const;
    LevelObject* GetFirst(const IterationCondition& condition, bool flag, int* context = 0) const;

private:
    LevelObject* first; // +4
    LevelObject* last;  // +8
};

void GameObjectList::Add(LevelObject* object, bool)
{
    if (first)
        InsertAfter(object, last);
    else {
        first = object;
        last = object;
        object->objectList = this;
    }
}

LevelObject* GameObjectList::GetFirst(const IterationCondition& condition, bool flag,
                                      int* context) const
{
    if (!first)
        return 0;
    if (condition.IsRespected(*first, context ? *context : 0))
        return first;
    return GetNext(condition, first, flag, context);
}
