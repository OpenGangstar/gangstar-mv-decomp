// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/SceneNodeManager.cpp:11, :70, :176-187, :223, :358 and
// :378-403. See src/game/world/WCH-LICENSE.txt. The pool index is a
// modified, restricted adaptation of the licensed STLport _tree.h
// (_M_find and clear) as in WCH:
//
// Copyright (c) 1994 Hewlett-Packard Company
// Copyright (c) 1996,1997 Silicon Graphics Computer Systems, Inc.
// Copyright (c) 1997 Moscow Center for SPARC Technology
// Copyright (c) 1999 Boris Fomitchev
//
// This material is provided "as is", with absolutely no warranty expressed
// or implied. Any use is at your own risk.
//
// Permission to use or copy this software for any purpose is hereby granted
// without fee, provided the above notices are retained on all copies.
// Permission to modify the code and to distribute modified code is granted,
// provided the above notices are retained, and a notice that the code was
// modified is included with the above copyright notice.
//
// Modified: only the observed Miami tree header, node count, lookup and
// clear path are modelled.
//
// Translation unit Game/World/SceneNodeManager.cpp (SceneNodeManager.cpp#2690),
// in retail address order. Partial Miami ABI views only: the pool index
// sits at +0, the pool vector at +24, the CRC table at +36, the update
// timer at +0x424 and its interval at +0x428. Pool::extend is
// retail WEAK with no matched caller here, so it is kept_weak (emitted with
// the used attribute). getPoolID(const char*) and
// its file-system views come from the retired bespoke-profile unit
// scene-node-manager-get-pool-id (WCH SceneNodeManager.cpp:228-234); it
// needs -fstack-protector, which the other functions tolerate. Pool::extend
// and Node::setupUnmanaged are header-inline; extend keeps the nodes in use at
// the end of the vector. getInstance's function-local singleton follows
// glitch::ps::vHalf (from the particle headers) in the TU's .bss.

namespace glitch {
namespace scene {
class ISceneNode {
public:
    virtual void unknownSceneNodeSlot0();
    virtual void unknownSceneNodeSlot1();
    virtual void unknownSceneNodeSlot2();
    virtual void unknownSceneNodeSlot3();
    virtual void unknownSceneNodeSlot4();
    virtual void unknownSceneNodeSlot5();
    virtual void unknownSceneNodeSlot6();
    virtual void unknownSceneNodeSlot7();
    virtual void unknownSceneNodeSlot8();
    virtual void unknownSceneNodeSlot9();
    virtual void unknownSceneNodeSlot10();
    virtual void unknownSceneNodeSlot11();
    virtual void unknownSceneNodeSlot12();
    virtual void unknownSceneNodeSlot13();
    virtual void unknownSceneNodeSlot14();
    virtual void unknownSceneNodeSlot15();
    virtual void unknownSceneNodeSlot16();
    virtual void unknownSceneNodeSlot17();
    virtual void setVisible(bool visible);     // slot 18 (+72)
    virtual void unknownSceneNodeSlot19();
    virtual void unknownSceneNodeSlot20();
    virtual void unknownSceneNodeSlot21();
    virtual void unknownSceneNodeSlot22();
    virtual void addChild(ISceneNode* child);  // slot 23 (+92)
    virtual void unknownSceneNodeSlot24();
    virtual void unknownSceneNodeSlot25();
    virtual void remove();                     // slot 26 (+104)
    virtual void unknownSceneNodeSlot27();
    virtual void unknownSceneNodeSlot28();
    virtual void unknownSceneNodeSlot29();
    virtual void unknownSceneNodeSlot30();
    virtual void unknownSceneNodeSlot31();
    virtual void unknownSceneNodeSlot32();
    virtual void unknownSceneNodeSlot33();
    virtual void unknownSceneNodeSlot34();
    virtual void unknownSceneNodeSlot35();
    virtual void unknownSceneNodeSlot36();
    virtual void unknownSceneNodeSlot37();
    virtual void unknownSceneNodeSlot38();
    virtual void unknownSceneNodeSlot39();
    virtual void unknownSceneNodeSlot40();
    virtual void unknownSceneNodeSlot41();
    virtual void unknownSceneNodeSlot42();
    virtual void unknownSceneNodeSlot43();
    virtual void unknownSceneNodeSlot44();
    virtual void unknownSceneNodeSlot45();
    virtual void unknownSceneNodeSlot46();
    virtual void unknownSceneNodeSlot47();
    virtual void unknownSceneNodeSlot48();
    virtual void unknownSceneNodeSlot49();
    virtual void* getGameData();               // slot 50 (+200)
};

struct ISceneManager {
    void* vtable;
    ISceneNode* root;  // +4
};
} // namespace scene
} // namespace glitch

extern "C" void* memset(void* destination, int value, unsigned int size);
extern "C" {
void* memmove(void* destination, const void* source, unsigned int size);
unsigned int strlen(const char* text);
char* strcpy(char* destination, const char* source);
}
void* CustomAlloc(unsigned int size, const char* file, int line, int hint);
void* CustomAlloc(unsigned int size);
inline void* operator new(unsigned int size, const char* file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
} // namespace core
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
} // namespace ps
namespace video {
class IVideoDriver;
}
namespace collada {
class CColladaFactory;

class CColladaDatabase {
public:
    CColladaDatabase() : file(0), factory(&DefaultFactory) {}
    CColladaDatabase(const char* fileName, CColladaFactory* factory);
    ~CColladaDatabase();
    CColladaDatabase& operator=(const CColladaDatabase& other);
    scene::ISceneNode* constructScene(video::IVideoDriver* driver, bool unknown) const;
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* fileName,
                                             CColladaFactory* factory);

    static CColladaFactory DefaultFactory;

private:
    void* file;               // +0
    CColladaFactory* factory; // +4
};
} // namespace collada
} // namespace glitch

glitch::video::IVideoDriver* GetVideoDriver();

#define SCENE_NODE_MANAGER_FILE \
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\World\\SceneNodeManager.cpp"

void dropAllInOne(glitch::scene::ISceneNode* node);
glitch::scene::ISceneNode* grabAllInOne(const char* fileName);

void GlitchFree(void* allocation);

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { DefaultMemoryHint = 0 };
}

namespace core {
template<class T, memory::E_MEMORY_HINT Hint>
class SAllocator {};
}

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();

    void grab() const { ++referenceCount; }
    bool drop() const;

private:
    mutable int referenceCount;
};
}

// Narrow STLport view for the string specialization in the Miami library.
namespace std {
template<class T> struct char_traits;
template<class T, class Traits, class Allocator> class basic_string;

template<class Allocator>
class basic_string<char, char_traits<char>, Allocator> {
public:
    basic_string(const char* source, const Allocator& allocator = Allocator());

    ~basic_string()
    {
        if (storageLimit != storage.local + sizeof(storage.local))
            deallocate(storage.heap);
    }

    static void deallocate(void* block)
    {
        if (block)
            GlitchFree(block);
    }

    const char* c_str() const
    {
        return storageLimit == storage.local + sizeof(storage.local)
            ? storage.local : storage.heap;
    }

private:
    union {
        char local[16];
        char* heap;
    } storage;
    char* finish;
    char* storageLimit;
};
}

namespace glitch {
namespace io {
class IReadFile;
class IWriteFile;
typedef std::basic_string<char, std::char_traits<char>,
    core::SAllocator<char, memory::DefaultMemoryHint> > FilePath;

class IFileSystem : public IReferenceCounted {
public:
    virtual IReadFile* createAndOpenFile(const char*) = 0;
    virtual IReadFile* createMemoryReadFile(void*, int, const char*, bool) = 0;
    virtual IWriteFile* createAndWriteFile(const char*, bool) = 0;
    virtual bool addZipFileArchive(const char*, bool, bool) = 0;
    virtual bool addFolderFileArchive(const char*, bool, bool) = 0;
    virtual bool addPakFileArchive(const char*, bool, bool) = 0;
    virtual void addObfuscationFileMap(const char*, unsigned char, FilePath) = 0;
    virtual bool removeFileArchive(const char*) = 0;
    virtual const char* getWorkingDirectory() = 0;
    virtual bool changeWorkingDirectoryTo(const char*) = 0;
    virtual FilePath getAbsolutePath(const FilePath&) const = 0;
};
}

namespace {
class FileSystemReference {
public:
    explicit FileSystemReference(io::IFileSystem* fileSystem) : pointer(fileSystem)
    {
        if (pointer)
            pointer->grab();
    }

    ~FileSystemReference()
    {
        if (pointer)
            pointer->drop();
    }

    io::IFileSystem* operator->() const { return pointer; }

private:
    FileSystemReference(const FileSystemReference&);
    FileSystemReference& operator=(const FileSystemReference&);
    io::IFileSystem* pointer;
};
}
} // namespace glitch

void CustomFree(void* pointer, int hint);

namespace std {
struct __true_type {};
template <class T> struct less {
    bool operator()(const T& a, const T& b) const { return a < b; }
};
template <class First, class Second> struct pair {
    pair(const First& a, const Second& b) : first(a), second(b) {}
    First first;
    Second second;
};
template <class T> class allocator;

template <class T, class Allocator>
class vector {
public:
    vector() : _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    ~vector()
    {
        if (_M_start)
            CustomFree(_M_start, 0);
    }
    unsigned int size() const { return _M_finish - _M_start; }
    T& operator[](unsigned int i) { return _M_start[i]; }
    T* begin() { return _M_start; }
    T* end() { return _M_finish; }
    bool empty() const { return _M_finish == _M_start; }
    void clear() { erase(begin(), end()); }
    void pop_back() { --_M_finish; }
    T* erase(T* first, T* last)
    {
        if (first != last)
            _M_finish = first;
        return first;
    }
    void resize(unsigned int newSize, const T& value);
    void push_back(const T& value)
    {
        if (_M_finish != _M_end_of_storage) {
            *_M_finish = value;
            ++_M_finish;
        } else {
            _M_insert_overflow(_M_finish, value, __true_type(), 1, true);
        }
    }
    void _M_insert_overflow(T* position, const T& value, const __true_type& trivial,
                            unsigned int count, bool atEnd);

    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};
} // namespace std

template <class T> class GameAllocator {};

void CustomFree(void* pointer, int hint);

namespace stlp_priv {
struct _Rb_tree_node_base {
    _Rb_tree_node_base() : _M_parent(0)
    {
        _M_color = false;
        _M_left = this;
        _M_right = this;
    }
    bool _M_color;
    _Rb_tree_node_base* _M_parent; // +4
    _Rb_tree_node_base* _M_left;   // +8
    _Rb_tree_node_base* _M_right;  // +12
};
template <class Pair> struct _Select1st;
template <class T> struct _MapConstTraitsT;
template <class T> struct _MapTraitsT {
    typedef T& reference;
    typedef _MapConstTraitsT<T> _ConstTraits;
    typedef _MapTraitsT<T> _NonConstTraits;
};
template <class T> struct _MapConstTraitsT {
    typedef const T& reference;
    typedef _MapConstTraitsT<T> _ConstTraits;
    typedef _MapTraitsT<T> _NonConstTraits;
};

template <class Value> struct _Rb_tree_node : _Rb_tree_node_base {
    Value _M_value_field; // +16
};
struct _Rb_tree_base_iterator {
    _Rb_tree_base_iterator(_Rb_tree_node_base* node) : _M_node(node) {}
    _Rb_tree_node_base* _M_node;
};
// The user-written copy constructor makes the ABI pass and return it in memory.
template <class Value, class Traits> struct _Rb_tree_iterator : _Rb_tree_base_iterator {
    typedef _Rb_tree_iterator<Value, typename Traits::_NonConstTraits> iterator;
    typedef _Rb_tree_iterator<Value, typename Traits::_ConstTraits> const_iterator;

    explicit _Rb_tree_iterator(_Rb_tree_node_base* node) : _Rb_tree_base_iterator(node) {}
    _Rb_tree_iterator(const iterator& other) : _Rb_tree_base_iterator(other._M_node) {}
    typename Traits::reference operator*() const
    {
        return static_cast<_Rb_tree_node<Value>*>(_M_node)->_M_value_field;
    }
    bool operator==(const_iterator other) const { return _M_node == other._M_node; }
};

template <class Key, class Compare, class Value, class KeyOfValue, class Traits, class Alloc>
class _Rb_tree {
public:
    struct _Node : _Rb_tree_node_base {
        Value _M_value_field; // +16
    };
    struct iterator {
        explicit iterator(_Rb_tree_node_base* pointer) : _M_node(pointer) {}
        const Value* operator->() const { return &static_cast<_Node*>(_M_node)->_M_value_field; }
        bool operator==(iterator other) const { return _M_node == other._M_node; }
        _Rb_tree_node_base* _M_node;
    };

    _Rb_tree() : _M_node_count(0) {}
    ~_Rb_tree() { clear(); }
    void clear()
    {
        if (_M_node_count != 0) {
            _M_erase(_M_header._M_parent);
            _M_header._M_left = &_M_header;
            _M_header._M_parent = 0;
            _M_header._M_right = &_M_header;
            _M_node_count = 0;
        }
    }
    void _M_erase(_Rb_tree_node_base* node);

    _Rb_tree_node_base* _M_find(const Key& key) const
    {
        _Rb_tree_node_base* result = const_cast<_Rb_tree_node_base*>(&_M_header);
        _Rb_tree_node_base* node = _M_header._M_parent;
        while (node != 0) {
            if (!(static_cast<_Node*>(node)->_M_value_field.first < key)) {
                result = node;
                node = node->_M_left;
            } else {
                node = node->_M_right;
            }
        }
        if (result != &_M_header) {
            if (key < static_cast<_Node*>(result)->_M_value_field.first)
                result = const_cast<_Rb_tree_node_base*>(&_M_header);
        }
        return result;
    }
    iterator find(const Key& key) const { return iterator(_M_find(key)); }
    iterator end() const { return iterator(const_cast<_Rb_tree_node_base*>(&_M_header)); }

    typedef _Rb_tree_iterator<Value, Traits> insert_iterator;
    insert_iterator insert_unique(insert_iterator position, const Value& value);
    insert_iterator insert(insert_iterator position, const Value& value)
    {
        return insert_unique(position, value);
    }

    template <class KT> _Rb_tree_node_base* _M_lower_bound(const KT& key) const;
    // The search and insertion of std::map::operator[].
    template <class KT> Value& findOrInsert(const KT& key);

    template <class KT> insert_iterator lower_bound(const KT& key) { return insert_iterator(_M_lower_bound(key)); }
    insert_iterator insert_end() { return insert_iterator(&_M_header); }

    _Rb_tree_node_base _M_header; // +0
    unsigned int _M_node_count;    // +16
    unsigned char _M_key_compare[4]; // +20, unobserved
};

template <class Key, class Compare, class Value, class KeyOfValue, class Traits, class Alloc>
template <class KT>
_Rb_tree_node_base* _Rb_tree<Key, Compare, Value, KeyOfValue, Traits, Alloc>::_M_lower_bound(const KT& key) const
{
    _Rb_tree_node_base* result = const_cast<_Rb_tree_node_base*>(&_M_header);
    _Rb_tree_node_base* node = _M_header._M_parent;
    while (node != 0) {
        if (!Compare()(static_cast<_Node*>(node)->_M_value_field.first, key)) {
            result = node;
            node = node->_M_left;
        } else {
            node = node->_M_right;
        }
    }
    return result;
}
template <class Key, class Compare, class Value, class KeyOfValue, class Traits, class Alloc>
template <class KT>
Value& _Rb_tree<Key, Compare, Value, KeyOfValue, Traits, Alloc>::findOrInsert(const KT& key)
{
    insert_iterator position = lower_bound(key);
    if (position == insert_end() || Compare()(key, (*position).first))
        position = insert(position, Value(key, int()));
    return *position;
}
} // namespace stlp_priv

typedef std::pair<const int, int> PoolIndexValue;
typedef stlp_priv::_Rb_tree<int, std::less<int>, PoolIndexValue, stlp_priv::_Select1st<PoolIndexValue>,
                            stlp_priv::_MapTraitsT<PoolIndexValue>, std::allocator<PoolIndexValue> >
    PoolIndex;

// Pointer vector released through CustomFree.
template <class T>
struct GameVector {
    GameVector() : start(0), finish(0), endOfStorage(0) {}
    ~GameVector()
    {
        if (start)
            CustomFree(start, 0);
    }
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int n) { return start[n]; }
    T* begin() { return start; }
    T* end() { return finish; }
    void clear() { erase(begin(), end()); }
    T* erase(T* first, T* last)
    {
        if (first != last)
            finish = first;
        return first;
    }
    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            _M_insert_overflow(finish, value, std::__true_type(), 1, true);
        }
    }
    void _M_insert_overflow(T* position, const T& value, const std::__true_type&, unsigned int fillLength,
                            bool atEnd);

    T* start;        // +0
    T* finish;       // +4
    T* endOfStorage; // +8
};

template <class T> inline const T& (max)(const T& a, const T& b) { return a < b ? b : a; }

// Retail keeps the copy on the main path of the growth code; __builtin_expect reproduces that.
template <class T> inline T* copyTrivial(const T* first, const T* last, T* result)
{
    const unsigned int count = reinterpret_cast<const char*>(last) - reinterpret_cast<const char*>(first);
    if (__builtin_expect(count != 0, 1))
        return reinterpret_cast<T*>(static_cast<char*>(memmove(result, first, count)) + count);
    return result;
}

template <class T>
void GameVector<T>::_M_insert_overflow(T* position, const T& value, const std::__true_type&,
                                       unsigned int fillLength, bool atEnd)
{
    const unsigned int oldSize = size();
    unsigned int length = oldSize + (max)(oldSize, fillLength);
    T* newStart = static_cast<T*>(CustomAlloc(length * sizeof(T)));
    T* newFinish = copyTrivial(start, position, newStart);
    for (unsigned int n = fillLength; n > 0; --n, ++newFinish)
        *newFinish = value;
    if (!atEnd)
        newFinish = copyTrivial(position, finish, newFinish);
    CustomFree(start, 0);
    start = newStart;
    finish = newFinish;
    endOfStorage = newStart + length;
}

typedef void (*RemoveCallback)(void* context, glitch::scene::ISceneNode* node, int flags, char* name);

class LevelObject {
public:
    virtual void* grabSceneNode(int id, void*** parameters);
    virtual void dropSceneNode();
    virtual RemoveCallback setupSceneNode(int id, glitch::scene::ISceneNode* node, int count,
                                          void** parameters); // +8
};

class Node {
public:
    __attribute__((used)) Node(glitch::scene::ISceneNode* node);
    ~Node();
    void setupUnmanaged(int parameterCount);

    bool active;                          // +0
    glitch::scene::ISceneNode* sceneNode; // +4
    void** parameters;                    // +8
    unsigned int creationTime;            // +12
    RemoveCallback onRemove;              // +16
};

class Pool {
public:
    __attribute__((always_inline)) Pool(const char* name, glitch::collada::CColladaFactory* factory);
    ~Pool();
    int size() const { return nodes.size(); }
    // Distance of the last free node from the end of the vector.
    int endOffset() const { return usedCount + 1; }
    void extend(int newSize);

    const char* fileName;                            // +0
    glitch::collada::CColladaFactory* factory;       // +4
    int unknown8;
    unsigned int lastExtendTime;                     // +12
    int usedCount;                                   // +16
    int count;                                       // +20
    std::vector<Node*, GameAllocator<Node*> > nodes; // +24
};

// report() only forwards to one virtual slot (+12) of the timer reached
// through Application +0x179bc (the device) and +0x20; Node's constructor
// reads the creation time from the same slot.
struct ReportTarget {
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual unsigned int getRealTime(); // +12
};

struct ReportOwner {
    glitch::io::IFileSystem* getFileSystem() const { return fileSystem; }

    unsigned char unknown0[0x10];
    glitch::video::IVideoDriver* driver; // +0x10
    unsigned char unknown14[0x1c - 0x14];
    glitch::scene::ISceneManager* sceneManager; // +0x1c
    ReportTarget* target; // +0x20
    unsigned char unknown24[0x34 - 0x24];
    glitch::io::IFileSystem* fileSystem; // +0x34
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    ReportOwner* reportOwner; // +0x179bc
};

// Retail WEAK, like the destructor below.
inline Node::Node(glitch::scene::ISceneNode* node)
    : active(true), sceneNode(node), parameters(0),
      creationTime(Application::GetInstance()->reportOwner->target->getRealTime()), onRemove(0)
{
    node->setVisible(false);
    Application::GetInstance()->reportOwner->sceneManager->root->addChild(node);
}

inline Node::~Node()
{
    if (sceneNode) {
        if (onRemove)
            onRemove(0, sceneNode, 0, reinterpret_cast<char*>(parameters));
        sceneNode->remove();
        dropAllInOne(sceneNode);
        sceneNode = 0;
    }
    if (parameters) {
        delete[] reinterpret_cast<char*>(parameters);
        parameters = 0;
    }
}

// Header-inline (WEAK in retail); manage calls it out of line.
inline void Node::setupUnmanaged(int parameterCount)
{
    if (parameterCount > 0) {
        if (__builtin_expect(parameters == 0, 1)) {
            parameters = (void**)CustomAlloc(parameterCount * sizeof(void*), SCENE_NODE_MANAGER_FILE, 94, 2);
            memset(parameters, 0, parameterCount * sizeof(void*));
        }
    }
}

// Grows the pool to newSize instances of its collada scene. No matched caller
// yet, so `used` emits it (kept_weak).
__attribute__((used)) inline void Pool::extend(int newSize)
{
    if (newSize - count <= 0)
        return;
    int oldSize = nodes.size();
    if (newSize <= oldSize) {
        count = newSize;
        return;
    }
    nodes.resize(newSize, 0);
    lastExtendTime = Application::GetInstance()->reportOwner->target->getRealTime();
    while (count < newSize) {
        glitch::scene::ISceneNode* sceneNode =
            glitch::collada::CColladaDatabase::constructScene(GetVideoDriver(), fileName, factory);
        Node* node = new (SCENE_NODE_MANAGER_FILE, 171) Node(sceneNode);
        nodes[count++] = node;
    }
    for (int i = 0; i < usedCount; ++i) {
        Node* swap = nodes[oldSize - 1 - i];
        nodes[oldSize - 1 - i] = nodes[count - 1 - i];
        nodes[count - 1 - i] = swap;
    }
}

// Copies the name; a factory registered for the name replaces the given one.
glitch::collada::CColladaFactory* GetFactoryFromName(const char* name);

inline Pool::Pool(const char* name, glitch::collada::CColladaFactory* factory)
    : fileName(0), factory(factory), unknown8(0),
      lastExtendTime(Application::GetInstance()->reportOwner->target->getRealTime()),
      usedCount(0), count(0)
{
    char* copy = static_cast<char*>(CustomAlloc(strlen(name) + 1, SCENE_NODE_MANAGER_FILE, 133, 2));
    fileName = copy;
    strcpy(copy, name);
    if (glitch::collada::CColladaFactory* registered = GetFactoryFromName(name))
        this->factory = registered;
}

// Makes every pool start empty.
extern bool gUseZeroSizePools;

class SceneNodeManager {
public:
    SceneNodeManager();
    ~SceneNodeManager();

    static SceneNodeManager* getInstance();
    void setup();
    int getPoolID(int key) const;
    int getPoolID(const char* path) const;
    unsigned int crc(const char* name) const;
    void report() const;
    bool drop(int poolID, glitch::scene::ISceneNode* sceneNode);
    void reclaimGarbage(bool force);
    void update(int elapsed);
    bool manage(int poolID, LevelObject* owner, int count);
    glitch::scene::ISceneNode* grab(int poolID, LevelObject* owner, int parameterCount, void*** parameters);
    void tearDown();
    int findOrCreatePool(const char* name, int size, glitch::collada::CColladaFactory* factory);

private:
    PoolIndex poolIndex;            // +0
    GameVector<Pool*> pools;        // +24
    unsigned int crcTable[256];     // +36
    int updateTimeRemaining;        // +0x424
    int updateInterval;             // +0x428
};

unsigned int crcReflect(unsigned int value, char bits)
{
    unsigned int result = 0;
    for (int index = 1; index <= bits; ++index) {
        if (value & 1u)
            result |= 1u << (bits - index);
        value >>= 1;
    }
    return result;
}

// The four bytes after the node count stay uninitialized.
SceneNodeManager::SceneNodeManager()
{
    updateInterval = 1000;
    updateTimeRemaining = 1000;
    for (unsigned int index = 0; index < 256; ++index) {
        crcTable[index] = crcReflect(index, 8) << 24;
        for (int bit = 0; bit < 8; ++bit)
            crcTable[index] = (crcTable[index] << 1) ^
                ((crcTable[index] & 0x80000000u) ? 0x04c11db7u : 0);
        crcTable[index] = crcReflect(crcTable[index], 32);
    }
}

void SceneNodeManager::setup() {}

int SceneNodeManager::getPoolID(int key) const
{
    PoolIndex::iterator result = poolIndex.find(key);
    return result == poolIndex.end() ? -1 : result->second;
}

void SceneNodeManager::report() const
{
    Application::GetInstance()->reportOwner->target->getRealTime();
}

// Returns a scene node to its pool. The nodes in use are at the end of the vector.
bool SceneNodeManager::drop(int poolID, glitch::scene::ISceneNode* sceneNode)
{
    if (!sceneNode || poolID < 0 || static_cast<unsigned int>(poolID) >= pools.size())
        return false;
    Pool* pool = pools[poolID];
    const int size = pool->nodes.size();
    for (int i = size - 1; pool->usedCount != 0 && i >= size - pool->usedCount; --i) {
        if (pool->nodes[i]->sceneNode == sceneNode) {
            pool->nodes[i]->active = true;
            pool->lastExtendTime = pool->nodes[i]->creationTime =
                Application::GetInstance()->reportOwner->target->getRealTime();
            if (sceneNode->getGameData())
                pool->lastExtendTime = pool->nodes[i]->creationTime = 0;
            if (i != size - pool->usedCount) {
                Node* swap = pool->nodes[i];
                pool->nodes[i] = pool->nodes[size - pool->usedCount];
                pool->nodes[size - pool->usedCount] = swap;
            }
            --pool->usedCount;
            sceneNode->setVisible(false);
            return true;
        }
    }
    return false;
}

// Deletes the scene nodes that have been unused for a second from every pool that has
// grown past its fixed size.
void SceneNodeManager::reclaimGarbage(bool force)
{
    const unsigned int now = Application::GetInstance()->reportOwner->target->getRealTime();
    for (Pool** it = pools.begin(); it != pools.end(); ++it) {
        Pool* pool = *it;
        int size = pool->size();
        if (size <= pool->count)
            continue;
        if (!(now - pool->lastExtendTime > 1000 || force))
            continue;
        for (int i = 0; i < size; ++i) {
            Node* node = pool->nodes[i];
            if (!node->active || size <= pool->count)
                break;
            if (now - node->creationTime > 1000) {
                delete node;
                pool->nodes[i] = pool->nodes[size - pool->endOffset()];
                pool->nodes[size - pool->endOffset()] = pool->nodes[size - 1];
                --size;
                pool->nodes.pop_back();
                --i;
            }
        }
    }
}

void SceneNodeManager::update(int elapsed)
{
    if (updateInterval > 0) {
        updateTimeRemaining -= elapsed;
        if (updateTimeRemaining < 0) {
            updateTimeRemaining = updateInterval;
            reclaimGarbage(false);
        }
    }
}

bool SceneNodeManager::manage(int poolID, LevelObject* owner, int count)
{
    if (poolID < 0 || static_cast<unsigned int>(poolID) >= pools.size() || !owner)
        return false;
    if (count > 0) {
        Pool* pool = pools[poolID];
        const int size = pool->nodes.size();
        for (int i = 0; i < size; ++i) {
            if (!pool->nodes[i]->parameters) {
                pool->nodes[i]->setupUnmanaged(count);
                Node* node = pool->nodes[i];
                node->onRemove = owner->setupSceneNode(poolID, node->sceneNode, count, node->parameters);
            }
        }
    }
    return true;
}

// One past the last character of a name of this length.
static inline const unsigned char* nameEnd(const unsigned char* text, int length)
{
    return text + length;
}

// The CRC-32 of a name, or 0 for an empty one.
unsigned int SceneNodeManager::crc(const char* name) const
{
    unsigned int result = 0;
    const int length = strlen(name);
    if (length > 0) {
        const unsigned char* text = reinterpret_cast<const unsigned char*>(name);
        const unsigned char* end = nameEnd(text, length);
        unsigned int value = ~0u;
        do {
            value = (value >> 8) ^ crcTable[(value & 0xffu) ^ *text];
        } while (++text != end);
        result = ~value;
    }
    return result;
}

// Constructed on first use and destroyed at exit.
SceneNodeManager* SceneNodeManager::getInstance()
{
    static SceneNodeManager sceneNodeManager;
    return &sceneNodeManager;
}

// Deletes the file name and every scene node. Header-inline (WEAK in retail).
inline Pool::~Pool()
{
    delete[] fileName;
    fileName = 0;
    if (!nodes.empty()) {
        for (Node** it = nodes.begin(); it != nodes.end(); ++it)
            delete *it;
        nodes.clear();
    }
}

// Deletes every pool and forgets the pool ids.
void SceneNodeManager::tearDown()
{
    for (Pool** it = pools.begin(); it != pools.end(); ++it)
        delete *it;
    pools.clear();
    poolIndex.clear();
}

SceneNodeManager::~SceneNodeManager()
{
    tearDown();
}

typedef char FilePathSize[sizeof(glitch::io::FilePath) == 24 ? 1 : -1];

int SceneNodeManager::getPoolID(const char* path) const
{
    glitch::FileSystemReference fileSystem(Application::GetInstance()->reportOwner->getFileSystem());
    const int key = crc(fileSystem->getAbsolutePath(path).c_str());
    return getPoolID(key);
}

// Returns the pool of a scene file, created on first use, with at least size nodes.
int SceneNodeManager::findOrCreatePool(const char* name, int size, glitch::collada::CColladaFactory* factory)
{
    if (gUseZeroSizePools)
        size = 0;
    glitch::FileSystemReference fileSystem(Application::GetInstance()->reportOwner->getFileSystem());
    glitch::io::FilePath path = fileSystem->getAbsolutePath(name);
    const int key = crc(path.c_str());
    int poolID = getPoolID(key);
    Pool* pool;
    if (poolID == -1) {
        poolID = pools.size();
        pool = new (SCENE_NODE_MANAGER_FILE, 292) Pool(path.c_str(), factory);
        pools.push_back(pool);
        poolIndex.findOrInsert(key).second = poolID;
    } else {
        pool = pools[poolID];
    }
    if (pool->count < size)
        pool->extend(size);
    return poolID;
}

// Takes a free scene node from a pool, loading another instance when none is left.
glitch::scene::ISceneNode* SceneNodeManager::grab(int poolID, LevelObject* owner, int parameterCount,
                                                  void*** parameters)
{
    if (poolID < 0 || static_cast<unsigned int>(poolID) >= pools.size())
        return 0;
    Node* node = 0;
    Pool* pool = pools[poolID];
    const int size = pool->size();
    if (size > 0 && pool->nodes[0]->active) {
        node = pool->nodes[0];
        if (size - 1 > pool->usedCount) {
            pool->nodes[0] = pool->nodes[size - pool->endOffset()];
            pool->nodes[size - pool->endOffset()] = node;
        }
        if (parameterCount && !node->parameters)
            node->setupUnmanaged(parameterCount);
    }
    if (!node) {
        glitch::scene::ISceneNode* sceneNode = grabAllInOne(pool->fileName);
        if (sceneNode) {
            node = new (SCENE_NODE_MANAGER_FILE, 397) Node(sceneNode);
        } else {
            glitch::collada::CColladaDatabase database;
            if (pool->factory)
                database = glitch::collada::CColladaDatabase(pool->fileName, pool->factory);
            else
                database = glitch::collada::CColladaDatabase(
                    pool->fileName, &glitch::collada::CColladaDatabase::DefaultFactory);
            sceneNode = database.constructScene(Application::GetInstance()->reportOwner->driver, true);
            node = new (SCENE_NODE_MANAGER_FILE, 420) Node(sceneNode);
        }
        node->setupUnmanaged(parameterCount);
        if (owner)
            node->onRemove = owner->setupSceneNode(poolID, node->sceneNode, parameterCount, node->parameters);
        pool->nodes.push_back(node);
    }
    node->active = false;
    ++pool->usedCount;
    if (parameters)
        *parameters = node->parameters;
    node->sceneNode->setVisible(true);
    return node->sceneNode;
}

bool gUseZeroSizePools;
