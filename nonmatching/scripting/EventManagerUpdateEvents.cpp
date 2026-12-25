// EventManager::updateEvents (0x371264, 776 bytes): nonmatching.
// Excerpt for src/game/scripting/EventManager.cpp (unit tu-event-manager). These classes
// replace the IEvent view there, and the class needs
// `void updateEvents(glf::InputManager& input);`. See the .md file.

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
        T& operator[](unsigned int idx)
        {
            static bool sCheck = false;
            if (idx >= mNum && !sCheck) {
                Console::Println("%s(%d): %s - %s",
                                 "..\\..\\..\\project_vs2008/..\\lib\\glf\\include/glf/input/inputDevice.h",
                                 258, __FUNCTION__, "idx >= mNum");
                sCheck = true;
            }
            return mData[mNum > idx ? idx : mNum];
        }

        unsigned int mNum;                  // +0
        T* mData;                           // +4
    };
};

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
