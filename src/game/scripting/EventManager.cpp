// EventManager.cpp: one source for the retail translation unit EventManager.cpp
// (STT_FILE #16903), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the
// former EventManagerDestructor.cpp and EventManagerQueues.cpp units, EventManager::_trace from
// EventAccessors.cpp and EventManager::raise(const IEvent*) from ScriptStateForwarders.cpp.
// Functions appear in retail address order; setup, _attach, _detach,
// refresh, raise(const IEvent&), update and updateEvents are not matched yet and are only
// declared.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/scripting/EventManager.cpp:15,17. See src/game/world/WCH-LICENSE.txt. Partial Miami
// ABI view. WCH stores pending registrations and queued events in fixed arrays; Miami replaces
// them with STLport lists (GameAllocator nodes from CustomAlloc/CustomFree): the event-ID ->
// receiver-list map at +4, the queued-event list at +28, the pending-registration list at +36
// and the dispatch depth at +44. IUpdatable::update and EventManager::update are declared out
// of line, so the vtables stay external.

void* CustomAlloc(unsigned int size);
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
    _Rb_tree()
    {
        _M_header._M_parent = 0;
        _M_header._M_left = &_M_header;
        _M_header._M_right = &_M_header;
        _M_header._M_color = false;
        _M_node_count = 0;
    }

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

inline void* operator new(unsigned int, void* place) { return place; }

// STLport list with an embedded sentinel node.
template<class T> class GameList {
public:
    GameList()
    {
        sentinel.prev = sentinel.next = &sentinel;
    }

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

    void push_back(const T& value)
    {
        Node* node = static_cast<Node*>(CustomAlloc(sizeof(Node)));
        new (&node->data) T(value);
        NodeBase* previous = sentinel.prev;
        node->next = &sentinel;
        node->prev = previous;
        previous->next = node;
        sentinel.prev = node;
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
    EventManager();
    virtual void update(int dt);
    virtual ~EventManager();

    void _trace(const char* text) const;
    void raiseAsync(const IEvent* event) const;
    bool detach(int eventID, IEventReceiver* receiver);
    bool attach(int eventID, IEventReceiver* receiver);
    void raise(const IEvent& event);
    void raise(const IEvent* event);

private:
    struct Registration {
        Registration(int eventID, IEventReceiver* receiver, bool isAttach)
            : eventID(eventID), receiver(receiver), isAttach(isAttach) {}
        int eventID;              // +0
        IEventReceiver* receiver; // +4
        bool isAttach;            // +8
    };

    ReceiverMapTree receivers;                      // +4
    int queuedCount;                                // +24
    mutable GameList<const IEvent*> queuedEvents;   // +28
    GameList<Registration> pendingRegistrations;    // +36
    int dispatchDepth;                              // +44
};

EventManager::EventManager()
    : dispatchDepth(0)
{
}

void EventManager::_trace(const char*) const
{
}

void EventManager::raiseAsync(const IEvent* event) const
{
    queuedEvents.push_back(event);
}

bool EventManager::detach(int eventID, IEventReceiver* receiver)
{
    pendingRegistrations.push_back(Registration(eventID, receiver, false));
    return true;
}

bool EventManager::attach(int eventID, IEventReceiver* receiver)
{
    pendingRegistrations.push_back(Registration(eventID, receiver, true));
    return true;
}

void EventManager::raise(const IEvent* event)
{
    raise(*event);
}

// Clears the queued-event list; the member lists and the receiver map are then destroyed.
EventManager::~EventManager()
{
    queuedEvents.clear();
}
