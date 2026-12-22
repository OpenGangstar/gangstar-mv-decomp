// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp (Widgets::Money::UpdateLocalization). Its MIT
// notice is retained in WCH-LICENSE.txt. Miami reads the cash straight from
// Player::s_player and formats it with StringManager::formatAmount.

class RenderFX {
public:
    void SetText(const char* path, const char* text, bool html);
};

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
    unsigned char unknownPrefix[0x179e0];
    StringManager* stringManager;
};

class Player {
public:
    static Player* s_player;

    unsigned char unknown0[0x74c];
    int cash;
};

class MenuWidget {
public:
    virtual ~MenuWidget();
    virtual void UpdateLocalization();

protected:
    void* character;
    RenderFX* renderFX;
};

namespace Widgets {
class Money : public MenuWidget {
public:
    virtual ~Money();
    virtual void UpdateLocalization();
};
}

static const char moneyLabelPath[] = "widgetMoney.group.txtMoney";
static const char moneyAmountPath[] = "widgetMoney.group.txtAmount";

void Widgets::Money::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    renderFX->SetText(moneyLabelPath, strings->getString(0x1067), true);
    renderFX->SetText(moneyAmountPath, strings->formatAmount(Player::s_player->cash, true, true), true);
}
