// EventManager.cpp: one source for the retail translation unit EventManager.cpp
// (STT_FILE #16903), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the
// former EventManagerDestructor.cpp and EventManagerQueues.cpp units, EventManager::_trace from
// EventAccessors.cpp and EventManager::raise(const IEvent*) from ScriptStateForwarders.cpp.
// Functions appear in retail address order.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/scripting/EventManager.cpp:15,17. See src/game/world/WCH-LICENSE.txt. Partial Miami
// ABI view. WCH stores pending registrations and queued events in fixed arrays; Miami replaces
// them with STLport lists (GameAllocator nodes from CustomAlloc/CustomFree): the event-ID ->
// receiver-list map at +4, the queued-event list at +28, the pending-registration list at +36
// and the dispatch depth at +44. IUpdatable::update is declared out of line, so its vtable
// stays external.
//
// The STLport view keeps the library's iterator shape: an iterator has a user copy
// constructor, a const_iterator is trivially copyable, and comparisons take a const_iterator
// by value. The compare operand order and the jump threading in retail depend on it.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int type);

inline void* operator new(unsigned int, void* place) { return place; }

template<class T> class GameAllocator {
public:
    T* allocate(unsigned int count) { return static_cast<T*>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T* pointer, unsigned int) { CustomFree(pointer, 0); }
};

// ---------------------------------------------------------------------------
// STLport view

namespace stlp_priv {

struct _List_node_base {
    _List_node_base* _M_next;
    _List_node_base* _M_prev;
};

template<class T> struct _List_node : _List_node_base {
    T _M_data;
};

struct _Rb_tree_node_base {
    bool _M_color;
    _Rb_tree_node_base* _M_parent;
    _Rb_tree_node_base* _M_left;
    _Rb_tree_node_base* _M_right;
};

template<class Value> struct _Rb_tree_node : _Rb_tree_node_base {
    Value _M_value_field;
};

} // namespace stlp_priv

namespace std {

template<class T> class allocator;

template<class T> struct less {
    bool operator()(const T& x, const T& y) const { return x < y; }
};

template<class First, class Second> struct pair {
    typedef First first_type;

    First first;
    Second second;
};

template<class T> struct _Nonconst_traits;
template<class T> struct _Const_traits {
    typedef const T& reference;
    typedef _Const_traits<T> _ConstTraits;
    typedef _Nonconst_traits<T> _NonConstTraits;
};
template<class T> struct _Nonconst_traits {
    typedef T& reference;
    typedef _Const_traits<T> _ConstTraits;
    typedef _Nonconst_traits<T> _NonConstTraits;
};

struct _List_iterator_base {
    stlp_priv::_List_node_base* _M_node;

    _List_iterator_base(stlp_priv::_List_node_base* node) : _M_node(node) {}
    void _M_incr() { _M_node = _M_node->_M_next; }
};

template<class T, class Traits> struct _List_iterator : _List_iterator_base {
    typedef _List_iterator<T, typename Traits::_NonConstTraits> iterator;
    typedef _List_iterator<T, typename Traits::_ConstTraits> const_iterator;

    explicit _List_iterator(stlp_priv::_List_node_base* node) : _List_iterator_base(node) {}
    // Copy constructor of iterator, conversion from iterator for const_iterator.
    _List_iterator(const iterator& other) : _List_iterator_base(other._M_node) {}

    typename Traits::reference operator*() const
    {
        return static_cast<stlp_priv::_List_node<T>*>(_M_node)->_M_data;
    }
    _List_iterator& operator++()
    {
        _M_incr();
        return *this;
    }
    bool operator==(const_iterator other) const { return _M_node == other._M_node; }
    bool operator!=(const_iterator other) const { return _M_node != other._M_node; }
};

template<class Iterator> inline int distance(Iterator first, const Iterator& last)
{
    int count = 0;
    while (first != last) {
        ++first;
        ++count;
    }
    return count;
}

template<class T, class Alloc> class list {
    typedef stlp_priv::_List_node_base NodeBase;
    typedef stlp_priv::_List_node<T> Node;

public:
    typedef _List_iterator<T, _Nonconst_traits<T> > iterator;
    typedef _List_iterator<T, _Const_traits<T> > const_iterator;

    list() { _M_node._M_prev = _M_node._M_next = &_M_node; }
    ~list() { clear(); }

    iterator begin() { return iterator(_M_node._M_next); }
    iterator end() { return iterator(&_M_node); }
    const_iterator begin() const { return const_iterator(_M_node._M_next); }
    const_iterator end() const { return const_iterator(const_cast<NodeBase*>(&_M_node)); }
    bool empty() const { return _M_node._M_next == &_M_node; }
    unsigned int size() const { return distance(begin(), end()); }
    T& front() { return *begin(); }

    iterator insert(iterator position, const T& value)
    {
        Node* node = static_cast<Node*>(CustomAlloc(sizeof(Node)));
        new (&node->_M_data) T(value);
        NodeBase* next = position._M_node;
        NodeBase* previous = next->_M_prev;
        node->_M_next = next;
        node->_M_prev = previous;
        previous->_M_next = node;
        next->_M_prev = node;
        return iterator(node);
    }
    void push_back(const T& value) { insert(end(), value); }

    iterator erase(iterator position)
    {
        NodeBase* next = position._M_node->_M_next;
        NodeBase* previous = position._M_node->_M_prev;
        Node* node = static_cast<Node*>(position._M_node);
        previous->_M_next = next;
        next->_M_prev = previous;
        GameAllocator<Node>().deallocate(node, 1);
        return iterator(next);
    }
    void pop_front() { erase(begin()); }

    void clear()
    {
        Node* current = static_cast<Node*>(_M_node._M_next);
        while (current != &_M_node) {
            Node* node = current;
            current = static_cast<Node*>(current->_M_next);
            GameAllocator<Node>().deallocate(node, 1);
        }
        _M_node._M_next = &_M_node;
        _M_node._M_prev = &_M_node;
    }

private:
    NodeBase _M_node;
};

} // namespace std

namespace stlp_priv {

template<class Pair> struct _Select1st {
    const typename Pair::first_type& operator()(const Pair& value) const { return value.first; }
};

template<class T> struct _MapConstTraitsT;
template<class T> struct _MapTraitsT {
    typedef T& reference;
    typedef T* pointer;
    typedef _MapConstTraitsT<T> _ConstTraits;
    typedef _MapTraitsT<T> _NonConstTraits;
};
template<class T> struct _MapConstTraitsT {
    typedef const T& reference;
    typedef const T* pointer;
    typedef _MapConstTraitsT<T> _ConstTraits;
    typedef _MapTraitsT<T> _NonConstTraits;
};

struct _Rb_tree_base_iterator {
    _Rb_tree_node_base* _M_node;

    _Rb_tree_base_iterator(_Rb_tree_node_base* node) : _M_node(node) {}
};

template<class Value, class Traits> struct _Rb_tree_iterator : _Rb_tree_base_iterator {
    typedef _Rb_tree_iterator<Value, typename Traits::_NonConstTraits> iterator;
    typedef _Rb_tree_iterator<Value, typename Traits::_ConstTraits> const_iterator;

    explicit _Rb_tree_iterator(_Rb_tree_node_base* node) : _Rb_tree_base_iterator(node) {}
    // Copy constructor of iterator, conversion from iterator for const_iterator.
    _Rb_tree_iterator(const iterator& other) : _Rb_tree_base_iterator(other._M_node) {}

    typename Traits::reference operator*() const
    {
        return static_cast<_Rb_tree_node<Value>*>(_M_node)->_M_value_field;
    }
    typename Traits::pointer operator->() const { return &(operator*()); }
    bool operator==(const_iterator other) const { return _M_node == other._M_node; }
    bool operator!=(const_iterator other) const { return _M_node != other._M_node; }
};

template<class Key, class Compare, class Value, class KeyOfValue, class Traits, class Alloc>
class _Rb_tree {
    typedef _Rb_tree_node_base* BasePtr;

public:
    typedef _Rb_tree_iterator<Value, Traits> iterator;

    _Rb_tree()
    {
        _M_header._M_parent = 0;
        _M_header._M_left = &_M_header;
        _M_header._M_right = &_M_header;
        _M_header._M_color = false;
        _M_node_count = 0;
    }
    ~_Rb_tree() { clear(); }

    iterator end() { return iterator(&_M_header); }

    iterator find(const Key& key) { return iterator(_M_find(key)); }

    void erase(iterator position);

    unsigned int erase_unique(const Key& key)
    {
        BasePtr y = _M_find(key);
        if (y != &_M_header) {
            erase(iterator(y));
            return 1;
        }
        return 0;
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
    static const Key& _S_key(BasePtr node)
    {
        return static_cast<_Rb_tree_node<Value>*>(node)->_M_value_field.first;
    }

    BasePtr _M_find(const Key& key) const
    {
        BasePtr y = const_cast<BasePtr>(&_M_header);
        BasePtr x = _M_header._M_parent;
        while (x != 0) {
            if (!Compare()(_S_key(x), key)) {
                y = x;
                x = x->_M_left;
            } else {
                x = x->_M_right;
            }
        }
        if (y != &_M_header) {
            if (Compare()(key, _S_key(y)))
                y = const_cast<BasePtr>(&_M_header);
        }
        return y;
    }

    _Rb_tree_node_base _M_header;
    unsigned int _M_node_count;
    Compare _M_key_compare;
};

} // namespace stlp_priv

namespace std {

template<class Key, class T, class Compare, class Alloc> class map {
public:
    typedef pair<const Key, T> value_type;
    typedef stlp_priv::_Rb_tree<Key, Compare, value_type, stlp_priv::_Select1st<value_type>,
                                stlp_priv::_MapTraitsT<value_type>, Alloc> Tree;
    typedef typename Tree::iterator iterator;

    iterator end() { return _M_t.end(); }
    iterator find(const Key& key) { return _M_t.find(key); }
    unsigned int erase(const Key& key) { return _M_t.erase_unique(key); }
    template<class KT> T& operator[](const KT& key);

private:
    Tree _M_t;
};

} // namespace std

// ---------------------------------------------------------------------------

class EventManager;

class IEvent {
public:
    enum { MouseButton = 2, MouseWheel = 3 };

    explicit IEvent(int eventID) : eventID(eventID) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;                                          // +8

private:
    int eventID;                            // +4
};

class EvMouseButton : public IEvent {
public:
    EvMouseButton(int button, bool pressed, short x, short y)
        : IEvent(MouseButton), button(button), pressed(pressed), x(x), y(y)
    {
    }

    int button;                             // +8
    bool pressed;                           // +12
    short x;                                // +14
    short y;                                // +16
};

class EvMouseWheel : public IEvent {
public:
    explicit EvMouseWheel(int delta) : IEvent(MouseWheel), delta(delta) {}

    int delta;                              // +8
};

namespace glitch {
struct SEvent {
    struct SKeyInput {
        int Char;                           // +0
        int Key;                            // +4
        bool PressedDown;                   // +8
        bool Shift;                         // +9
        bool Control;                       // +10
    };
};
}

class DebugConsole {
public:
    static DebugConsole* getInstance();
    void onKeyboardEvent(glitch::SEvent::SKeyInput input);
};

// Retail shares these strings with Application.cpp, so each names its own section.
static const char kInputDeviceMessage[]
    __attribute__((section(".rodata._ZL19kInputDeviceMessage"), aligned(4))) = "%s(%d): %s - %s";
static const char kInputDeviceHeader[]
    __attribute__((section(".rodata._ZL18kInputDeviceHeader"), aligned(4))) =
    "..\\..\\..\\project_vs2008/..\\lib\\glf\\include/glf/input/inputDevice.h";
static const char kInputDeviceCheck[]
    __attribute__((section(".rodata._ZL17kInputDeviceCheck"), aligned(4))) = "idx >= mNum";

// The static local `sCheck` of InputPrimitiveArray<Cursor>::operator[]. The library keeps the copy
// from Application.cpp, so this file only declares it.
extern "C" bool _ZZN3glf11InputDevice19InputPrimitiveArrayINS_6CursorEEixEjE6sCheck;

namespace glf {

class Console {
public:
    static void Println(const char* format, ...);
};

// glf::SmplButton. SmplButton::UpdateFrame (0x511df4) shows the bit fields.
struct SmplButton {
    bool IsDown() const { return isDown; }
    bool WasDown() const { return wasDown; }

    unsigned short value;                   // +0
    unsigned short isDown : 1;              // +2
    unsigned short wasDown : 1;
    unsigned short isRepeating : 1;
    unsigned short frames : 13;
};

struct Cursor {
    unsigned char unobserved00[6];
    short x;                                // +6
    short y;                                // +8
};

class InputDevice {
public:
    template<class T> struct InputPrimitiveArray {
        // Reports the first out-of-range index, then clamps it.
        T& operator[](unsigned int idx)
        {
            bool& sCheck = _ZZN3glf11InputDevice19InputPrimitiveArrayINS_6CursorEEixEjE6sCheck;
            if (idx >= mNum && !sCheck) {
                Console::Println(kInputDeviceMessage, kInputDeviceHeader, 258, __FUNCTION__, kInputDeviceCheck);
                sCheck = true;
            }
            if (idx > mNum)
                idx = mNum;
            return mData[idx];
        }

        unsigned int mNum;                  // +0
        T* mData;                           // +4
    };
};

// The library holds the copy from Application.cpp.
extern template Cursor& InputDevice::InputPrimitiveArray<Cursor>::operator[](unsigned int);

class Keyboard : public InputDevice {
public:
    // glf key codes used by the game.
    enum Code { KeyA = 10, KeyF1 = 40, KeyF12 = 51, KeyNumpad0 = 56, KeyNumpad9 = 65 };

    unsigned char unobserved00[0x58];
    SmplButton keys[96];                    // +0x58, up to the mouse that follows
    const SmplButton& GetKey(int k) const { return keys[k]; }
};

class Mouse : public InputDevice {
public:
    unsigned char unobserved00[0x14];
    InputPrimitiveArray<Cursor> cursors;    // +0x14
    unsigned char unobserved1c[0x60 - 0x1c];
    SmplButton left;                        // +0x60
    SmplButton wheelDown;                   // +0x64
    SmplButton wheelUp;                     // +0x68
};

class InputManager {
public:
    Keyboard& GetKeyboard(unsigned int index);
    Mouse& GetMouse(unsigned int index);
};

} // namespace glf

class IEventReceiver {
public:
    virtual ~IEventReceiver();
    virtual void onEvent(const IEvent* event, const EventManager* manager);  // +8
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double dt);
};

typedef std::list<IEventReceiver*, GameAllocator<IEventReceiver*> > ReceiverList;
typedef std::map<int, ReceiverList, std::less<int>, std::allocator<std::pair<const int, ReceiverList> > >
    ReceiverMap;

class EventManager : public IUpdatable {
public:
    EventManager();
    virtual ~EventManager();
    virtual void update(double dt);

    static EventManager* setup();
    static EventManager* s_eventManager;
    void _trace(const char* text) const;
    void raiseAsync(const IEvent* event) const;
    bool detach(int eventID, IEventReceiver* receiver);
    bool attach(int eventID, IEventReceiver* receiver);
    void raise(const IEvent& event);
    void raise(const IEvent* event);
    void updateEvents(glf::InputManager& inputManager);
    void refresh();

private:
    struct Registration {
        Registration(int eventID, IEventReceiver* receiver, bool isAttach)
            : eventID(eventID), receiver(receiver), isAttach(isAttach) {}
        int eventID;              // +0
        IEventReceiver* receiver; // +4
        bool isAttach;            // +8
    };
    typedef std::list<const IEvent*, GameAllocator<const IEvent*> > EventList;
    typedef std::list<Registration, GameAllocator<Registration> > RegistrationList;

    bool _attach(int eventID, IEventReceiver* receiver);
    bool _detach(int eventID, IEventReceiver* receiver);

    ReceiverMap receivers;                          // +4
    mutable EventList queuedEvents;                 // +28
    RegistrationList pendingRegistrations;          // +36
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

// The instance lives in this function's static storage.
EventManager* EventManager::setup()
{
    static EventManager e;
    return &e;
}

bool EventManager::_attach(int eventID, IEventReceiver* receiver)
{
    ReceiverMap::iterator entry = receivers.find(eventID);
    if (entry == receivers.end()) {
        receivers[eventID].push_back(receiver);
    } else {
        for (ReceiverList::iterator it = entry->second.begin(); it != entry->second.end(); ++it) {
            if (*it == receiver)
                return false;
        }
        entry->second.push_back(receiver);
    }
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
                if (list.empty())
                    receivers.erase(eventID);
                return true;
            }
        }
    }
    return false;
}

// Applies the queued registrations once no event is being dispatched.
void EventManager::refresh()
{
    if (dispatchDepth > 0)
        return;
    for (RegistrationList::iterator it = pendingRegistrations.begin();
         it != pendingRegistrations.end(); ++it) {
        if ((*it).isAttach)
            _attach((*it).eventID, (*it).receiver);
        else
            _detach((*it).eventID, (*it).receiver);
    }
    pendingRegistrations.clear();
}

void EventManager::raise(const IEvent& event)
{
    refresh();
    ++dispatchDepth;
    ReceiverMap::iterator entry = receivers.find(event.getEventID());
    if (entry != receivers.end()) {
        ReceiverList& list = entry->second;
        for (ReceiverList::iterator it = list.begin(); it != list.end(); ++it)
            (*it)->onEvent(&event, this);
    }
    --dispatchDepth;
}

void EventManager::raise(const IEvent* event)
{
    raise(*event);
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

// Clears the queued-event list; the member lists and the receiver map are then destroyed.
EventManager::~EventManager()
{
    queuedEvents.clear();
}

EventManager* EventManager::s_eventManager = EventManager::setup();

// Polls the glf devices: mouse events go to the receivers, key events to the debug console.
void EventManager::updateEvents(glf::InputManager& inputManager)
{
    glf::Keyboard& keyboard = inputManager.GetKeyboard(0);
    glf::Mouse& mouse = inputManager.GetMouse(0);
    DebugConsole* console = DebugConsole::getInstance();

    if (mouse.wheelUp.IsDown() && !mouse.wheelUp.WasDown())
        raise(EvMouseWheel(1));
    else if (mouse.wheelDown.IsDown() && !mouse.wheelDown.WasDown())
        raise(EvMouseWheel(-1));

    short x = mouse.cursors[0].x;
    short y = mouse.cursors[0].y;
    if (mouse.left.IsDown() && !mouse.left.WasDown())
        raise(EvMouseButton(1, true, x, y));

    glitch::SEvent::SKeyInput input;
    for (int i = glf::Keyboard::KeyF1; i < glf::Keyboard::KeyF12; ++i) {
        const glf::SmplButton& key = keyboard.GetKey(i);
        bool pressed = key.IsDown();
        input.Char = 0;
        input.Key = i - glf::Keyboard::KeyF1 + 0x70;
        input.Control = false;
        input.Shift = false;
        if (pressed || key.WasDown()) {
            input.PressedDown = pressed;
            console->onKeyboardEvent(input);
        }
    }
    for (int i = glf::Keyboard::KeyNumpad0; i < glf::Keyboard::KeyNumpad9; ++i) {
        const glf::SmplButton& key = keyboard.GetKey(i);
        bool pressed = key.IsDown();
        input.Char = i - glf::Keyboard::KeyNumpad0 + '0';
        input.Key = i - glf::Keyboard::KeyNumpad0 + 0x60;
        input.Control = false;
        input.Shift = false;
        if (pressed || key.WasDown()) {
            input.PressedDown = pressed;
            console->onKeyboardEvent(input);
        }
    }
    for (int i = '0'; i < '9'; ++i) {
        const glf::SmplButton& key = keyboard.GetKey(i - '0');
        bool pressed = key.IsDown();
        input.Char = i;
        input.Key = i;
        input.Control = false;
        input.Shift = false;
        if (pressed || key.WasDown()) {
            input.PressedDown = pressed;
            console->onKeyboardEvent(input);
        }
    }
    for (int i = glf::Keyboard::KeyA; i < glf::Keyboard::KeyA + 'z' - 'a'; ++i) {
        const glf::SmplButton& key = keyboard.GetKey(i);
        bool pressed = key.IsDown();
        input.Char = i - glf::Keyboard::KeyA + 'a';
        input.Key = i - glf::Keyboard::KeyA + 'A';
        input.Control = false;
        input.Shift = false;
        if (pressed || key.WasDown()) {
            input.PressedDown = pressed;
            console->onKeyboardEvent(input);
        }
    }
    int keys[8][2] = {
        {69, 106}, {68, 111}, {67, 109}, {66, 107}, // numpad * / - +
        {39, 37}, {37, 39}, {38, 40}, {36, 38},     // left, right, down, up
    };
    for (int i = 0; i < 8; ++i) {
        const glf::SmplButton& key = keyboard.GetKey(keys[i][0]);
        bool pressed = key.IsDown();
        input.Char = 0;
        input.Key = keys[i][1];
        input.Control = false;
        input.Shift = false;
        if (pressed || key.WasDown()) {
            input.PressedDown = pressed;
            console->onKeyboardEvent(input);
        }
    }
}
