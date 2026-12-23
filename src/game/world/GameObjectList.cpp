// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/GameObjectList.cpp and GameObjectList.h.
// See src/game/world/WCH-LICENSE.txt.
// Retail translation unit GameObjectList.cpp (file symbol 2070), merged from
// the former game-object-list* fragment units and mission-forwarders'
// IterationConditionName::IsRespected.
// Partial Miami ABI views only. Miami moves the LevelObject link fields to
// +8/+12/+32 and LevelObject::Update to primary vtable slot 40 (+160).

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

extern "C" int strcmp(const char* left, const char* right);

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

// Retail vtable _ZTV22IterationConditionName: one slot, IsRespected.
class IterationConditionName : public IterationCondition {
public:
    IterationConditionName(const char* name) : name(name) {}
    bool IsRespected(LevelObject& object, int context) const;

private:
    const char* name; // +4
};

// Miami primary vtable: slots 3/4 are the destructors (Clear and
// RemoveAndDestroy call slot 4, +16), slot 34 (+136) reports a placeholder
// that asks to be replaced, slot 40 (+160) is Update(int).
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
    virtual bool needsReplacement(); // +136
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void Update(int elapsed); // +160

    int GetMetatype();
    void SetName(const char* name);

    static signed char s_type[256];

    unsigned char unknown4[4];       // +4
    LevelObject* previous;           // +8
    LevelObject* next;               // +12
    unsigned char unknown16[12];     // +16
    const char* name;                // +28
    class GameObjectList* objectList; // +32
    unsigned char typeIndex;         // +36
};

class GameObjectManager {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void remove(LevelObject* object); // +12

    LevelObject* CreateGameObjectFromMetatype(int metatype);
    void Add(LevelObject* object, int list);

    static GameObjectManager* s_gom;
};

// Observed 12-byte list prefix. Retail vtable _ZTV14GameObjectList:
// D1, D0, Add, Remove, RemoveAndDestroy.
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
    LevelObject* GetGameObjectByName(const char* name, bool flag, bool replace) const;
    void ForEachIf(ForEachFunction& function, const IterationCondition& condition, bool flag) const;
    bool FillList(const IterationCondition& condition, int capacity, LevelObject** objects,
                  int& count, bool flag) const;

private:
    LevelObject* first; // +4
    LevelObject* last;  // +8
};

GameObjectList::GameObjectList()
{
    first = 0;
    last = 0;
}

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

LevelObject* GameObjectList::RemoveAndDestroy(LevelObject* object)
{
    LevelObject* next = Remove(object);
    delete object;
    return next;
}

LevelObject* GameObjectList::GetFirst() const
{
    return first;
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

GameObjectList::~GameObjectList()
{
    Clear();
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

LevelObject* GameObjectList::GetFirst(const IterationCondition& condition, bool flag,
                                      int* context) const
{
    if (!first)
        return 0;
    if (condition.IsRespected(*first, context ? *context : 0))
        return first;
    return GetNext(condition, first, flag, context);
}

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

void GameObjectList::ForEachIf(ForEachFunction& function, const IterationCondition& condition,
                               bool flag) const
{
    int context = 0;
    for (LevelObject* object = GetFirst(condition, flag); object;
         object = GetNext(condition, object, flag, &context))
        function.Apply(*object, context);
}

// Finds an object by name. On request, a placeholder (type 3) that asks to be
// replaced is swapped for a freshly created object of its metatype.
LevelObject* GameObjectList::GetGameObjectByName(const char* name, bool flag, bool replace) const
{
    LevelObject* object = GetFirst(IterationConditionName(name), flag, 0);
    if (replace && object && LevelObject::s_type[object->typeIndex] == 3
        && object->needsReplacement()) {
        int metatype = object->GetMetatype();
        GameObjectManager::s_gom->remove(object);
        object = GameObjectManager::s_gom->CreateGameObjectFromMetatype(metatype);
        object->SetName(name);
        GameObjectManager::s_gom->Add(object, 0);
    }
    return object;
}

bool IterationConditionName::IsRespected(LevelObject& object, int) const
{
    if (!object.name)
        return false;
    return strcmp(name, object.name) == 0;
}
