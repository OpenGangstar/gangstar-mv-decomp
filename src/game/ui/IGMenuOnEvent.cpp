// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp (Widgets::IGMenu::OnEvent). Its MIT notice is
// retained in WCH-LICENSE.txt. Miami adds the touch-release flags
// (MenuManager::s_canRelease / s_waitForRelease) and a hover sound on event 8.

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

class MenuManager {
public:
    static MenuManager* getInstance();
    void setMenuFXText(const char* path, const char* text, bool update, bool option);

    static bool s_canRelease;
    static bool s_waitForRelease;
};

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

class IGMenu : public MenuWidget {
public:
    enum eButton {
        ButtonNone = -1
    };

    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    void SetActiveButton(eButton button, bool animate);

private:
    struct Button {
        int textId;
        int action;
    };

    Button buttons[5];
    int titleTextId;
    int backButtonTextId;
    int activeButton;
    int pressedButton;
};

}

static const char igMenuButtonName[] = "btnMenu";
static const char menuBackButtonName[] = "btnBack";
static const char igMenuBackText[] = "widgetIGMenu.btnBack.text";

void Widgets::IGMenu::OnEvent(RenderFX::Event& event)
{
    MenuWidget::OnEvent(event);
    MenuManager::getInstance();
    StringManager* strings = Application::GetInstance()->GetStringManager();

    switch (event.type) {
    case 0:
    case 1: {
        const char* name = event.characterName;
        if (strstr(name, igMenuButtonName)) {
            if (activeButton == name[7] - '0')
                SetActiveButton(static_cast<eButton>(activeButton), true);
            event.consumed = true;
        } else if (strcmp(name, menuBackButtonName) == 0) {
            MenuManager* manager = MenuManager::getInstance();
            manager->setMenuFXText(igMenuBackText, strings->getString(backButtonTextId), true, false);
        }
        break;
    }
    case 6: {
        const char* name = event.characterName;
        if (strcmp(name, menuBackButtonName) == 0) {
            if (listener)
                listener->Notify(this, 1);
            event.consumed = true;
        } else if (strstr(name, igMenuButtonName)) {
            MenuManager::s_canRelease = true;
            const int current = activeButton;
            const int button = event.characterName[7] - '0';
            if (current != button) {
                pressedButton = button;
                if (listener)
                    listener->Notify(this, 2);
            } else {
                SetActiveButton(static_cast<eButton>(current), true);
            }
            event.consumed = true;
        }
        break;
    }
    case 8:
        if (strstr(event.characterName, igMenuButtonName)) {
            MenuManager::s_waitForRelease = true;
            if (activeButton != event.characterName[7] - '0')
                SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
        }
        break;
    default:
        break;
    }
}
