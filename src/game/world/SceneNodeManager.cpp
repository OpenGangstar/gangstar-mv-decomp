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
// timer at +0x424 and its interval at +0x428. Node's inline destructor and
// Pool::extend are retail WEAK with no matched caller here, so they are
// kept_weak (emitted with the used attribute). getPoolID(const char*) and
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
};

struct ISceneManager {
    void* vtable;
    ISceneNode* root;  // +4
};
} // namespace scene
} // namespace glitch

extern "C" void* memset(void* destination, int value, unsigned int size);
void* CustomAlloc(unsigned int size, const char* file, int line, int hint);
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
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* fileName,
                                             CColladaFactory* factory);
};
} // namespace collada
} // namespace glitch

glitch::video::IVideoDriver* GetVideoDriver();

#define SCENE_NODE_MANAGER_FILE \
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\World\\SceneNodeManager.cpp"

void dropAllInOne(glitch::scene::ISceneNode* node);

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
        if (storageLimit != storage.local + sizeof(storage.local) && storage.heap)
            GlitchFree(storage.heap);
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

namespace std {
template <class T> struct less;
template <class First, class Second> struct pair {
    First first;
    Second second;
};
template <class T> class allocator;

template <class T, class Allocator>
class vector {
public:
    vector() : _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    ~vector();
    unsigned int size() const { return _M_finish - _M_start; }
    T& operator[](unsigned int i) { return _M_start[i]; }
    void resize(unsigned int newSize, const T& value);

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
template <class Pair> struct _MapTraitsT;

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

    _Rb_tree_node_base _M_header; // +0
    unsigned int _M_node_count;    // +16
    unsigned char _M_key_compare[4]; // +20, unobserved
};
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

    T* start;        // +0
    T* finish;       // +4
    T* endOfStorage; // +8
};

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
    __attribute__((used)) ~Node();
    void setupUnmanaged(int parameterCount);

    bool active;                          // +0
    glitch::scene::ISceneNode* sceneNode; // +4
    void** parameters;                    // +8
    unsigned int creationTime;            // +12
    RemoveCallback onRemove;              // +16
};

class Pool {
public:
    ~Pool();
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

    unsigned char unknown0[0x1c];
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

// Retail WEAK. Pool::extend calls the constructor; the destructor has no matched
// caller and is kept_weak.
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
    void reclaimGarbage(bool force);
    void update(int elapsed);
    bool manage(int poolID, LevelObject* owner, int count);
    void tearDown();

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

// Constructed on first use and destroyed at exit.
SceneNodeManager* SceneNodeManager::getInstance()
{
    static SceneNodeManager sceneNodeManager;
    return &sceneNodeManager;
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
