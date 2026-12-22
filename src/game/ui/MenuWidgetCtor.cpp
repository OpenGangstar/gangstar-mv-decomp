// MenuWidget constructor. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// The Miami constructor hides the found character through its visible byte at +171.

namespace gameswf {

struct character {
    unsigned char unknown0[171];
    bool visible;  // 171
};

}  // namespace gameswf

class RenderFX {
public:
    gameswf::character* Find(const char* name);
    void SetVisible(const char* name, bool visible);
    void GotoFrame(gameswf::character* character, int frame, bool play);
};

class MenuState;

class MenuManager {
public:
    static MenuManager* getInstance();

    unsigned char unknown0[180];
    RenderFX* renderFX;  // 180
};

class MenuWidget {
public:
    MenuWidget(const char* name);
    virtual ~MenuWidget();

protected:
    gameswf::character* character;  // 4
    RenderFX* renderFX;             // 8
    MenuState* listener;            // 12
    bool visible;                   // 16
    bool enabled;                   // 17
};

MenuWidget::MenuWidget(const char* name)
    : character(0), renderFX(MenuManager::getInstance()->renderFX), listener(0),
      visible(false), enabled(true)
{
    character = MenuManager::getInstance()->renderFX->Find(name);
    if (character)
        character->visible = visible;
}
