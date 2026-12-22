// MenuFX constructors. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/menufx.cpp:792
// (see src/game/rendering/WCH-LICENSE.txt). Class shape follows the matched
// MenuFXDestructors.cpp; offsets are from Miami retail assembly.

namespace gameswf {
template <typename T>
class array {
public:
    array() : m_buffer(0), m_size(0), m_buffer_size(0) {}

    T* m_buffer;
    int m_size;
    int m_buffer_size;
};
}  // namespace gameswf

namespace gameswf {
class player_context;
}

class RenderFX {
public:
    struct Event;
    struct Cursor;

    class EventListener {
    public:
        virtual void OnEvent(Event& event) = 0;
        virtual void OnFSCommand(const char* command, const char* args) = 0;
        virtual bool CanHandleEvent(Event& event) = 0;
    };

    RenderFX();
    virtual ~RenderFX();
    virtual bool Load(const char* file, gameswf::player_context* context);
    virtual void Unload();
    virtual void Update(int elapsed, bool force);
    virtual void UpdateCursor(Cursor& cursor, int elapsed);

    void SetEventListener(EventListener* listener);

private:
    unsigned char unobserved4[252];
};

class MenuFX : public RenderFX, public RenderFX::EventListener {
public:
    class State;

    MenuFX();
    virtual void Unload();
    virtual ~MenuFX();
    virtual void Update(int elapsed, bool force);
    virtual void OnEvent(Event& event);
    virtual void OnFSCommand(const char* command, const char* args);
    virtual bool CanHandleEvent(Event& event);
    virtual void SetFocusDefault();
    virtual void PushMenu(const char* name);
    virtual void SwitchMenu(const char* name);
    virtual void PopMenu();

private:
    gameswf::array<State*> states;      // +260
    bool unknown272;
    gameswf::array<State*> stateStack;  // +276
    bool unknown288;
};

MenuFX::MenuFX() : unknown272(false), unknown288(false)
{
    SetEventListener(this);
}
