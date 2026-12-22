// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp (Widgets::MainMenu::OnEvent). Its MIT notice
// is retained in WCH-LICENSE.txt. Miami adds an exit button that opens the
// Confirm dialog in exit mode, the touch-release flags
// (MenuManager::s_canRelease / s_waitForRelease) and hover handling on event 8.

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

class MenuState;

class MenuManager {
public:
    static MenuManager* getInstance();
    MenuState* getState(const char* name) const;
    void push(const char* name, bool keep);

    static bool s_canRelease;
    static bool s_waitForRelease;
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

namespace Menus {
class Dialog {
public:
    void SetMessage(int id);
};

struct ConfirmFlags {
    unsigned char unknown0[117];
    bool exitOnConfirm;
};
}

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

class MainMenu : public MenuWidget {
public:
    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

private:
    struct Button {
        int textId;
        bool enabled;
    };

    Button buttons[4];
    int pressedButton;
};

}

static const char mainButtonPrefix[] = "btnMain";
static const char mainGLLiveButton[] = "btnGLLive";
static const char mainMoreButton[] = "btnMore";
static const char mainExitButton[] = "btnExit";
static const char confirmMenuName[] = "Confirm";

void Widgets::MainMenu::OnEvent(RenderFX::Event& event)
{
    MenuWidget::OnEvent(event);
    MenuManager* manager = MenuManager::getInstance();
    switch (event.type) {
    case 6: {
        if (strstr(event.characterName, mainExitButton)) {
            Menus::Dialog* confirm = reinterpret_cast<Menus::Dialog*>(manager->getState(confirmMenuName));
            confirm->SetMessage(0x1024);
            reinterpret_cast<Menus::ConfirmFlags*>(confirm)->exitOnConfirm = true;
            manager->push(confirmMenuName, false);
        }
        const char* name = event.characterName;
        if (strstr(name, mainButtonPrefix)) {
            MenuManager::s_canRelease = true;
            pressedButton = event.characterName[7] - '0';
            if (buttons[pressedButton].enabled) {
                if (listener)
                    listener->Notify(this, 1);
            } else {
                SoundManager::getInstance()->fireAndForget(94, 0, false, 0);
            }
            event.consumed = true;
        } else if (strcmp(name, mainGLLiveButton) == 0) {
            MenuManager::s_canRelease = true;
            if (listener)
                listener->Notify(this, 3);
            event.consumed = true;
        } else if (strcmp(name, mainMoreButton) == 0) {
            MenuManager::s_canRelease = true;
            if (listener)
                listener->Notify(this, 4);
            event.consumed = true;
        }
        break;
    }
    case 8: {
        const char* name = event.characterName;
        if (strstr(name, mainButtonPrefix)) {
            MenuManager::s_waitForRelease = true;
            SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
        } else if (strcmp(name, mainGLLiveButton) == 0 || strcmp(name, mainMoreButton) == 0) {
            MenuManager::s_waitForRelease = true;
        }
        break;
    }
    }
}
