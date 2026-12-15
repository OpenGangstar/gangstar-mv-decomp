// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/GameObjectList.cpp:132. See src/game/world/WCH-LICENSE.txt.
// Separate unit: the linked verifier binds GetFirst and GetNext as external calls.
class LevelObject;
class IterationCondition;

// Observed callback slot 0. Apply is the WCH descriptive name.
class ForEachFunction {
public:
    virtual void Apply(LevelObject& object, int context) = 0;
};

class GameObjectList {
public:
    LevelObject* GetNext(const IterationCondition& condition, const LevelObject* object,
                         bool flag, int* context = 0) const;
    LevelObject* GetFirst(const IterationCondition& condition, bool flag, int* context = 0) const;
    void ForEachIf(ForEachFunction& function, const IterationCondition& condition, bool flag) const;
};

void GameObjectList::ForEachIf(ForEachFunction& function, const IterationCondition& condition,
                               bool flag) const
{
    int context = 0;
    for (LevelObject* object = GetFirst(condition, flag); object;
         object = GetNext(condition, object, flag, &context))
        function.Apply(*object, context);
}
