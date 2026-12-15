// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/app/Application.cpp:174. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Miami's registration lists are STLport lists whose
// node allocator calls CustomAlloc/CustomFree; push_back and remove are
// inlined in retail. The list sentinels at +0x1799c, +0x179a4, +0x179ac and
// +0x179b4 are observed in Miami. Only the list link layout is modelled.
// Nonmatching candidate (compare operand order); see ApplicationRegistration.md.
void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int category = 0);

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

    void remove(const T& value)
    {
        ListLink* first = root.next;
        while (&root != first) {
            ListLink* next = first->next;
            if (value == static_cast<ListNode<T>*>(first)->value) {
                ListLink* previous = first->previous;
                previous->next = next;
                next->previous = previous;
                CustomFree(first);
            }
            first = next;
        }
    }
};
}

class Application {
public:
    void UnRegisterForIrrlichtEvents(glitch::IEventReceiver* receiver);
    void UnRegisterForDrawingOnHUD(IDrawable* drawable);
    void UnRegisterForDrawingInScene(IDrawable* drawable);
    void UnRegisterForUpdate(IUpdatable* object);
    void RegisterForIrrlichtEvents(glitch::IEventReceiver* receiver);
    void RegisterForUpdate(IUpdatable* object);
    void RegisterForDrawingInScene(IDrawable* drawable);

private:
    unsigned char unknown0[0x1799c];
    RegistrationList<IUpdatable*> updatables;               // +0x1799c
    RegistrationList<IDrawable*> sceneDrawables;            // +0x179a4
    RegistrationList<IDrawable*> hudDrawables;              // +0x179ac
    RegistrationList<glitch::IEventReceiver*> eventReceivers; // +0x179b4
};

void Application::UnRegisterForIrrlichtEvents(glitch::IEventReceiver* receiver)
{
    if (receiver)
        eventReceivers.remove(receiver);
}

void Application::UnRegisterForDrawingOnHUD(IDrawable* drawable)
{
    if (drawable)
        hudDrawables.remove(drawable);
}

void Application::UnRegisterForDrawingInScene(IDrawable* drawable)
{
    if (drawable)
        sceneDrawables.remove(drawable);
}

void Application::UnRegisterForUpdate(IUpdatable* object)
{
    if (object)
        updatables.remove(object);
}

void Application::RegisterForIrrlichtEvents(glitch::IEventReceiver* receiver)
{
    if (receiver)
        eventReceivers.push_back(receiver);
}

void Application::RegisterForUpdate(IUpdatable* object)
{
    if (object) {
        // Retail walks to the end of the list before inserting there.
        ListLink* position = updatables.root.next;
        while (&updatables.root != position)
            position = position->next;

        ListNode<IUpdatable*>* node =
            static_cast<ListNode<IUpdatable*>*>(CustomAlloc(sizeof(ListNode<IUpdatable*>)));
        node->value = object;
        ListLink* previous = updatables.root.previous;
        node->next = position;
        node->previous = previous;
        previous->next = node;
        updatables.root.previous = node;
    }
}

void Application::RegisterForDrawingInScene(IDrawable* drawable)
{
    if (drawable)
        sceneDrawables.push_back(drawable);
}
