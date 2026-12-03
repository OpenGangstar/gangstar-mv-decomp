// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/GameObjectList.cpp and GameObjectList.h.
// MIT notice retained in src/game/rendering/WCH-LICENSE.txt.
// This declaration covers only the methods used by FillList.
class IterationCondition;
class LevelObject;

class GameObjectList {
public:
    LevelObject* GetFirst(const IterationCondition& condition, bool flag, int* context) const;
    LevelObject* GetNext(const IterationCondition& condition, const LevelObject* object,
                         bool flag, int* context) const;
    bool FillList(const IterationCondition& condition, int capacity, LevelObject** objects,
                  int& count, bool flag) const;
};

bool GameObjectList::FillList(const IterationCondition& condition, int capacity,
                              LevelObject** objects, int& count, bool flag) const
{
    count = 0;
    // Miami passes the same context word to both iterator calls without a prior store.
    int context;
    for (LevelObject* object = GetFirst(condition, flag, &context); object;
         object = GetNext(condition, object, flag, &context)) {
        if (count == capacity)
            return false;
        if (objects)
            objects[count] = object;
        ++count;
    }
    return true;
}
