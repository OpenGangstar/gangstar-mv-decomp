// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/scripting/EventManager.cpp:17. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. WCH stores pending registrations and queued events
// in fixed arrays; Miami replaces them with STLport lists whose node
// allocator calls CustomAlloc/CustomFree. refresh and update are parked in
// nonmatching/scripting/EventManagerRefreshUpdate.cpp. The queued-event list at +28,
// pending-registration list at +36 and dispatch depth at +44 are observed
// in Miami. The listener map at +4 is not modelled.
void* CustomAlloc(unsigned int size);

inline void* operator new(unsigned int, void* place) { return place; }

class IEventReceiver;
class IEvent;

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
};
}

class EventManager {
public:
    virtual ~EventManager();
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
