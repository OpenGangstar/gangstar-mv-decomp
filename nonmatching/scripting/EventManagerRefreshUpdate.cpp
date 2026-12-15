// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/scripting/EventManager.cpp:17. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. WCH stores pending registrations and queued events
// in fixed arrays; Miami replaces them with STLport lists whose node
// allocator calls CustomAlloc/CustomFree. The queued-event list at +28,
// pending-registration list at +36 and dispatch depth at +44 are observed
// in Miami. The listener map at +4 is not modelled.
// Nonmatching candidate: refresh and update are the parked members; see
// EventManagerRefreshUpdate.md. raiseAsync/attach/detach match in
// src/game/scripting/EventManagerQueues.cpp.
void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int category = 0);

inline void* operator new(unsigned int, void* place) throw() { return place; }

class IEventReceiver;

class IEvent {
public:
    virtual ~IEvent();
};

namespace {
struct ListLink {
    ListLink* next;     // +0
    ListLink* previous; // +4
};

template <class T>
struct ListNode : ListLink {
    T value; // +8
};

template <class T>
struct EventList {
    ListLink root;

    bool empty() const { return root.next == &root; }

    unsigned int size() const
    {
        int count = 0; // STLport distance() counts with a signed difference type
        for (const ListLink* node = root.next; node != &root; node = node->next)
            ++count;
        return count;
    }

    T& front() { return static_cast<ListNode<T>*>(root.next)->value; }

    void push_back(const T& value)
    {
        ListNode<T>* node = static_cast<ListNode<T>*>(CustomAlloc(sizeof(ListNode<T>)));
        new (&node->value) T(value);
        ListLink* previous = root.previous;
        node->next = &root;
        node->previous = previous;
        previous->next = node;
        root.previous = node;
    }

    void pop_front()
    {
        ListLink* node = root.next;
        ListLink* previous = node->previous;
        ListLink* next = node->next;
        previous->next = next;
        next->previous = previous;
        CustomFree(node);
    }

    void clear()
    {
        ListLink* current = root.next;
        while (&root != current) {
            ListLink* node = current;
            current = current->next;
            CustomFree(node);
        }
        root.next = &root;
        root.previous = &root;
    }
};
}

class EventManager {
public:
    void refresh();
    virtual ~EventManager();
    virtual void update(double);
    void raise(const IEvent* event);
    void raiseAsync(const IEvent* event) const;
    bool detach(int eventID, IEventReceiver* receiver);
    bool attach(int eventID, IEventReceiver* receiver);

private:
    struct Registration {
        Registration(int eventID, IEventReceiver* receiver, bool isAttach)
            : eventID(eventID), receiver(receiver), isAttach(isAttach) {}
        int eventID;              // +0
        IEventReceiver* receiver; // +4
        bool isAttach;            // +8
    };

    bool _attach(int eventID, IEventReceiver* receiver);
    bool _detach(int eventID, IEventReceiver* receiver);

    unsigned char listenerMap[24];                  // +4
    mutable EventList<const IEvent*> queuedEvents;  // +28
    EventList<Registration> pendingRegistrations;   // +36
    int dispatchDepth;                              // +44
};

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

void EventManager::refresh()
{
    if (dispatchDepth > 0)
        return;

    for (ListLink* node = pendingRegistrations.root.next;
         &pendingRegistrations.root != node; node = node->next) {
        const Registration& entry = static_cast<ListNode<Registration>*>(node)->value;
        if (entry.isAttach)
            _attach(entry.eventID, entry.receiver);
        else
            _detach(entry.eventID, entry.receiver);
    }
    pendingRegistrations.clear();
}

void EventManager::update(double)
{
    while (queuedEvents.size() > 0) {
        const IEvent* event = queuedEvents.front();
        raise(event);
        delete event;
        queuedEvents.pop_front();
    }
}
