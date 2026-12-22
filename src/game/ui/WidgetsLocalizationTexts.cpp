// Widgets::* text refresh members: UpdateLocalization overrides,
// GameSetting::ShowButtonOk, IGMenu::Disable and Volumes::SetPlaylist.
// Class shapes adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp; see src/game/rendering/WCH-LICENSE.txt.
// Text ids, field offsets and paths are from Miami retail assembly. Each path
// is a named array so that it gets its own .rodata section.

class StringManager {
public:
    const char* getString(int id) const;
};

class Application {
public:
    static Application* GetInstance();
    StringManager* GetStringManager() const { return stringManager; }

private:
    unsigned char unknownPrefix[0x179e0];
    StringManager* stringManager;  // +0x179e0
};

class RenderFX {
public:
    void SetText(const char* path, const char* text, bool html);
    void SetVisible(const char* path, bool visible);
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void setMenuFXText(const char* path, const char* text, bool html, bool fit);
};

class MenuState;

namespace gameswf {
struct character;
}

class MenuWidget {
public:
    virtual ~MenuWidget();
    virtual void Disable();
    virtual void UpdateLocalization();

protected:
    gameswf::character* character;  // +4
    RenderFX* renderFX;             // +8
    MenuState* listener;            // +12
    bool visible;                   // +16
    bool enabled;                   // +17
};

namespace Widgets {

static const char helpTextPath[] = "widgetHelp.text";
static const char titleTextPath[] = "widgetTitle.text";
static const char gameSettingTitlePath[] = "widgetGameSetting.txtTitle";
static const char gameSettingValuePath[] = "widgetGameSetting.txtValue";
static const char achievementLabelPath[] = "widgetAchievement.anim.txtAchievement";
static const char achievementNamePath[] = "widgetAchievement.anim.txtName";
static const char gameSettingOkPath[] = "widgetGameSetting.btnOk";
static const char gameSettingOkTextPath[] = "widgetGameSetting.btnOk.text";
static const char blockingTutorialOkTextPath[] = "widgetTutoBlock.group.btnOk.text";
static const char igMenuBackTextPath[] = "widgetIGMenu.btnBack.text";

enum {
    TEXT_ACHIEVEMENT = 0x30a9,
    TEXT_OK = 0x1030,
};

class Help : public MenuWidget {
public:
    virtual ~Help();
    virtual void UpdateLocalization();

private:
    int textId;  // +20
};

void Help::UpdateLocalization()
{
    if (textId != -1) {
        StringManager* strings = Application::GetInstance()->GetStringManager();
        renderFX->SetText(helpTextPath, strings->getString(textId), true);
    }
}

class Title : public MenuWidget {
public:
    virtual ~Title();
    virtual void UpdateLocalization();

private:
    int textId;  // +20
};

void Title::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    if (textId != -1) {
        StringManager* strings = Application::GetInstance()->GetStringManager();
        renderFX->SetText(titleTextPath, strings->getString(textId), true);
    }
}

class GameSetting : public MenuWidget {
public:
    virtual ~GameSetting();
    virtual void UpdateLocalization();
    void ShowButtonOk();

private:
    int titleId;  // +20
    int valueId;  // +24
};

void GameSetting::UpdateLocalization()
{
    StringManager* strings = Application::GetInstance()->GetStringManager();
    if (titleId != -1)
        renderFX->SetText(gameSettingTitlePath, strings->getString(titleId), true);
    if (valueId != -1)
        renderFX->SetText(gameSettingValuePath, strings->getString(valueId), true);
}

void GameSetting::ShowButtonOk()
{
    StringManager* strings = Application::GetInstance()->GetStringManager();
    renderFX->SetVisible(gameSettingOkPath, true);
    renderFX->SetText(gameSettingOkTextPath, strings->getString(TEXT_OK), true);
}

class Achievement : public MenuWidget {
public:
    virtual ~Achievement();
    virtual void UpdateLocalization();

private:
    int titleId;  // +20
};

void Achievement::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    renderFX->SetText(achievementLabelPath, strings->getString(TEXT_ACHIEVEMENT), true);
    renderFX->SetText(achievementNamePath, strings->getString(titleId), true);
}

class Tutorial : public MenuWidget {
public:
    virtual ~Tutorial();
    virtual void UpdateLocalization();
};

class BlockingTutorial : public Tutorial {
public:
    virtual ~BlockingTutorial();
    virtual void UpdateLocalization();
};

void BlockingTutorial::UpdateLocalization()
{
    Tutorial::UpdateLocalization();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    renderFX->SetText(blockingTutorialOkTextPath, strings->getString(TEXT_OK), true);
}

class IGMenu : public MenuWidget {
public:
    virtual ~IGMenu();
    virtual void Disable();

private:
    unsigned char unknown20[44];
    int backButtonText;  // +64
};

void IGMenu::Disable()
{
    MenuWidget::Disable();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    MenuManager::getInstance()->setMenuFXText(igMenuBackTextPath, strings->getString(backButtonText),
                                              true, false);
}

class Volumes : public MenuWidget {
public:
    virtual ~Volumes();
    void SetPlaylist(int playlist);

private:
    static int s_playlist;
};

void Volumes::SetPlaylist(int playlist)
{
    s_playlist = playlist;
}

}  // namespace Widgets
