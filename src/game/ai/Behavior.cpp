// Behavior.cpp: one source for the retail translation unit Behavior.cpp (STT_FILE #4542),
// verified in got-tools per-TU mode (miami_tu_v1). It merges the former per-function units
// BehaviorChild.cpp, BehaviorChildOps.cpp, BehaviorResolve.cpp and BehaviorCallbacks.cpp, and
// misc-2's Behavior destructors.
//
// Reconstructed from Miami retail assembly (no WCH counterpart).
// A Behavior has enter/exit predicates (+0x04/+0x08), two child lists (counts at
// +0x0c/+0x10, arrays at +0x14/+0x18), enter/update/exit scripts (+0x1c..+0x24) resolved
// from the script ids at +0x30..+0x38, and a parent behavior id/pointer at +0x28/+0x2c.
// A copy of the record's name is kept at +0x3c. The parent receives every callback through the virtual interface (slots canEnter,
// canExit, enter, update, exit, then the destructor). Field names are provisional.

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

extern "C" void* memcpy(void* destination, const void* source, unsigned int size);
extern "C" void* memset(void* destination, int value, unsigned int size);
extern "C" char* strcpy(char* destination, const char* source);

void* CustomAlloc(unsigned int size, const char* file, int line, int category);

inline void* operator new(unsigned int size, const char* file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

inline void* operator new[](unsigned int size, const char* file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}
}
void* GlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT hint);

namespace glitch {
namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator {
public:
    SAllocator() {}
    SAllocator(const SAllocator&) {}
    ~SAllocator() {}
    unsigned int max_size() const { return 0xffffffffu / sizeof(T); }
    T* allocate(unsigned int count, const void* = 0)
    {
        return static_cast<T*>(GlitchAlloc(count * sizeof(T), Hint));
    }
};
}
}

namespace std {
void __stl_throw_length_error(const char* message) __attribute__((noreturn));
}

namespace stlp_priv {
// STLport's allocator proxy: an allocator with the pointer stored behind it.
template <class Value, class T, class Allocator> class _STLP_alloc_proxy : public Allocator {
public:
    _STLP_alloc_proxy(const Allocator& allocator, Value value) : Allocator(allocator), _M_data(value) {}
    T* allocate(unsigned int count, unsigned int& allocated)
    {
        allocated = count;
        return Allocator::allocate(count);
    }

    Value _M_data;
};

// STLport's string storage with its 16-byte short buffer.
template <class C, class Allocator> class _String_base {
protected:
    enum { _DEFAULT_SIZE = 16 };

    _String_base(const Allocator& allocator, unsigned int count)
        : _M_finish(_M_buffers._M_static_buf),
          _M_end_of_storage(allocator, _M_buffers._M_static_buf + _DEFAULT_SIZE)
    {
        _M_allocate_block(count);
    }
    unsigned int max_size() const { return _M_end_of_storage.max_size() - 1; }
    void _M_allocate_block(unsigned int count);
    void _M_throw_length_error() const { std::__stl_throw_length_error("basic_string"); }

    union {
        C* _M_dynamic_buf;
        C _M_static_buf[_DEFAULT_SIZE];
    } _M_buffers;
    C* _M_finish;                                                 // +0x10
    _STLP_alloc_proxy<C*, C, Allocator> _M_end_of_storage;        // +0x14
};

template <class C, class Allocator>
void _String_base<C, Allocator>::_M_allocate_block(unsigned int count)
{
    if (count <= max_size() + 1 && count > 0) {
        if (count > _DEFAULT_SIZE) {
            _M_buffers._M_dynamic_buf = _M_end_of_storage.allocate(count, count);
            _M_finish = _M_buffers._M_dynamic_buf;
            _M_end_of_storage._M_data = _M_finish + count;
        }
    } else {
        _M_throw_length_error();
    }
}
}

namespace std {
template <class T> class char_traits;

template <class C, class Traits, class Allocator>
class basic_string : protected stlp_priv::_String_base<C, Allocator> {
    typedef stlp_priv::_String_base<C, Allocator> Base;

public:
    basic_string() : Base(Allocator(), Base::_DEFAULT_SIZE) { *this->_M_finish = 0; }
    ~basic_string();
};
}

#define BEHAVIOR_SOURCE "..\\..\\..\\project_vs2008/..\\sources\\Game\\AI\\Behavior.cpp"

class LevelObject;
class Behavior;

// Behavior records as read from Behaviors_pyarray.bin.
namespace Data {
struct BehaviorChild {
    void* vtable;
    int behaviorId;             // +0x04
    unsigned int predicateSize; // +0x08
    int* predicate;             // +0x0c
    int scriptId;               // +0x10
    int list;                   // +0x14
};

struct Behavior {
    void* vtable;
    int parentId;                    // +0x04
    unsigned int nameLength;         // +0x08
    char* name;                      // +0x0c
    unsigned int childCount;         // +0x10
    BehaviorChild* children;         // +0x14
    int unknown18;
    unsigned int enterPredicateSize; // +0x1c
    int* enterPredicate;             // +0x20
    unsigned int exitPredicateSize;  // +0x24
    int* exitPredicate;              // +0x28
    int enterScriptId;               // +0x2c
    int exitScriptId;                // +0x30
    int updateScriptId;              // +0x34
};
}

class Script {
public:
    enum eState { STATE_0 = 0, STATE_2 = 2 };
    enum eType { TYPE_0 = 0, TYPE_1 = 1 };
    void reset(eState state);
    void update(int elapsed);

    unsigned char unknown00[0x14];
    LevelObject* owner;     // +0x14
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    Script* getScript(int id, Script::eType type) const;
};

class BehaviorManager {
public:
    static BehaviorManager* getInstance();
    Behavior* getBehavior(int index) const;
};

class Predicate {
public:
    static bool evaluate(int*& program, const LevelObject* object, bool flag);
};

class Behavior {
public:
    class Child {
    public:
        Child();
        ~Child();
        void applyTransition(LevelObject* object) const;

        int behaviorId;         // +0x00
        int scriptId;           // +0x04
        Behavior* behavior;     // +0x08
        int* predicate;         // +0x0c
        Script* transition;     // +0x10
    };

    Behavior(const Data::Behavior& data);
    virtual bool canEnter(const LevelObject* object) const;
    virtual bool canExit(const LevelObject* object) const;
    virtual void enter(LevelObject* object) const;
    virtual void update(LevelObject* object, int elapsed) const;
    virtual void exit(LevelObject* object) const;
    virtual ~Behavior();

    const Child* resolveChild(const LevelObject* object, int list) const;
    void resolveScripts();
    void resolveChildren();

private:
    int* enterPredicate;        // +0x04
    int* exitPredicate;         // +0x08
    int childCount[2];          // +0x0c
    Child** children[2];        // +0x14
    Script* enterScript;        // +0x1c
    Script* updateScript;       // +0x20
    Script* exitScript;         // +0x24
    int parentId;               // +0x28
    Behavior* parent;           // +0x2c
    int enterScriptId;          // +0x30
    int updateScriptId;         // +0x34
    int exitScriptId;           // +0x38
    char* name;                 // +0x3c
};

Behavior::Child::Child()
{
    behaviorId = -1;
    scriptId = -1;
    behavior = 0;
    predicate = 0;
    transition = 0;
}

// A predicate whose first word is zero is empty and not copied.
Behavior::Behavior(const Data::Behavior& data)
    : enterPredicate(0), exitPredicate(0), enterScript(0), updateScript(0), exitScript(0),
      parentId(-1), parent(0)
{
    if (data.enterPredicateSize && data.enterPredicate[0]) {
        enterPredicate = new (BEHAVIOR_SOURCE, 36, 2) int[data.enterPredicateSize];
        memcpy(enterPredicate, data.enterPredicate, data.enterPredicateSize * sizeof(int));
    }
    if (data.exitPredicateSize && data.exitPredicate[0]) {
        exitPredicate = new (BEHAVIOR_SOURCE, 41, 2) int[data.exitPredicateSize];
        memcpy(exitPredicate, data.exitPredicate, data.exitPredicateSize * sizeof(int));
    }

    memset(childCount, 0, sizeof(childCount));
    for (int i = 0; i < data.childCount; ++i) {
        if (data.children[i].behaviorId != -1)
            ++childCount[data.children[i].list];
    }
    int filled[2];
    memset(children, 0, sizeof(children));
    memset(filled, 0, sizeof(filled));
    for (int list = 0; list < 2; ++list) {
        if (childCount[list])
            children[list] = new (BEHAVIOR_SOURCE, 66, 2) Child*[childCount[list]];
    }
    for (int i = 0; i < data.childCount; ++i) {
        if (data.children[i].behaviorId != -1) {
            Child* child = new (BEHAVIOR_SOURCE, 73, 1) Child();
            children[data.children[i].list][filled[data.children[i].list]++] = child;
            child->behaviorId = data.children[i].behaviorId;
            child->scriptId = data.children[i].scriptId;
            if (data.children[i].predicateSize && data.children[i].predicate[0]) {
                child->predicate = new (BEHAVIOR_SOURCE, 80, 2) int[data.children[i].predicateSize];
                memcpy(child->predicate, data.children[i].predicate, data.children[i].predicateSize * sizeof(int));
            }
        }
    }

    enterScriptId = data.enterScriptId;
    updateScriptId = data.updateScriptId;
    exitScriptId = data.exitScriptId;
    parentId = data.parentId;
    if (data.nameLength) {
        name = new (BEHAVIOR_SOURCE, 94, 2) char[data.nameLength + 1];
        strcpy(name, data.name);
        name[data.nameLength] = 0;
    }
}

const Behavior::Child* Behavior::resolveChild(const LevelObject* object, int list) const
{
    for (int i = 0; i < childCount[list]; ++i) {
        int* program = children[list][i]->predicate;
        if ((!program || Predicate::evaluate(program, object, false)) &&
            children[list][i]->behavior->canEnter(object))
            return children[list][i];
    }
    return parent ? parent->resolveChild(object, list) : 0;
}

bool Behavior::canExit(const LevelObject* object) const
{
    int* program = exitPredicate;
    if (program && !Predicate::evaluate(program, object, false))
        return false;
    if (parent)
        return parent->canExit(object);
    return true;
}

bool Behavior::canEnter(const LevelObject* object) const
{
    int* program = enterPredicate;
    if (program && !Predicate::evaluate(program, object, false))
        return false;
    if (parent)
        return parent->canEnter(object);
    return true;
}

void Behavior::exit(LevelObject* object) const
{
    if (exitScript) {
        exitScript->reset(Script::STATE_2);
        exitScript->owner = object;
        exitScript->update(0);
        exitScript->reset(Script::STATE_0);
    }
    if (parent)
        parent->exit(object);
}

void Behavior::update(LevelObject* object, int elapsed) const
{
    if (updateScript) {
        updateScript->reset(Script::STATE_2);
        updateScript->owner = object;
        updateScript->update(elapsed);
        updateScript->reset(Script::STATE_0);
    }
    if (parent)
        parent->update(object, elapsed);
}

void Behavior::enter(LevelObject* object) const
{
    if (enterScript) {
        enterScript->reset(Script::STATE_2);
        enterScript->owner = object;
        enterScript->update(0);
        enterScript->reset(Script::STATE_0);
    }
    if (parent)
        parent->enter(object);
}

void Behavior::Child::applyTransition(LevelObject* object) const
{
    if (transition) {
        transition->reset(Script::STATE_2);
        transition->owner = object;
        transition->update(0);
        transition->reset(Script::STATE_0);
    }
}

void Behavior::resolveScripts()
{
    ScriptManager* manager = ScriptManager::getInstance();
    if (enterScriptId != -1)
        enterScript = manager->getScript(enterScriptId, Script::TYPE_1);
    if (updateScriptId != -1)
        updateScript = manager->getScript(updateScriptId, Script::TYPE_1);
    if (exitScriptId != -1)
        exitScript = manager->getScript(exitScriptId, Script::TYPE_1);
    for (int list = 0; list < 2; ++list) {
        for (int i = 0; i < childCount[list]; ++i) {
            Child* child = children[list][i];
            if (child->scriptId != -1)
                child->transition = manager->getScript(child->scriptId, Script::TYPE_1);
        }
    }
}

void Behavior::resolveChildren()
{
    BehaviorManager* manager = BehaviorManager::getInstance();
    for (int list = 0; list < 2; ++list) {
        for (int i = 0; i < childCount[list]; ++i) {
            Child* child = children[list][i];
            child->behavior = manager->getBehavior(child->behaviorId);
        }
    }
    if (parentId != -1)
        parent = manager->getBehavior(parentId);
}

Behavior::Child::~Child()
{
    if (predicate)
        delete[] predicate;
    predicate = 0;
}

Behavior::~Behavior()
{
    for (int list = 0; list < 2; list++) {
        for (int i = 0; i < childCount[list]; i++) {
            Child*& child = children[list][i];
            delete child;
            child = 0;
        }
        delete[] children[list];
        children[list] = 0;
    }
    delete[] enterPredicate;
    enterPredicate = 0;
    delete[] exitPredicate;
    exitPredicate = 0;
}

// Debug filters, compared with behavior names elsewhere.
std::basic_string<char, std::char_traits<char>,
                  glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> > gDebugPlayerBehavior;
std::basic_string<char, std::char_traits<char>,
                  glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> > gDebugNPCBehavior;
