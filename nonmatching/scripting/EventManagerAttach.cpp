// Reconstructed from Miami retail assembly. WCH (gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/scripting/EventManager.cpp)
// keeps fixed arrays; Miami keeps
// std::map<int, std::list<IEventReceiver*, GameAllocator<...> > >.
// The STLport containers are minimal partial views: they keep STLport's node
// layout, the inline lookup and list loops, and the mangled names of the
// out-of-line members that retail calls.

class IEventReceiver;

void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int flags);

template<class T> class GameAllocator;

namespace std {

template<class T> struct less {
    bool operator()(const T& x, const T& y) const { return x < y; }
};

} // namespace std

namespace stlp_priv {

struct _Rb_tree_node_base {
    int _M_color;
    _Rb_tree_node_base* _M_parent;
    _Rb_tree_node_base* _M_left;
    _Rb_tree_node_base* _M_right;
};

struct _List_node_base {
    _List_node_base* _M_next;
    _List_node_base* _M_prev;
};

template<class T> struct _List_node : _List_node_base {
    T _M_data;
};

template<class Value> struct _Rb_tree_node : _Rb_tree_node_base {
    Value _M_value_field;
};

template<class Value> struct _Select1st;
template<class Value> struct _MapTraitsT;

template<class Value, class Traits> struct _Rb_tree_iterator {
    _Rb_tree_node_base* _M_node;

    explicit _Rb_tree_iterator(_Rb_tree_node_base* node) : _M_node(node) {}
    // STLport compares against a by-value const_iterator.
    bool operator!=(const _Rb_tree_iterator& other) const { return _M_node != other._M_node; }
    Value* operator->() const { return &static_cast<_Rb_tree_node<Value>*>(_M_node)->_M_value_field; }
};

template<class Key, class Compare, class Value, class KeyOfValue, class Traits, class Alloc>
class _Rb_tree {
public:
    typedef _Rb_tree_iterator<Value, Traits> iterator;

    iterator end() { return iterator(&_M_header); }

    static const Key& _S_key(_Rb_tree_node_base* node)
    {
        return static_cast<_Rb_tree_node<Value>*>(node)->_M_value_field.first;
    }

    iterator find(const Key& k) { return iterator(_M_find(k)); }

    _Rb_tree_node_base* _M_find(const Key& k)
    {
        _Rb_tree_node_base* y = &_M_header;
        _Rb_tree_node_base* x = _M_header._M_parent;
        while (x != 0) {
            if (!(_S_key(x) < k)) {
                y = x;
                x = x->_M_left;
            } else {
                x = x->_M_right;
            }
        }
        if (y != &_M_header) {
            if (_S_key(y) > k)
                y = &_M_header;
        }
        return y;
    }

    void erase(iterator position);

    _Rb_tree_node_base _M_header;
    unsigned int _M_node_count;
    Compare _M_key_compare;
};

} // namespace stlp_priv

namespace std {

template<class T> class allocator;

template<class First, class Second> struct pair {
    First first;
    Second second;
};

struct _List_iterator_base {
    stlp_priv::_List_node_base* _M_node;

    explicit _List_iterator_base(stlp_priv::_List_node_base* node) : _M_node(node) {}
};

template<class T> struct _List_iterator : _List_iterator_base {
    explicit _List_iterator(stlp_priv::_List_node_base* node) : _List_iterator_base(node) {}
    _List_iterator(const _List_iterator& other) : _List_iterator_base(other._M_node) {}
    bool operator!=(_List_iterator other) const { return _M_node != other._M_node; }
    T& operator*() const { return static_cast<stlp_priv::_List_node<T>*>(_M_node)->_M_data; }
    void operator++() { _M_node = _M_node->_M_next; }
};

template<class T, class Alloc> class list {
public:
    typedef _List_iterator<T> iterator;

    iterator begin() { return iterator(_M_node._M_next); }
    iterator end() { return iterator(&_M_node); }
    bool empty() const { return _M_node._M_next == &_M_node; }

    iterator insert(iterator position, const T& value)
    {
        stlp_priv::_List_node<T>* node =
            static_cast<stlp_priv::_List_node<T>*>(CustomAlloc(sizeof(stlp_priv::_List_node<T>)));
        node->_M_data = value;
        stlp_priv::_List_node_base* next = position._M_node;
        stlp_priv::_List_node_base* prev = next->_M_prev;
        node->_M_next = next;
        node->_M_prev = prev;
        prev->_M_next = node;
        next->_M_prev = node;
        return iterator(node);
    }

    void push_back(const T& value) { insert(end(), value); }

    iterator erase(iterator position)
    {
        stlp_priv::_List_node_base* next = position._M_node->_M_next;
        stlp_priv::_List_node_base* prev = position._M_node->_M_prev;
        prev->_M_next = next;
        next->_M_prev = prev;
        CustomFree(position._M_node, 0);
        return iterator(next);
    }

    stlp_priv::_List_node_base _M_node;
};

template<class Key, class T, class Compare, class Alloc> class map {
public:
    typedef pair<const Key, T> value_type;
    typedef stlp_priv::_Rb_tree<Key, Compare, value_type, stlp_priv::_Select1st<value_type>,
                                stlp_priv::_MapTraitsT<value_type>, Alloc>
        _Rep_type;
    typedef typename _Rep_type::iterator iterator;

    iterator begin();
    iterator end() { return _M_t.end(); }
    iterator find(const Key& k) { return _M_t.find(k); }
    void erase(iterator position) { _M_t.erase(position); }

    template<class KT> T& operator[](const KT& key);

    _Rep_type _M_t;
};

} // namespace std

typedef std::list<IEventReceiver*, GameAllocator<IEventReceiver*> > ReceiverList;
typedef std::map<int, ReceiverList, std::less<int>, std::allocator<std::pair<const int, ReceiverList> > >
    ReceiverMap;

class EventManager {
public:
    bool _attach(int eventID, IEventReceiver* receiver);
    bool _detach(int eventID, IEventReceiver* receiver);

private:
    const void* dispatch;
    ReceiverMap receivers; // +4
};

bool EventManager::_attach(int eventID, IEventReceiver* receiver)
{
    ReceiverMap::iterator entry = receivers.find(eventID);
    if (entry != receivers.end()) {
        ReceiverList& list = entry->second;
        for (ReceiverList::iterator it = list.begin(); it != list.end(); ++it) {
            if (*it == receiver)
                return false;
        }
        list.push_back(receiver);
        return true;
    }
    receivers[eventID].push_back(receiver);
    return true;
}

bool EventManager::_detach(int eventID, IEventReceiver* receiver)
{
    ReceiverMap::iterator entry = receivers.find(eventID);
    if (entry != receivers.end()) {
        ReceiverList& list = entry->second;
        for (ReceiverList::iterator it = list.begin(); it != list.end(); ++it) {
            if (*it == receiver) {
                list.erase(it);
                if (list.empty()) {
                    ReceiverMap::iterator empty = receivers.find(eventID);
                    if (empty != receivers.end())
                        receivers.erase(empty);
                }
                return true;
            }
        }
    }
    return false;
}
