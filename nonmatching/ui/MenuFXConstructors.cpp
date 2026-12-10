// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/menufx.cpp, RenderFX.h and src/game/ui/MenuState.h.
// MIT notice retained in wch-source/LICENSE and src/game/rendering/WCH-LICENSE.txt.

namespace gameswf {
class player_context;

template <class T>
class array {
public:
    array() : elements(0), size(0), capacity(0) {}
    ~array();

private:
    T* elements;
    int size;
    int capacity;
};
}

// This isolated declaration describes the verified layout and virtual order.
// Opaque bytes preserve the primary base's layout for the external constructor.
class RenderFX {
public:
    class Cursor;
    class Event;

    class EventListener {
    public:
        virtual void OnEvent(Event& event) = 0;
        virtual void OnFSCommand(const char* command, const char* args) = 0;
        virtual bool CanHandleEvent(Event& event);
    };

    RenderFX();
    virtual ~RenderFX();
    virtual void Load(const char* name, gameswf::player_context* context);
    virtual void Unload();
    virtual void Update(int elapsed, bool render);
    virtual void UpdateCursor(Cursor& cursor, int index);
    void SetEventListener(EventListener* listener);

private:
    unsigned char storage[252];
};

class MenuFX : public RenderFX, public RenderFX::EventListener {
public:
    class State;

    MenuFX();
    virtual ~MenuFX();
    virtual void Unload();
    virtual void Update(int elapsed, bool render);
    virtual void OnEvent(Event& event);
    virtual void OnFSCommand(const char* command, const char* args);
    virtual bool CanHandleEvent(Event& event);
    virtual void SetFocusDefault();
    virtual void PushMenu(const char* name);
    virtual void SwitchMenu(const char* name);
    virtual void PopMenu();

private:
    gameswf::array<State*> registeredStates;
    bool unknown272;
    gameswf::array<State*> stateStack;
    bool unknown288;
};

typedef char RenderFXMustOccupy256Bytes[sizeof(RenderFX) == 256 ? 1 : -1];
typedef char MenuFXMustOccupy292Bytes[sizeof(MenuFX) == 292 ? 1 : -1];

MenuFX::MenuFX() : unknown272(false), unknown288(false)
{
    SetEventListener(this);
}
