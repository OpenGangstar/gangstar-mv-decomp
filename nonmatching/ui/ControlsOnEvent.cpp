// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp (Widgets::Controls::OnEvent). Its MIT notice
// is retained in WCH-LICENSE.txt. Miami always plays sound 95 and applies the
// choice through CHudManager::s_hudManager.

extern "C" int strcmp(const char*, const char*);
extern "C" char* strstr(const char*, const char*);

namespace glitch {
namespace core {
template<class T> class vector3d;
}
}

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);
};

class Application {
public:
    static Application* GetInstance();
};

class CHudManager {
public:
    enum SteeringMode {
        SteeringUnknown = 0
    };
    enum ThrottleMode {
        ThrottleUnknown = 0
    };

    static CHudManager* s_hudManager;
    void setSteeringMode(SteeringMode mode);
    void setThrottleMode(ThrottleMode mode);
};

class Preferences {
public:
    Preferences();
    ~Preferences();
    static const char* GetDefaultFilename();
    void SampleAndSave(const char* filename);

private:
    unsigned char storage[8];
};

struct ControlChoice {
    int value;
    int textId;
};

namespace gameswf {
class character;
}

class RenderFX {
public:
    struct Event {
        int unknown0;
        const char* characterName;
        int type;
        unsigned char unknown0c[36 - 12];
        bool consumed;

        const char* GetCharacterPath();
    };
};

class MenuWidget;

class MenuState {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void Notify(const MenuWidget* widget, int action);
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
    gameswf::character* character;
    RenderFX* renderFX;
    MenuState* listener;

private:
    bool visible;
    bool enabled;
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

static const char volumesLeftButton[] = "btnLeft";
static const char volumesRightButton[] = "btnRight";
static const char controlsSteeringPart[] = "steering";
static const char controlsThrottlePart[] = "throttle";

void Widgets::Controls::OnEvent(RenderFX::Event& event)
{
    switch (event.type) {
    case 6: {
        Application::GetInstance();
        const char* button = event.characterName;
        int direction;
        if (strcmp(button, volumesRightButton) == 0)
            direction = 1;
        else if (strcmp(button, volumesLeftButton) == 0)
            direction = -1;
        else
            direction = 0;

        SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
        const char* path = event.GetCharacterPath();
        if (strstr(path, controlsSteeringPart)) {
            selection += direction;
            if (selection < 0)
                selection = 2;
            else
                selection %= 3;
            CHudManager::s_hudManager->setSteeringMode(static_cast<CHudManager::SteeringMode>(s_choiceSteerings[selection].value));
        } else if (strstr(path, controlsThrottlePart)) {
            previousSelection += direction;
            if (previousSelection < 0)
                previousSelection = 1;
            else
                previousSelection %= 2;
            CHudManager::s_hudManager->setThrottleMode(static_cast<CHudManager::ThrottleMode>(s_choiceThrottles[previousSelection].value));
        }
        event.consumed = true;
        break;
    }
    }

    if (event.consumed) {
        Preferences preferences;
        preferences.SampleAndSave(Preferences::GetDefaultFilename());
        UpdateLocalization();
    }
}
