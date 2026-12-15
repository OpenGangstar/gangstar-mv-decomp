// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/Widgets*.cpp and Menus*.cpp. See src/game/world/WCH-LICENSE.txt.
// Plain Widgets/Menus accessors and Show forwarders; only Miami offsets
// consumed here are laid out, and the classes are declared without vtables.

class MenuWidget {
public:
    void Show();

protected:
    unsigned char unobserved0[20];
};

namespace Widgets {

class Arrows : public MenuWidget {
public:
    int GetCurrentPage() const;
    void Show();

private:
    unsigned char unobserved20[4];
    int currentPage; // +24
};

class Shop : public MenuWidget {
public:
    void SetAvailabilityText(int id);
    int GetSelectedItem() const;

private:
    unsigned char unobserved20[48];
    int selectedItem;     // +68
    int availabilityText; // +72
};

class Corruption : public MenuWidget {
public:
    void SetWantedLevel(int level);

private:
    int wantedLevel; // +20
};

class GameSetting : public MenuWidget {
public:
    void SetTitleId(int id);
    void SetValueId(int id);

private:
    int titleId; // +20
    int valueId; // +24
};

class Help : public MenuWidget {
public:
    void SetTextId(int id);

private:
    int textId; // +20
};

class MainMenu : public MenuWidget {
public:
    int GetPressedButton() const;

private:
    unsigned char unobserved20[32];
    int pressedButton; // +52
};

class Mission : public MenuWidget {
public:
    void Show();
};

class Money : public MenuWidget {
public:
    void Show();
};

class ContentBox : public MenuWidget {
public:
    void Show();
};

class Title : public MenuWidget {
public:
    void Show();
};

class BackgroundInGame : public MenuWidget {
public:
    void Show();
};

} // namespace Widgets

namespace Menus {

class Confirm {
public:
    bool Confirmed() const;

private:
    unsigned char unobserved0[116];
    bool confirmed; // +116
};

class MainMenu {
public:
    bool GameContinue() const;

private:
    unsigned char unobserved0[112];
    bool gameContinue; // +112
};

class OptionGameSettings {
public:
    struct stGameSetting {
        enum eOrientation { ORIENTATION_MAX = 0x7fffffff };
    };

    void SetOrientation(stGameSetting::eOrientation orientation);
    void SetOrientation(int orientation);
};

} // namespace Menus

int Widgets::Arrows::GetCurrentPage() const { return currentPage; }

void Widgets::Shop::SetAvailabilityText(int id) { availabilityText = id; }

int Widgets::Shop::GetSelectedItem() const { return selectedItem; }

void Widgets::Corruption::SetWantedLevel(int level) { wantedLevel = level; }

void Widgets::GameSetting::SetTitleId(int id) { titleId = id; }

void Widgets::GameSetting::SetValueId(int id) { valueId = id; }

void Widgets::Help::SetTextId(int id) { textId = id; }

int Widgets::MainMenu::GetPressedButton() const { return pressedButton; }

void Widgets::Mission::Show() { MenuWidget::Show(); }

void Widgets::Money::Show() { MenuWidget::Show(); }

void Widgets::Arrows::Show() { MenuWidget::Show(); }

void Widgets::ContentBox::Show() { MenuWidget::Show(); }

void Widgets::Title::Show() { MenuWidget::Show(); }

void Widgets::BackgroundInGame::Show() { MenuWidget::Show(); }

bool Menus::Confirm::Confirmed() const { return confirmed; }

bool Menus::MainMenu::GameContinue() const { return gameContinue; }

void Menus::OptionGameSettings::SetOrientation(int orientation)
{
    SetOrientation(static_cast<stGameSetting::eOrientation>(orientation));
}
