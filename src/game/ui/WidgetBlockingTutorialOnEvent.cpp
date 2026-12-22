// Adapted from OpenGangstar/gangstar-wch-decomp, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp,
// src/game/ui/MenuState.h and src/game/rendering/RenderFX.h.
// WCH original contributions are under the MIT terms in ../rendering/WCH-LICENSE.txt.
// Miami Widgets::BlockingTutorial::OnEvent.
// One retail string per translation unit keeps the local read-only data
// identical to retail.

extern "C" int strcmp(const char* a, const char* b);
extern "C" char* strstr(const char* haystack, const char* needle);

namespace gameswf {
class character;
}

class RenderFX {
public:
    struct Event {
        int unknown0;
        const char* name;  // +4
        int type;          // +8
        unsigned char unobserved12[24];
        bool handled;      // +36
    };
};

class MenuWidget;

class MenuState {
public:
    virtual ~MenuState();
    virtual void Create();
    virtual void Show();
    virtual void Hide();
    virtual void GotFocus();
    virtual void LostFocus();
    virtual void Update();
    virtual void Update(int elapsed);
    virtual void UpdateBackground();
    virtual void UpdateBackground(int elapsed);
    virtual void OnEvent(RenderFX::Event& event);
    virtual void OnFSCommand(const char* command, const char* args);
    virtual bool CanHandleEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    virtual bool Notify(const MenuWidget* widget, int event);  // +60
};

class MenuWidget {
public:
    virtual bool AutoHide() const;
    virtual void Show();
    virtual void Hide(bool animate);
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

protected:
    gameswf::character* character;  // +4
    RenderFX* renderFX;             // +8
    MenuState* listener;            // +12

private:
    bool visible;  // +16
    bool enabled;  // +17
};

namespace glitch {
namespace core {
template <class T>
class vector3d;
}
}  // namespace glitch

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);
};

namespace Widgets {

class Tutorial : public MenuWidget {
public:
    virtual void OnEvent(RenderFX::Event& event);
};

class BlockingTutorial : public Tutorial {
public:
    virtual void OnEvent(RenderFX::Event& event);
};

void BlockingTutorial::OnEvent(RenderFX::Event& event)
{
    Tutorial::OnEvent(event);
    if (!event.handled && event.type == 6 && strcmp(event.name, "btnOk") == 0) {
        SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
        if (listener)
            listener->Notify(this, 1);
        event.handled = true;
    }
}

}  // namespace Widgets
