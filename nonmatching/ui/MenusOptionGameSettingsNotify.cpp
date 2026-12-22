// Menus::OptionGameSettings::Notify. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuState.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami has two settings with values: setting 0 mirrors bit 0 of the story
// flags and setting 1 is the screen orientation (left, right, automatic).
// Any other press on the setting widget saves the preferences.

class MenuWidget {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void UpdateLocalization();  // 6
};

class MenuManager {
public:
    static MenuManager* getInstance();

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

    static bool s_swipeAction;

private:
    unsigned char unknown0[488];
    MenuWidget** widgets;  // 488
    int widgetCount;       // 492
};

namespace Widgets {

class Arrows : public MenuWidget {
public:
    int GetCurrentPage() const;
};

class GameSetting : public MenuWidget {
public:
    void SetTitle(const char* title);
    void SetTitleId(int id);
    void SetValueId(int id);
    void ShowSelection();
    void ShowButtonOk();
    void HideButtonOk();
};

}  // namespace Widgets

class StoryManager {
public:
    static StoryManager* getInstance();

    unsigned int flags;  // 0
};

class GS3DStuff {
public:
    static bool b_isAutoOri;
    static int s_orientation;
};

class Preferences {
public:
    Preferences();
    ~Preferences();
    static const char* GetDefaultFilename();
    void SampleAndSave(const char* name);

private:
    int unknown0;
    int unknown4;
    int unknown8;
};

class MenuState {
public:
    virtual ~MenuState();
};

namespace Menus {

class InGameMenu : public MenuState {
public:
    virtual ~InGameMenu();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class Options : public InGameMenu {
public:
    virtual ~Options();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class OptionGameSettings : public Options {
public:
    struct stGameSetting {
        enum eOrientation { LandscapeLeft, LandscapeRight, Automatic };

        int id;             // 0
        int type;           // 4
        int titleId;        // 8
        const char* title;  // 12
        int count;          // 16
    };

    virtual ~OptionGameSettings();
    virtual bool Notify(const MenuWidget* widget, int event);
    static void SetOrientation(stGameSetting::eOrientation orientation);

    static stGameSetting s_gameSettings[];

private:
    unsigned char unknown4[108];
    int selections[8];  // 112
};

bool OptionGameSettings::Notify(const MenuWidget* widget, int event)
{
    if (Options::Notify(widget, event))
        return true;
    MenuManager* manager = MenuManager::getInstance();
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    Widgets::GameSetting* setting = static_cast<Widgets::GameSetting*>(manager->getWidgetByIndex(28));
    const int id = s_gameSettings[arrows->GetCurrentPage()].id;

    if (widget == arrows) {
        if (event != 1 && event != 2)
            return false;
        setting->SetTitle(s_gameSettings[arrows->GetCurrentPage()].title);
        setting->SetTitleId(s_gameSettings[arrows->GetCurrentPage()].titleId);
        switch (s_gameSettings[arrows->GetCurrentPage()].type) {
        case 0:
            setting->ShowSelection();
            setting->HideButtonOk();
            if (id == 0)
                selections[0] = StoryManager::getInstance()->flags & 1;
            setting->SetValueId(selections[id] ? 0x102e : 0x102f);
            break;
        case 2:
            selections[id] = 0;
            setting->ShowSelection();
            setting->ShowButtonOk();
            if (id == 1) {
                if (GS3DStuff::b_isAutoOri) {
                    selections[1] = stGameSetting::Automatic;
                    setting->SetValueId(0x1039);
                } else if (GS3DStuff::s_orientation == 3) {
                    selections[1] = stGameSetting::LandscapeLeft;
                    setting->SetValueId(0x1037);
                } else {
                    selections[1] = stGameSetting::LandscapeRight;
                    setting->SetValueId(0x1038);
                }
            }
            break;
        }
        arrows->UpdateLocalization();
        setting->UpdateLocalization();
        return true;
    }

    if (widget != setting)
        return false;

    int step;
    switch (event) {
    case 2:
        if (MenuManager::s_swipeAction)
            goto save;
        step = -1;
        break;
    case 3:
        if (MenuManager::s_swipeAction)
            goto save;
        step = 1;
        break;
    case 1:
        if (id == 1)
            SetOrientation(static_cast<stGameSetting::eOrientation>(selections[1]));
        // fall through
    default:
    save: {
        Preferences preferences;
        preferences.SampleAndSave(Preferences::GetDefaultFilename());
        return false;
    }
    }

    if (s_gameSettings[arrows->GetCurrentPage()].count > 0) {
        selections[id] += step;
        if (selections[id] >= s_gameSettings[arrows->GetCurrentPage()].count)
            selections[id] = 0;
        else if (selections[id] < 0)
            selections[id] = s_gameSettings[arrows->GetCurrentPage()].count - 1;
    }

    switch (s_gameSettings[arrows->GetCurrentPage()].type) {
    case 0:
        setting->SetValueId(selections[id] ? 0x102e : 0x102f);
        if (id == 0) {
            StoryManager* story = StoryManager::getInstance();
            if (selections[0])
                story->flags |= 1;
            else
                story->flags &= ~1u;
        }
        break;
    case 2:
        if (id == 1) {
            switch (selections[1]) {
            case stGameSetting::LandscapeLeft:
                setting->SetValueId(0x1037);
                break;
            case stGameSetting::LandscapeRight:
                setting->SetValueId(0x1038);
                break;
            case stGameSetting::Automatic:
                setting->SetValueId(0x1039);
                break;
            }
        }
        break;
    }
    setting->UpdateLocalization();
    return true;
}

}  // namespace Menus
