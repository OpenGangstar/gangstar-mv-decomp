// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp (Widgets::Controls::UpdateLocalization). Its
// MIT notice is retained in WCH-LICENSE.txt. Miami reads the HUD modes from
// CHudManager::s_hudManager, remaps throttle 0x300008 to 0xc004 and uses
// text ids 0x101f/0x1020.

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

class CHudManager {
public:
    static CHudManager* s_hudManager;

    unsigned char unknownPrefix[28];
    enum ThrottleMode {
        ThrottleSlider = 0xc004,
        ThrottleLegacy = 0x300008
    };

    int steeringMode;
    ThrottleMode throttleMode;
};

namespace gameswf {
class character;
}

class RenderFX {
public:
    struct Event;
    void SetText(const char* path, const char* text, bool html);
};

class MenuState;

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

struct ControlChoice {
    int value;
    int textId;
};

namespace Widgets {

class Controls : public MenuWidget {
public:
    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

    static const ControlChoice s_choiceSteerings[3];
    static const ControlChoice s_choiceThrottles[2];

private:
    int selection;
    int previousSelection;
};

}

static const char controlsSteeringTitle[] = "widgetControls.steering.txtTitle";
static const char controlsSteeringValue[] = "widgetControls.steering.txtValue";
static const char controlsThrottleTitle[] = "widgetControls.throttle.txtTitle";
static const char controlsThrottleValue[] = "widgetControls.throttle.txtValue";

void Widgets::Controls::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    Application::GetInstance();
    if (selection == -1) {
        const int steering = CHudManager::s_hudManager->steeringMode;
        for (int i = 0; i < 3; ++i) {
            if (s_choiceSteerings[i].value == steering) {
                selection = i;
                break;
            }
        }
    }
    if (previousSelection == -1) {
        CHudManager::ThrottleMode mode = CHudManager::s_hudManager->throttleMode;
        if (mode == CHudManager::ThrottleLegacy)
            mode = CHudManager::ThrottleSlider;
        const int throttle = static_cast<int>(mode);
        for (int i = 0; i < 2; ++i) {
            if (s_choiceThrottles[i].value == throttle) {
                previousSelection = i;
                break;
            }
        }
    }

    StringManager* strings = Application::GetInstance()->GetStringManager();
    renderFX->SetText(controlsSteeringTitle, strings->getString(0x101f), true);
    renderFX->SetText(controlsSteeringValue, strings->getString(s_choiceSteerings[selection].textId), true);
    renderFX->SetText(controlsThrottleTitle, strings->getString(0x1020), true);
    renderFX->SetText(controlsThrottleValue, strings->getString(s_choiceThrottles[previousSelection].textId), true);
}
