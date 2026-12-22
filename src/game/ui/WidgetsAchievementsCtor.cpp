// Widgets::Achievements constructor. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Same field initialisation as West Coast Hustle.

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

namespace Widgets {

class Achievements : public MenuWidget {
public:
    Achievements();
    virtual ~Achievements();

private:
    int unknown20;
    int unknown24;
    int unknown28;
    int unknown32;
    int unknown36;
    gameswf::character* animation;  // 40
    unsigned char unknown44[96];
    int unknown140;
};

static const char widgetAchievementsName[] = "widgetAchievements";
static const char widgetAchievementsAnimation[] = "widgetAchievements.content.anim";

Achievements::Achievements()
    : MenuWidget(widgetAchievementsName), unknown20(0), unknown24(-1),
      unknown28(0), unknown32(0), unknown36(-1), animation(0), unknown140(0)
{
    animation = renderFX->Find(widgetAchievementsAnimation);
    renderFX->GotoFrame(animation, 0, false);
}

}  // namespace Widgets
