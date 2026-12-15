// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/app/Application.cpp:174. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Miami's registration lists are STLport lists whose
// node allocator calls CustomAlloc/CustomFree; push_back is inlined in
// retail. The remove-based members and RegisterForUpdate are parked in
// nonmatching/app/ApplicationRegistration.cpp. The list sentinels at
// +0x1799c, +0x179a4, +0x179ac and +0x179b4 are observed in Miami. Only the list link layout is modelled.
void* CustomAlloc(unsigned int size);

class IUpdatable;
class IDrawable;
namespace glitch { class IEventReceiver; }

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
struct RegistrationList {
    ListLink root;

    void push_back(T value)
    {
        ListNode<T>* node = static_cast<ListNode<T>*>(CustomAlloc(sizeof(ListNode<T>)));
        node->value = value;
        ListLink* previous = root.previous;
        node->next = &root;
        node->previous = previous;
        previous->next = node;
        root.previous = node;
    }
};
}

class Application {
public:
    void RegisterForIrrlichtEvents(glitch::IEventReceiver* receiver);
    void RegisterForDrawingInScene(IDrawable* drawable);

private:
    unsigned char unknown0[0x1799c];
    RegistrationList<IUpdatable*> updatables;               // +0x1799c
    RegistrationList<IDrawable*> sceneDrawables;            // +0x179a4
    RegistrationList<IDrawable*> hudDrawables;              // +0x179ac
    RegistrationList<glitch::IEventReceiver*> eventReceivers; // +0x179b4
};

void Application::RegisterForIrrlichtEvents(glitch::IEventReceiver* receiver)
{
    if (receiver)
        eventReceivers.push_back(receiver);
}

void Application::RegisterForDrawingInScene(IDrawable* drawable)
{
    if (drawable)
        sceneDrawables.push_back(drawable);
}
