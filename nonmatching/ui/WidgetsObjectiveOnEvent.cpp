// Widgets::Objective::Show and OnEvent. Reconstructed from Miami retail assembly; class
// shape follows gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp (see src/game/rendering/WCH-LICENSE.txt).
// Each frame label and path is a named array so that it gets its own
// .rodata section.

namespace gameswf {
struct character;
}

namespace glitch {
namespace core {
template <typename T>
class vector3d;
}
}  // namespace glitch

extern "C" int strcmp(const char* left, const char* right);

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);
};

class RenderFX {
public:
    struct Event {
        int unknown0;
        const char* characterName;  // +4
        int type;                   // +8
        unsigned char unknown12[24];
        bool consumed;              // +36
    };

    void GotoFrame(gameswf::character* character, const char* frame, bool play);
    void GotoFrame(const char* path, const char* frame, bool play);
};

class MenuState;

class MenuWidget {
public:
    virtual ~MenuWidget();
    virtual void Show();
    virtual void Hide(bool animate);
    virtual void Enable();
    virtual void Disable();
    virtual void UpdateLocalization();
    virtual void OnEvent(RenderFX::Event& event);

protected:
    gameswf::character* character;  // +4
    RenderFX* renderFX;             // +8
    MenuState* listener;            // +12
    bool visible;                   // +16
    bool enabled;                   // +17
};

namespace Widgets {

static const char frameOpen[] = "open";
static const char frameClose[] = "close";
static const char frameUp[] = "up";
static const char frameDown[] = "down";
static const char objectiveButtonPath[] = "widgetObjective.btnObjective";
static const char objectiveArrowPath[] = "widgetObjective.arrow";
// Retail's "btnObjective" label is the linker-merged tail of the button path.
static const char* const objectiveButtonLabel = objectiveButtonPath + sizeof("widgetObjective.") - 1;

enum { SOUND_MENU_TOGGLE = 95 };

class Objective : public MenuWidget {
public:
    virtual ~Objective();
    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);

private:
    int objectiveText;  // +20
    bool opened;        // +24
};

void Objective::Show()
{
    MenuWidget::Show();
    renderFX->GotoFrame(character, opened ? frameOpen : frameClose, false);
    renderFX->GotoFrame(objectiveButtonPath, opened ? frameOpen : frameClose, false);
    renderFX->GotoFrame(objectiveArrowPath, opened ? frameUp : frameDown, false);
}

void Objective::OnEvent(RenderFX::Event& event)
{
    MenuWidget::OnEvent(event);
    switch (event.type) {
    case 6:
        if (strcmp(event.characterName, objectiveButtonLabel) == 0) {
            SoundManager::getInstance()->fireAndForget(SOUND_MENU_TOGGLE, 0, false, 0);
            opened = !opened;
            renderFX->GotoFrame(character, opened ? frameOpen : frameClose, false);
            renderFX->GotoFrame(objectiveButtonPath, opened ? frameOpen : frameClose, false);
            renderFX->GotoFrame(objectiveArrowPath, opened ? frameUp : frameDown, false);
            UpdateLocalization();
            event.consumed = true;
        }
        break;
    }
}

}  // namespace Widgets
