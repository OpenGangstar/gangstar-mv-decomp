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
// timer at +0x424 and its interval at +0x428. Node's inline constructor
// and destructor (retail WEAK, no matched caller here) stay in units
// node-constructor and node-destructor; getPoolID(const char*) stays in
// its bespoke-profile unit.

namespace glitch {
namespace scene {
class ISceneNode;
} // namespace scene
} // namespace glitch

namespace std {
template <class T> struct less;
template <class First, class Second> struct pair {
    First first;
    Second second;
};
template <class T> class allocator;
} // namespace std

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

    unsigned char unknown0[24];
    GameVector<Node*> nodes; // +24
};

// report() only forwards to one virtual slot (+12) of an object reached
// through Application +0x179bc and +0x20; the names are unknown.
struct ReportTarget {
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void report(); // +12
};

struct ReportOwner {
    unsigned char unknown0[0x20];
    ReportTarget* target; // +0x20
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    ReportOwner* reportOwner; // +0x179bc
};

class SceneNodeManager {
public:
    SceneNodeManager();
    ~SceneNodeManager();

    void setup();
    int getPoolID(int key) const;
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
    Application::GetInstance()->reportOwner->target->report();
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

SceneNodeManager::~SceneNodeManager()
{
    tearDown();
}
