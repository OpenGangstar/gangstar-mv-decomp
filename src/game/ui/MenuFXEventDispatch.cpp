// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/menufx.cpp:525, :532, :744. See
// src/game/rendering/WCH-LICENSE.txt.

namespace gameswf {
class character;
}

namespace RenderFX {
class Event {
public:
    gameswf::character* character;  // +0
};
}  // namespace RenderFX

// RenderFX is MenuFX's primary base (256 bytes). The event-handler interface
// sits at +256, so overriding its members makes GCC emit the retail
// _ZThn256_ thunks.
class RenderFXBase {
public:
    virtual ~RenderFXBase();

private:
    unsigned char unobserved4[252];
};

class RenderFXEventHandler {
public:
    virtual void OnEvent(RenderFX::Event& event) = 0;
    virtual void OnFSCommand(const char* command, const char* args) = 0;
    virtual bool CanHandleEvent(RenderFX::Event& event) = 0;
};

class MenuFX : public RenderFXBase, public RenderFXEventHandler {
public:
    virtual ~MenuFX();

    // Miami primary vtable order; slots 9 and 10 are unidentified additions,
    // placing OnEvent/OnFSCommand/CanHandleEvent at +44/+48/+52.
    class State {
    public:
        virtual ~State();
        virtual void Create();
        virtual void Show();
        virtual void Hide();
        virtual void GotFocus();
        virtual void LostFocus();
        virtual void Update();
        virtual void Update(int elapsed);
        virtual void UnknownSlot9();
        virtual void UnknownSlot10();
        virtual void OnEvent(RenderFX::Event& event);
        virtual void OnFSCommand(const char* command, const char* args);
        virtual bool CanHandleEvent(RenderFX::Event& event);
    };

    virtual void OnEvent(RenderFX::Event& event);
    virtual void OnFSCommand(const char* command, const char* args);
    virtual bool CanHandleEvent(RenderFX::Event& event);
    State* GetStateHandler(gameswf::character* character);

private:
    struct StateStack {
        State** elements;
        int size;
    };

    unsigned char unobserved260[16];
    StateStack stateStack;  // +276
};

bool MenuFX::CanHandleEvent(RenderFX::Event& event)
{
    if (stateStack.size > 0)
        return GetStateHandler(event.character)->CanHandleEvent(event);
    return true;
}

void MenuFX::OnEvent(RenderFX::Event& event)
{
    if (stateStack.size > 0)
        GetStateHandler(event.character)->OnEvent(event);
}

void MenuFX::OnFSCommand(const char* command, const char* args)
{
    int count = stateStack.size;
    if (count > 0) {
        --count;
        stateStack.elements[count]->OnFSCommand(command, args);
    }
}
