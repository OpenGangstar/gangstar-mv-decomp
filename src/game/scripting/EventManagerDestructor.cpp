// Reconstructed from Miami retail assembly.
// EventManager destructor: clears the queued-event list, then the member
// lists and the event-ID -> receiver-list map (STLport containers with
// GameAllocator) are destroyed.

void CustomFree(void* pointer, int type);

class IEventReceiver;

template<class T> class GameAllocator {
public:
    void deallocate(T* pointer, unsigned int)
    {
        CustomFree(pointer, 0);
    }
};

namespace std {
template<class T> struct less;
template<class A, class B> struct pair;
template<class T> class allocator;
template<class T, class Alloc> class list;
}

namespace stlp_priv {

struct _Rb_tree_node_base {
    bool _M_color;
    _Rb_tree_node_base* _M_parent;
    _Rb_tree_node_base* _M_left;
    _Rb_tree_node_base* _M_right;
};

template<class T> struct _Select1st;
template<class T> struct _MapTraitsT;

template<class Key, class Compare, class Value, class KeyOfValue, class Traits, class Alloc>
class _Rb_tree {
public:
    ~_Rb_tree()
    {
        clear();
    }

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

private:
    _Rb_tree_node_base _M_header;
    unsigned int _M_node_count;
};

}

typedef std::list<IEventReceiver*, GameAllocator<IEventReceiver*> > ReceiverList;
typedef std::pair<const int, ReceiverList> ReceiverMapValue;
typedef stlp_priv::_Rb_tree<int, std::less<int>, ReceiverMapValue,
                            stlp_priv::_Select1st<ReceiverMapValue>,
                            stlp_priv::_MapTraitsT<ReceiverMapValue>,
                            std::allocator<ReceiverMapValue> > ReceiverMapTree;

// STLport list with an embedded sentinel node.
template<class T> class GameList {
public:
    ~GameList()
    {
        clear();
    }

    void clear()
    {
        Node* current = static_cast<Node*>(sentinel.next);
        while (current != &sentinel) {
            Node* node = current;
            current = static_cast<Node*>(current->next);
            GameAllocator<Node>().deallocate(node, 1);
        }
        sentinel.next = &sentinel;
        sentinel.prev = &sentinel;
    }

private:
    struct NodeBase {
        NodeBase* next;
        NodeBase* prev;
    };
    struct Node : NodeBase {
        T data;
    };

    NodeBase sentinel;
};

class IEvent;

class IUpdatable {
public:
    virtual void update(int dt);
    virtual ~IUpdatable() {}
};

class EventManager : public IUpdatable {
public:
    virtual void update(int dt);
    virtual ~EventManager();

private:
    ReceiverMapTree receivers;              // +4
    int queuedCount;                        // +24
    GameList<const IEvent*> queued;         // +28
    GameList<const IEvent*> pending;        // +36
};

EventManager::~EventManager()
{
    queued.clear();
}
