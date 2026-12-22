// Widgets::GameSetting::HideSelection and ShowSelection. Adapted from
// gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp.
// See src/game/rendering/WCH-LICENSE.txt.

class RenderFX {
public:
    void SetVisible(const char* name, bool visible);
};

class MenuWidget {
public:
    virtual bool AutoHide() const;

protected:
    void* character;     // 4
    RenderFX* renderFX;  // 8
};

namespace Widgets {

class GameSetting : public MenuWidget {
public:
    void HideSelection();
    void ShowSelection();
};

static const char gameSettingLeftButton[] = "widgetGameSetting.btnLeft";
static const char gameSettingRightButton[] = "widgetGameSetting.btnRight";
static const char gameSettingValuePath[] = "widgetGameSetting.txtValue";
static const char gameSettingSelectionBackground[] = "widgetGameSetting.selectionBackground";

void GameSetting::HideSelection()
{
    renderFX->SetVisible(gameSettingLeftButton, false);
    renderFX->SetVisible(gameSettingRightButton, false);
    renderFX->SetVisible(gameSettingValuePath, false);
    renderFX->SetVisible(gameSettingSelectionBackground, false);
}

void GameSetting::ShowSelection()
{
    renderFX->SetVisible(gameSettingLeftButton, true);
    renderFX->SetVisible(gameSettingRightButton, true);
    renderFX->SetVisible(gameSettingValuePath, true);
    renderFX->SetVisible(gameSettingSelectionBackground, true);
}

}  // namespace Widgets
