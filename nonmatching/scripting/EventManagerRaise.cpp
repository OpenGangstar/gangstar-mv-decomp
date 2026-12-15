// Reconstructed from Miami retail assembly. WCH (gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/scripting/EventManager.cpp)
// keeps fixed arrays; Miami keeps
// std::map<int, std::list<IEventReceiver*, GameAllocator<...> > >.
// The STLport red-black tree lookup and list walk are modelled with minimal
// partial views that keep STLport's node layout and loop shapes.

class EventManager;
class IEvent;

struct IEventMethods {
    void (*unknown0[2])();
    int (*getEventID)(const IEvent*); // +8
};

class IEvent {
public:
    int getEventID() const { return methods->getEventID(this); }

    const IEventMethods* methods;
};

class IEventReceiver;

struct IEventReceiverMethods {
    void (*unknown0[2])();
    void (*onEvent)(IEventReceiver*, const IEvent*, EventManager*); // +8
};

class IEventReceiver {
public:
    void onEvent(const IEvent* event, EventManager* manager) { methods->onEvent(this, event, manager); }

    const IEventReceiverMethods* methods;
};

// STLport std::list node and header.
struct ReceiverListNode {
    ReceiverListNode* next;
    ReceiverListNode* previous;
    IEventReceiver* receiver;
};

struct ReceiverListIterator {
    ReceiverListNode* node;

    explicit ReceiverListIterator(ReceiverListNode* n) : node(n) {}
    bool operator!=(const ReceiverListIterator& other) const { return node != other.node; }
    IEventReceiver* operator*() const { return node->receiver; }
    void operator++() { node = node->next; }
};

struct ReceiverList {
    ReceiverListNode* next;
    ReceiverListNode* previous;

    ReceiverListIterator begin() { return ReceiverListIterator(next); }
    ReceiverListIterator end() { return ReceiverListIterator(reinterpret_cast<ReceiverListNode*>(this)); }
};

// STLport _Rb_tree_node_base.
struct RbNodeBase {
    int color;
    RbNodeBase* parent;
    RbNodeBase* left;
    RbNodeBase* right;
};

// Node value: pair<const int, list>.
struct ReceiverMapNode : RbNodeBase {
    int eventID;            // +16
    ReceiverList receivers; // +20
};

struct ReceiverMapIterator {
    RbNodeBase* node;

    explicit ReceiverMapIterator(RbNodeBase* n) : node(n) {}
    bool operator!=(const ReceiverMapIterator& other) const { return node != other.node; }
};

struct ReceiverMap {
    RbNodeBase header; // color, root, leftmost, rightmost
    unsigned int nodeCount;

    ReceiverMapIterator end() { return ReceiverMapIterator(&header); }

    static int key(RbNodeBase* node) { return static_cast<ReceiverMapNode*>(node)->eventID; }

    ReceiverMapIterator find(const int& k) { return ReceiverMapIterator(findNode(k)); }

    RbNodeBase* findNode(const int& k)
    {
        RbNodeBase* y = &header;
        RbNodeBase* x = header.parent;
        while (x != 0) {
            if (!(key(x) < k)) {
                y = x;
                x = x->left;
            } else {
                x = x->right;
            }
        }
        if (y != &header) {
            if (k < key(y))
                y = &header;
        }
        return y;
    }
};

class EventManager {
public:
    void raise(const IEvent& event);

private:
    void refresh();

    const void* dispatch;
    ReceiverMap receivers;  // +4
    unsigned char unobserved18[0x2c - 0x18];
    int dispatchDepth;      // +0x2c
};

void EventManager::raise(const IEvent& event)
{
    refresh();
    ++dispatchDepth;
    const int eventID = event.getEventID();
    ReceiverMapIterator entry = receivers.find(eventID);
    if (entry != receivers.end()) {
        ReceiverList& list = static_cast<ReceiverMapNode*>(entry.node)->receivers;
        for (ReceiverListIterator it = list.begin(); it != list.end(); ++it)
            (*it)->onEvent(&event, this);
    }
    --dispatchDepth;
}
