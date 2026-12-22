// Widgets::Objective::Show. Reconstructed from Miami retail assembly; class
// shape follows gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp (see src/game/rendering/WCH-LICENSE.txt).
// Each frame label and path is a named array so that it gets its own
// .rodata section.

namespace gameswf {
struct character;
}

class RenderFX {
public:
    void GotoFrame(gameswf::character* character, const char* frame, bool play);
    void GotoFrame(const char* path, const char* frame, bool play);
};

class MenuState;

class MenuWidget {
public:
    virtual ~MenuWidget();
    virtual void Show();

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

class Objective : public MenuWidget {
public:
    virtual ~Objective();
    virtual void Show();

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

}  // namespace Widgets
