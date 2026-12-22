// Widgets::Corruption::UpdateLocalization. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami uses text ids 0x1056..0x105a, and a price of 5000: the player can
// pay when rich as Croesus or holding at least 5000.

class StringManager {
public:
    const char* getString(int id) const;
    const char* formatAmount(int amount, bool currency, bool separators) const;
};

class Application {
public:
    static Application* GetInstance();
    StringManager* GetStringManager() const { return stringManager; }

private:
    unsigned char unknown0[0x179e0];
    StringManager* stringManager;  // 0x179e0
};

class Player {
public:
    bool isRichAsCroesus() const;

    static Player* s_player;

private:
    unsigned char unknown0[0x74c];

public:
    int cash;  // 0x74c
};

class RenderFX {
public:
    void GotoFrame(const char* name, int frame, bool play);
    void SetVisible(const char* name, bool visible);
    void SetEnabled(const char* name, bool enabled);
    void SetText(const char* name, const char* text, bool html);
};

class MenuWidget {
public:
    virtual ~MenuWidget();

protected:
    void* character;     // 4
    RenderFX* renderFX;  // 8
    unsigned char unknown12[8];
};

static const char corruptionBadgeGroup[] = "widgetCorruption.badges";
static const char corruptionTitle[] = "widgetCorruption.txtTitle";
static const char corruptionSlashField[] = "widgetCorruption.txtSlash";
static const char corruptionPrice[] = "widgetCorruption.txtPrice";
static const char corruptionValue[] = "widgetCorruption.txtValue";
static const char corruptionPerBadge[] = "widgetCorruption.txtPerBadge";
static const char corruptionButton[] = "widgetCorruption.btnCorrupt";
static const char corruptionButtonText[] = "widgetCorruption.btnCorrupt.text";
static const char corruptionNoWantedLevel[] = "widgetCorruption.badges.txtWantedLevel0";
static const char corruptionSlash[] = "/";

namespace Widgets {

class Corruption : public MenuWidget {
public:
    void UpdateLocalization();

private:
    int wantedLevel;  // 20
};

void Corruption::UpdateLocalization()
{
    StringManager* strings = Application::GetInstance()->GetStringManager();
    renderFX->GotoFrame(corruptionBadgeGroup, wantedLevel, false);
    renderFX->SetVisible(corruptionTitle, wantedLevel != 0);
    renderFX->SetVisible(corruptionSlashField, wantedLevel != 0);
    renderFX->SetVisible(corruptionPrice, wantedLevel != 0);
    renderFX->SetVisible(corruptionValue, wantedLevel != 0);
    renderFX->SetVisible(corruptionPerBadge, wantedLevel != 0);
    renderFX->SetEnabled(corruptionButton, wantedLevel != 0);
    renderFX->SetText(corruptionButtonText, strings->getString(0x105a), true);
    renderFX->SetVisible(corruptionNoWantedLevel, wantedLevel == 0);
    if (wantedLevel == 0) {
        renderFX->SetText(corruptionNoWantedLevel, strings->getString(0x1057), true);
    } else {
        Player* player = Player::s_player;
        const bool canAfford = player->isRichAsCroesus() || player->cash >= 5000;
        renderFX->SetText(corruptionTitle, strings->getString(0x1056), true);
        renderFX->SetText(corruptionSlashField, corruptionSlash, true);
        renderFX->SetEnabled(corruptionButton, canAfford);
        renderFX->SetText(corruptionPrice, strings->getString(0x1058), true);
        renderFX->SetText(corruptionPerBadge, strings->getString(0x1059), true);
        renderFX->SetText(corruptionValue, strings->formatAmount(5000, true, true), true);
    }
}

}  // namespace Widgets
