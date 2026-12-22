// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp (Widgets::Language::OnEvent). Its MIT notice
// is retained in WCH-LICENSE.txt. Miami cycles eight packs (skipping pack 6),
// only reloads when the pack changes, toggles the Asian font when either pack
// is Asian, and plays sounds 95/96 through SoundManager::fireAndForget.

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
    void enableAsianFont(bool enable);
    void preloadGlyphs(bool all);
};

class StringManager {
public:
    void loadPack(unsigned int pack);
    void switchPack(unsigned int pack);
    static bool isAsian(int pack);

    int GetCurrentPack() const { return currentPack; }

private:
    int unknown0;
    int currentPack;
};

class Application {
public:
    static Application* GetInstance();
    StringManager* GetStringManager() const { return stringManager; }

private:
    unsigned char unknownPrefix[0x179e0];
    StringManager* stringManager;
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

class Language : public MenuWidget {
public:
    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

private:
    int selection;
};

}

static const char volumesLeftButton[] = "btnLeft";
static const char volumesRightButton[] = "btnRight";
static const char tutorialOkButton[] = "btnOk";

void Widgets::Language::OnEvent(RenderFX::Event& event)
{
    switch (event.type) {
    case 6: {
        int oldSelection = selection;
        const char* button = event.characterName;
        if (strcmp(tutorialOkButton, button) == 0) {
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            const int current = Application::GetInstance()->GetStringManager()->GetCurrentPack();
            if (selection != current) {
                MenuManager* manager = MenuManager::getInstance();
                StringManager* strings = Application::GetInstance()->GetStringManager();
                strings->loadPack(selection);
                strings->switchPack(selection);
                if (StringManager::isAsian(selection)
                    || StringManager::isAsian(selection) != StringManager::isAsian(current)) {
                    manager->enableAsianFont(StringManager::isAsian(selection));
                    manager->preloadGlyphs(true);
                }
                Preferences preferences;
                preferences.SampleAndSave(Preferences::GetDefaultFilename());
            }
            MenuManager::getInstance()->updateLocalization();
            event.consumed = true;
        } else if (strcmp(volumesLeftButton, button) == 0) {
            selection = oldSelection - 1;
            if (selection == 6)
                selection = 5;
            if (selection < 0)
                selection = 7;
            event.consumed = true;
        } else if (strcmp(volumesRightButton, button) == 0) {
            selection = (oldSelection + 1) & 7;
            if (selection == 6)
                selection = 7;
            event.consumed = true;
        }
        if (selection != oldSelection) {
            SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
            UpdateLocalization();
        }
        break;
    }
    }
}
