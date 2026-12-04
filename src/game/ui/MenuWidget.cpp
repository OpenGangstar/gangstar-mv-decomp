// Adapted from OpenGangstar/gangstar-wch-decomp, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp.
// WCH original contributions are under the MIT terms in ../rendering/WCH-LICENSE.txt.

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
    StringManager* stringManager;
};

class MenuManager {
public:
    static MenuManager* getInstance();
};

namespace gameswf {
class character;
}

class RenderFX {
public:
    struct Event;
    void SetText(const char* characterName, const char* text, bool option);
};

class MenuState;

// The constructor and vtable establish the relevant MenuWidget prefix.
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
    gameswf::character* character;
    RenderFX* renderFX;
    MenuState* listener;

private:
    bool visible;
    bool enabled;
};

namespace Widgets {

class Objective : public MenuWidget {
public:
    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

private:
    int textId;
    bool expanded;
};

}

static const char objectiveTextPath[] = "widgetObjective.text";
static const char objectiveButtonPath[] = "widgetObjective.btnObjective.text";

void Widgets::Objective::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    MenuManager::getInstance();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    if (textId != -1) {
        renderFX->SetText(objectiveTextPath, strings->getString(textId), true);
    }
    renderFX->SetText(objectiveButtonPath, strings->getString(0x103d), true);
}
