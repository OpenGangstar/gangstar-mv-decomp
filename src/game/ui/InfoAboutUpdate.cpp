// Menus::InfoAbout::Update, reconstructed from Miami retail assembly.

namespace glitch {
namespace core {
template <class T>
class vector3d;
}
}  // namespace glitch

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);
    void stopLowFpsMusic();
};

class MenuWidget;
class MenuState;

class MenuManager {
public:
    static MenuManager* getInstance();
    MenuState* getState(const char* name) const;

    MenuWidget* getWidget(int id) const
    {
        if (id < widgetCount)
            return widgets[id];
        return 0;
    }

private:
    unsigned char unobserved0[488];
    MenuWidget** widgets;  // +488
    int widgetCount;       // +492
};

class MenuState {
public:
    void Update(int elapsed);

protected:
    unsigned char unobserved0[112];
};

namespace Menus {

class Confirm : public MenuState {
public:
    bool Confirmed() const;
};

}  // namespace Menus

void openBrowser(const char* url);

namespace Widgets {
class About {
public:
    const char* GetURL() const;
};
}  // namespace Widgets

namespace Menus {

class Infos : public MenuState {
public:
    void Update(int elapsed);
};

class InfoAbout : public Infos {
public:
    void Update(int elapsed);

private:
    unsigned char unobserved112;
    bool confirmPending;  // +113
};

void InfoAbout::Update(int elapsed)
{
    Infos::Update(elapsed);
    if (confirmPending) {
        confirmPending = false;
        if (static_cast<Confirm*>(MenuManager::getInstance()->getState("Confirm"))->Confirmed()) {
            Widgets::About* about = reinterpret_cast<Widgets::About*>(MenuManager::getInstance()->getWidget(14));
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            openBrowser(about->GetURL());
        } else {
            SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
        }
    }
}

}  // namespace Menus
