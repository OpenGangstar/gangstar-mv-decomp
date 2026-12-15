// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/SceneNodeManager.cpp:210. See src/game/world/WCH-LICENSE.txt.
// NONMATCHING near match; see SceneNodeManagerTearDown.md.
// Partial Miami ABI views only: pool index tree at +0, pool vector at +24.

namespace std {
template <class T> struct less;
template <class First, class Second> struct pair;
template <class T> class allocator;
} // namespace std

void CustomFree(void* pointer, int hint);

// Modified restricted view of the STLport map<int, int> tree used as the
// pool index; only the clear path is modelled.
namespace stlp_priv {
struct _Rb_tree_node_base {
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

    _Rb_tree_node_base _M_header; // +0
    unsigned int _M_node_count;    // +16
    unsigned int _M_key_compare;   // +20
};
} // namespace stlp_priv

typedef std::pair<const int, int> PoolIndexValue;
typedef stlp_priv::_Rb_tree<int, std::less<int>, PoolIndexValue, stlp_priv::_Select1st<PoolIndexValue>,
                            stlp_priv::_MapTraitsT<PoolIndexValue>, std::allocator<PoolIndexValue> >
    PoolIndex;

class Pool {
public:
    ~Pool();
};

// Pool pointer vector released through CustomFree.
struct PoolVector {
    // STLport erase(begin(), end()) for pointer elements.
    void clear()
    {
        if (last != first)
            last = first;
    }
    ~PoolVector()
    {
        if (first)
            CustomFree(first, 0);
    }
    Pool** first; // +0
    Pool** last;  // +4
    Pool** limit; // +8
};

class SceneNodeManager {
public:
    ~SceneNodeManager();
    void tearDown();

private:
    PoolIndex poolIndex; // +0
    PoolVector pools;    // +24
};

void SceneNodeManager::tearDown()
{
    for (Pool** entry = pools.first; entry != pools.last; ++entry)
        delete *entry;
    pools.clear();
    poolIndex.clear();
}
