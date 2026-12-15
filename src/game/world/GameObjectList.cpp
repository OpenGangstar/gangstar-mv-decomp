// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/GameObjectList.cpp:20 and GameObjectList.h:28.
// See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI views only. Miami moves the LevelObject link fields to
// +8/+12/+32 and LevelObject::Update to primary vtable slot 40 (+160).

class LevelObject;

// Observed callback slot 0. Apply is the WCH descriptive name.
class ForEachFunction {
public:
    virtual void Apply(LevelObject& object, int context) = 0;
};

// Observed condition slot 0.
class IterationCondition {
public:
    virtual bool IsRespected(LevelObject& object, int context) const = 0;
};

// Miami primary vtable: slots 3/4 are the destructors (Clear and
// RemoveAndDestroy call slot 4, +16), slot 40 (+160) is Update(int).
// Unnamed slots are placeholders for methods not used here.
class LevelObject {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual ~LevelObject();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void Update(int elapsed); // +160

    unsigned char unknown4[4];       // +4
    LevelObject* previous;           // +8
    LevelObject* next;               // +12
    unsigned char unknown16[16];     // +16
    class GameObjectList* objectList; // +32
};

// Observed 12-byte list prefix and primary virtual slots (Remove is +12).
class GameObjectList {
public:
    GameObjectList();
    virtual ~GameObjectList();
    virtual void Add(LevelObject* object, bool flag);
    virtual LevelObject* Remove(LevelObject* object);
    virtual LevelObject* RemoveAndDestroy(LevelObject* object);
    int Size() const;
    void InsertAfter(LevelObject* object, LevelObject* previous);
    LevelObject* GetFirst() const;
    void Clear();
    void UpdateGameObjects(int elapsed, bool skip);
    void ForEach(ForEachFunction& function, bool flag) const;
    LevelObject* GetNext(const IterationCondition& condition, const LevelObject* object,
                         bool flag, int* context = 0) const;
    LevelObject* GetFirst(const IterationCondition& condition, bool flag, int* context = 0) const;
    void ForEachIf(ForEachFunction& function, const IterationCondition& condition, bool flag) const;

private:
    LevelObject* first; // +4
    LevelObject* last;  // +8
};

int GameObjectList::Size() const
{
    int count = 0;
    for (LevelObject* object = first; object; object = object->next)
        ++count;
    return count;
}

void GameObjectList::InsertAfter(LevelObject* object, LevelObject* previous)
{
    if (previous->next) {
        previous->next->previous = object;
        object->next = previous->next;
    }
    previous->next = object;
    object->previous = previous;
    if (last == previous)
        last = object;
    object->objectList = this;
}

LevelObject* GameObjectList::Remove(LevelObject* object)
{
    LevelObject* next = object->next;
    if (object->previous)
        object->previous->next = object->next;
    if (first == object)
        first = object->next;
    if (object->next)
        object->next->previous = object->previous;
    if (last == object)
        last = object->previous;
    object->previous = 0;
    object->next = 0;
    object->objectList = 0;
    return next;
}

LevelObject* GameObjectList::RemoveAndDestroy(LevelObject* object)
{
    LevelObject* next = Remove(object);
    delete object;
    return next;
}

void GameObjectList::Clear()
{
    LevelObject* object = GetFirst();
    while (object) {
        LevelObject* next = object->next;
        delete object;
        object = next;
    }
    first = 0;
    last = 0;
}

void GameObjectList::UpdateGameObjects(int elapsed, bool skip)
{
    LevelObject* object = GetFirst();
    while (object) {
        LevelObject* next = object->next;
        if (!skip)
            object->Update(elapsed);
        object = next;
    }
}

void GameObjectList::ForEach(ForEachFunction& function, bool) const
{
    for (LevelObject* object = GetFirst(); object; object = object->next)
        function.Apply(*object, 0);
}

LevelObject* GameObjectList::GetNext(const IterationCondition& condition,
                                     const LevelObject* object, bool, int* context) const
{
    LevelObject* next = object->next;
    while (next) {
        if (condition.IsRespected(*next, context ? *context : 0))
            break;
        next = next->next;
    }
    return next;
}
