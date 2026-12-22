// Reconstructed from Miami retail assembly.
// Application::onEvent forwards glitch input events to the registered
// receivers, the debug console and the game event manager.

namespace glitch {

struct SEvent {
    struct SMouseInput {
        int X;                              // +8
        int Y;                              // +12
        float Wheel;                        // +16
        int Event;                          // +20
    };

    struct SKeyInput {
        int Key;                            // +8
        int Char;                           // +12
        bool PressedDown;                   // +16
        bool Shift;                         // +17
        bool Control;                       // +18
    };

    int EventType;
    int unknown04;
    union {
        SMouseInput MouseInput;
        SKeyInput KeyInput;
    };
};

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual bool onEvent(const SEvent& event) = 0;
};

namespace video {

class IVideoDriver {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void slot03();
    virtual void slot04();
    virtual void slot05();
    virtual void slot06();
    virtual void slot07();
    virtual void slot08();
    virtual void slot09();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void setFeature(unsigned int feature, bool enable); // +0x80

    unsigned char unknown004[136 - 4];
    unsigned int features;                  // +136
};

}
}

class IEvent {
public:
    explicit IEvent(int category) : category(category) {}
    virtual void slot00();

    int category;                           // +4
};

class EvKeyboard : public IEvent {
public:
    virtual void slot00();

    EvKeyboard(int key, int character, bool pressed, bool shift, bool control)
        : IEvent(0), key(key), character(character), pressed(pressed), shift(shift), control(control),
          unknown13(false)
    {
    }

    int key;                                // +8
    int character;                          // +12
    bool pressed;                           // +16
    bool shift;                             // +17
    bool control;                           // +18
    bool unknown13;                         // +19
};

class EvMouseButton : public IEvent {
public:
    virtual void slot00();

    EvMouseButton(int button, bool pressed, short x, short y)
        : IEvent(2), button(button), pressed(pressed), x(x), y(y)
    {
    }

    int button;                             // +8
    bool pressed;                           // +12
    short x;                                // +14
    short y;                                // +16
};

class EvMouseWheel : public IEvent {
public:
    virtual void slot00();

    explicit EvMouseWheel(int delta) : IEvent(3), delta(delta) {}

    int delta;                              // +8
};

class EventManager {
public:
    void raise(const IEvent& event);

    static EventManager* s_eventManager;
};

class DebugConsole {
public:
    static DebugConsole* getInstance();
    void onKeyboardEvent(glitch::SEvent::SKeyInput input);
};

struct ListNodeBase {
    ListNodeBase* next;
    ListNodeBase* prev;
};

struct ReceiverNode : ListNodeBase {
    glitch::IEventReceiver* receiver;
};

struct ReceiverIterator {
    ListNodeBase* node;

    explicit ReceiverIterator(ListNodeBase* n) : node(n) {}
    glitch::IEventReceiver* operator*() const { return static_cast<ReceiverNode*>(node)->receiver; }
    ReceiverIterator& operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator==(const ReceiverIterator& other) const { return node == other.node; }
    bool operator!=(const ReceiverIterator& other) const { return !(*this == other); }
};

struct ReceiverList {
    ListNodeBase head;

    ReceiverIterator begin() { return ReceiverIterator(head.next); }
    ReceiverIterator end() { return ReceiverIterator(&head); }
};

namespace glf {

class App {
public:
    virtual ~App();

private:
    unsigned char unknown00004[0x17998 - 4];
};

}

class Device {
public:
    unsigned char unknown00[16];
    glitch::video::IVideoDriver* videoDriver; // +16
};

class Application : public glf::App, public glitch::IEventReceiver {
public:
    virtual ~Application();
    virtual bool onEvent(const glitch::SEvent& event);

private:
    unsigned char unknown1799c[0x179b4 - 0x1799c];
    ReceiverList receivers;                 // +0x179b4
    Device* device;                         // +0x179bc
};

bool Application::onEvent(const glitch::SEvent& event)
{
    bool handled = false;
    for (ReceiverIterator it = receivers.begin(); it != receivers.end(); ++it)
        handled |= (*it)->onEvent(event);

    if (event.EventType == 2) {
        DebugConsole::getInstance()->onKeyboardEvent(event.KeyInput);
        if (event.KeyInput.Key == 98 && event.KeyInput.PressedDown) {
            glitch::video::IVideoDriver* driver = device->videoDriver;
            driver->setFeature(256, !((driver->features >> 8) & 1));
        }
        EventManager::s_eventManager->raise(EvKeyboard(event.KeyInput.Key, event.KeyInput.Char,
                                                       event.KeyInput.PressedDown, event.KeyInput.Shift,
                                                       event.KeyInput.Control));
        handled = true;
    } else if (event.EventType == 1) {
        switch (event.MouseInput.Event) {
        case 2:
        case 5:
            EventManager::s_eventManager->raise(
                EvMouseButton(1, event.MouseInput.Event == 2, event.MouseInput.X, event.MouseInput.Y));
            break;
        case 7:
            EventManager::s_eventManager->raise(EvMouseWheel((int)event.MouseInput.Wheel));
            break;
        }
        handled = true;
    }
    return handled;
}
