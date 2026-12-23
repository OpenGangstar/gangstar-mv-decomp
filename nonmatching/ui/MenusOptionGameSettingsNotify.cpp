// Nonmatching fragment for src/game/ui/MenuState.cpp (tu-menu-state); see MenusOptionGameSettingsNotify.md.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuState.cpp.
// See src/game/rendering/WCH-LICENSE.txt.

// class StoryManager: the word at +0 is `unsigned int flags`.
// class Widgets::Arrows: add `virtual void UpdateLocalization();`.

class Preferences {
public:
    static const char* GetDefaultFilename();

    Preferences();
    ~Preferences();
    void SampleAndSave(const char* fileName);

private:
    int unknown0;
    int unknown4;
};

// struct Menus::OptionGameSettings::stGameSetting:
        int id;
        int type;
        int titleId;
        const char* title;
        int count;

// class Menus::OptionGameSettings, in place of unobserved112:
    static const stGameSetting s_gameSettings[];

    int selections[9];  // +112

// namespace Widgets, after Arrows:
class GameSetting : public MenuWidget {
public:
    virtual void UpdateLocalization();
    void SetTitle(const char* title);
    void SetTitleId(int textId);
    void SetValueId(int textId);
    void ShowSelection();
    void ShowButtonOk();
    void HideButtonOk();
};

bool Menus::OptionGameSettings::Notify(const MenuWidget* widget, int event)
{
    if (Options::Notify(widget, event))
        return true;

    MenuManager* manager = MenuManager::getInstance();
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    Widgets::GameSetting* setting =
        static_cast<Widgets::GameSetting*>(manager->getWidgetByIndex(28));
    const int id = s_gameSettings[arrows->GetCurrentPage()].id;
    if (widget == arrows) {
        switch (event) {
        case 1:
        case 2:
            setting->SetTitle(s_gameSettings[arrows->GetCurrentPage()].title);
            setting->SetTitleId(s_gameSettings[arrows->GetCurrentPage()].titleId);
            switch (s_gameSettings[arrows->GetCurrentPage()].type) {
            case 0:
                setting->ShowSelection();
                setting->HideButtonOk();
                switch (id) {
                case 0:
                    selections[0] = StoryManager::getInstance()->flags & 1;
                    break;
                }
                setting->SetValueId(selections[id] ? 0x102e : 0x102f);
                break;
            case 2:
                selections[id] = 0;
                setting->ShowSelection();
                setting->ShowButtonOk();
                switch (id) {
                case 1:
                    if (GS3DStuff::b_isAutoOri) {
                        selections[1] = stGameSetting::Automatic;
                        setting->SetValueId(0x1039);
                    } else {
                        int value;
                        if (GS3DStuff::s_orientation == 3) {
                            selections[1] = stGameSetting::LandscapeLeft;
                            value = 0x1037;
                        } else {
                            selections[1] = stGameSetting::LandscapeRight;
                            value = 0x1038;
                        }
                        setting->SetValueId(value);
                    }
                    break;
                }
                break;
            }
            arrows->UpdateLocalization();
            setting->UpdateLocalization();
            return true;
        }
        return false;
    }
    if (widget != setting)
        return false;

    int step = 0;
    switch (event) {
    case 3:
        if (!MenuManager::s_swipeAction)
            step = 1;
        break;
    case 1:
        switch (id) {
        case 1:
            SetOrientation(selections[1]);
            break;
        }
        goto save;
    case 2:
        if (!MenuManager::s_swipeAction)
            step = -1;
        break;
    default:
        goto save;
    }
    if (step != 0) {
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
            switch (id) {
            case 0:
                StoryManager* story = StoryManager::getInstance();
                if (selections[0])
                    story->flags |= 1;
                else
                    story->flags &= ~1u;
                break;
            }
            break;
        case 2:
            switch (id) {
            case 1:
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
                break;
            }
            break;
        }
        setting->UpdateLocalization();
        return true;
    }

save:
    Preferences preferences;
    preferences.SampleAndSave(Preferences::GetDefaultFilename());
    return false;
}
