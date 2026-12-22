// Widgets::Tutorial and BlockingTutorial constructors.
// Class shapes adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp; see src/game/rendering/WCH-LICENSE.txt.
// Field offsets and initial values are from Miami retail assembly.

class RenderFX;
class MenuState;

namespace gameswf {
struct character;
}

class MenuWidget {
public:
    MenuWidget(const char* name);
    virtual ~MenuWidget();

protected:
    gameswf::character* character;  // +4
    RenderFX* renderFX;             // +8
    MenuState* listener;            // +12
    bool visible;                   // +16
    bool enabled;                   // +17
};

namespace Widgets {

class Tutorial : public MenuWidget {
public:
    explicit Tutorial(const char* name);
    virtual ~Tutorial();

protected:
    int textId;          // +20
    int unknown24;       // +24
    int unknown28;       // +28
    int frame;           // +32
    bool cursorPressed;  // +36
    int unknown40;       // +40
};

Tutorial::Tutorial(const char* name)
    : MenuWidget(name), textId(-1), unknown24(0), unknown28(0), frame(75), cursorPressed(false),
      unknown40(0)
{
}

static const char widgetTutoBlockName[] = "widgetTutoBlock";

class BlockingTutorial : public Tutorial {
public:
    BlockingTutorial();
    virtual ~BlockingTutorial();
};

BlockingTutorial::BlockingTutorial() : Tutorial(widgetTutoBlockName)
{
    frame = 89;
}

}  // namespace Widgets
