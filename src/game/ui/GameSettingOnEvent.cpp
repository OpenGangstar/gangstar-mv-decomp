// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp (Widgets::GameSetting::OnEvent). Its MIT notice
// is retained in WCH-LICENSE.txt. Miami plays sounds 95/96 through
// SoundManager::fireAndForget, ignores OK during a swipe and refreshes the
// menu localization after OK.

extern "C" int strcmp(const char*, const char*);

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
    void updateLocalization();

    static bool s_swipeAction;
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

class GameSetting : public MenuWidget {
public:
    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
};

}

static const char volumesLeftButton[] = "btnLeft";
static const char volumesRightButton[] = "btnRight";
static const char tutorialOkButton[] = "btnOk";

void Widgets::GameSetting::OnEvent(RenderFX::Event& event)
{
    MenuWidget::OnEvent(event);
    if (listener) switch (event.type) {
    case 6: {
        const char* name = event.characterName;
        if (strcmp(name, volumesLeftButton) == 0) {
            SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
            listener->Notify(this, 2);
            event.consumed = true;
        } else if (strcmp(name, volumesRightButton) == 0) {
            SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
            listener->Notify(this, 3);
            event.consumed = true;
        } else if (strcmp(name, tutorialOkButton) == 0) {
            if (!MenuManager::s_swipeAction) {
                SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
                listener->Notify(this, 1);
                MenuManager::getInstance()->updateLocalization();
                event.consumed = true;
            }
        }
        break;
    }
    }
}
