// Constructors of the simple Widgets::* menu widgets.
// Class shapes adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp; see src/game/rendering/WCH-LICENSE.txt.
// Field offsets and initial values are from Miami retail assembly. Each
// widget name is a named array so that it gets its own .rodata section.
// BackgroundMainMenu and BackgroundDemoBuy share the retail name "widgetBGMain".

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

static const char widgetHelpName[] = "widgetHelp";
static const char widgetGameSettingName[] = "widgetGameSetting";
static const char widgetLanguageName[] = "widgetLanguage";
static const char widgetCorruptionName[] = "widgetCorruption";

class Help : public MenuWidget {
public:
    Help();
    virtual ~Help();

private:
    int textId;  // +20
};

Help::Help() : MenuWidget(widgetHelpName), textId(-1)
{
}

class GameSetting : public MenuWidget {
public:
    GameSetting();
    virtual ~GameSetting();

private:
    int titleId;  // +20
    int valueId;  // +24
};

GameSetting::GameSetting() : MenuWidget(widgetGameSettingName), titleId(-1), valueId(-1)
{
}

class Language : public MenuWidget {
public:
    Language();
    virtual ~Language();

private:
    int selected;  // +20
};

Language::Language() : MenuWidget(widgetLanguageName), selected(0)
{
}

class Corruption : public MenuWidget {
public:
    Corruption();
    virtual ~Corruption();

private:
    int wantedLevel;  // +20
};

Corruption::Corruption() : MenuWidget(widgetCorruptionName), wantedLevel(0)
{
}


static const char widgetControlsName[] = "widgetControls";
static const char widgetVolumesName[] = "widgetVolumes";
static const char widgetMissionName[] = "widgetMission";
static const char widgetMoneyName[] = "widgetMoney";
static const char widgetArrowsName[] = "widgetArrows";
static const char widgetObjectiveName[] = "widgetObjective";
static const char widgetBlackBoxName[] = "widgetBlackBox";
static const char widgetAchievementName[] = "widgetAchievement";
static const char widgetTitleName[] = "widgetTitle";
static const char widgetContentBoxName[] = "widgetContentBox";
static const char topBarName[] = "topBar";
static const char widgetBGName[] = "widgetBG";
static const char widgetBuyName[] = "widgetBuy";
static const char widgetBGMainName[] = "widgetBGMain";

class Controls : public MenuWidget {
public:
    Controls();
    virtual ~Controls();

private:
    int selected;  // +20
    int pressedButton;  // +24
};

Controls::Controls() : MenuWidget(widgetControlsName), selected(-1), pressedButton(-1)
{
}

class Volumes : public MenuWidget {
public:
    Volumes();
    virtual ~Volumes();

private:
    int playlist;  // +20
};

Volumes::Volumes() : MenuWidget(widgetVolumesName), playlist(-2)
{
}

class Mission : public MenuWidget {
public:
    Mission();
    virtual ~Mission();

private:
    int unknown20;  // +20
    int unknown24;  // +24 (Available() reads the byte at +28)
};

Mission::Mission() : MenuWidget(widgetMissionName), unknown20(0), unknown24(0)
{
}

class Money : public MenuWidget {
public:
    Money();
    virtual ~Money();
};

Money::Money() : MenuWidget(widgetMoneyName)
{
}

class Arrows : public MenuWidget {
public:
    Arrows();
    virtual ~Arrows();

private:
    int currentPage;  // +20
    int pageCount;  // +24
};

Arrows::Arrows() : MenuWidget(widgetArrowsName), currentPage(0), pageCount(0)
{
}

class Objective : public MenuWidget {
public:
    Objective();
    virtual ~Objective();

private:
    int objectiveText;  // +20
    bool shown;  // +24
};

Objective::Objective() : MenuWidget(widgetObjectiveName), objectiveText(-1), shown(false)
{
}

class BlackBox : public MenuWidget {
public:
    BlackBox();
    virtual ~BlackBox();

private:
    int unknown20;  // +20
};

BlackBox::BlackBox() : MenuWidget(widgetBlackBoxName), unknown20(0)
{
}

class Achievement : public MenuWidget {
public:
    Achievement();
    virtual ~Achievement();

private:
    int titleId;  // +20
};

Achievement::Achievement() : MenuWidget(widgetAchievementName), titleId(-1)
{
}

class Title : public MenuWidget {
public:
    Title();
    virtual ~Title();

private:
    int textId;  // +20
};

Title::Title() : MenuWidget(widgetTitleName), textId(-1)
{
}

class ContentBox : public MenuWidget {
public:
    ContentBox();
    virtual ~ContentBox();
};

ContentBox::ContentBox() : MenuWidget(widgetContentBoxName)
{
}

class BlackTopBar : public MenuWidget {
public:
    BlackTopBar();
    virtual ~BlackTopBar();
};

BlackTopBar::BlackTopBar() : MenuWidget(topBarName)
{
}

class BackgroundInGame : public MenuWidget {
public:
    BackgroundInGame();
    virtual ~BackgroundInGame();
};

BackgroundInGame::BackgroundInGame() : MenuWidget(widgetBGName)
{
}

class DemoBuy : public MenuWidget {
public:
    DemoBuy();
    virtual ~DemoBuy();
};

DemoBuy::DemoBuy() : MenuWidget(widgetBuyName)
{
}

class BackgroundMainMenu : public MenuWidget {
public:
    BackgroundMainMenu();
    virtual ~BackgroundMainMenu();
};

BackgroundMainMenu::BackgroundMainMenu() : MenuWidget(widgetBGMainName)
{
}

class BackgroundDemoBuy : public MenuWidget {
public:
    BackgroundDemoBuy();
    virtual ~BackgroundDemoBuy();
};

BackgroundDemoBuy::BackgroundDemoBuy() : MenuWidget(widgetBGMainName)
{
}

}  // namespace Widgets
