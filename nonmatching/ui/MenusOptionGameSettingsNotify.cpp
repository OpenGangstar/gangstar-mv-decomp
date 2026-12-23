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

extern "C" {
void _ZN7Widgets11GameSetting8SetTitleEPKc(MenuWidget* setting, const char* title);
void _ZN7Widgets11GameSetting10SetTitleIdEi(MenuWidget* setting, int titleId);
void _ZN7Widgets11GameSetting10SetValueIdEi(MenuWidget* setting, int valueId);
void _ZN7Widgets11GameSetting13ShowSelectionEv(MenuWidget* setting);
void _ZN7Widgets11GameSetting12ShowButtonOkEv(MenuWidget* setting);
void _ZN7Widgets11GameSetting12HideButtonOkEv(MenuWidget* setting);
}

bool Menus::OptionGameSettings::Notify(const MenuWidget* widget, int event)
{
    if (Options::Notify(widget, event))
        return true;

    MenuManager* manager = MenuManager::getInstance();
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    MenuWidget* setting = manager->getWidgetByIndex(28);
    const int id = s_gameSettings[arrows->GetCurrentPage()].id;
    if (widget == arrows) {
        if (event != 1 && event != 2)
            return false;
        _ZN7Widgets11GameSetting8SetTitleEPKc(setting, s_gameSettings[arrows->GetCurrentPage()].title);
        _ZN7Widgets11GameSetting10SetTitleIdEi(setting, s_gameSettings[arrows->GetCurrentPage()].titleId);
        switch (s_gameSettings[arrows->GetCurrentPage()].type) {
        case 0:
            _ZN7Widgets11GameSetting13ShowSelectionEv(setting);
            _ZN7Widgets11GameSetting12HideButtonOkEv(setting);
            switch (id) {
            case 0:
                selections[0] = StoryManager::getInstance()->flags & 1;
                break;
            }
            _ZN7Widgets11GameSetting10SetValueIdEi(setting, selections[id] ? 0x102e : 0x102f);
            break;
        case 2:
            selections[id] = 0;
            _ZN7Widgets11GameSetting13ShowSelectionEv(setting);
            _ZN7Widgets11GameSetting12ShowButtonOkEv(setting);
            switch (id) {
            case 1:
                if (GS3DStuff::b_isAutoOri) {
                    selections[1] = stGameSetting::Automatic;
                    _ZN7Widgets11GameSetting10SetValueIdEi(setting, 0x1039);
                } else {
                    int value;
                    if (GS3DStuff::s_orientation == 3) {
                        selections[1] = stGameSetting::LandscapeLeft;
                        value = 0x1037;
                    } else {
                        selections[1] = stGameSetting::LandscapeRight;
                        value = 0x1038;
                    }
                    _ZN7Widgets11GameSetting10SetValueIdEi(setting, value);
                }
                break;
            }
            break;
        }
        arrows->UpdateLocalization();
        setting->UpdateLocalization();
        return true;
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
        break;
    case 2:
        if (!MenuManager::s_swipeAction)
            step = -1;
        break;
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
            _ZN7Widgets11GameSetting10SetValueIdEi(setting, selections[id] ? 0x102e : 0x102f);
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
                    _ZN7Widgets11GameSetting10SetValueIdEi(setting, 0x1037);
                    break;
                case stGameSetting::LandscapeRight:
                    _ZN7Widgets11GameSetting10SetValueIdEi(setting, 0x1038);
                    break;
                case stGameSetting::Automatic:
                    _ZN7Widgets11GameSetting10SetValueIdEi(setting, 0x1039);
                    break;
                }
                break;
            }
            break;
        }
        setting->UpdateLocalization();
        return true;
    }

    Preferences preferences;
    preferences.SampleAndSave(Preferences::GetDefaultFilename());
    return false;
}
