// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp and Widgets*.cpp. See src/game/world/WCH-LICENSE.txt.
// Plain MenuWidget/Widgets accessors; only Miami offsets consumed here are
// laid out, and the classes are declared without virtual tables.

namespace RenderFX {
struct Event;
}

class MenuWidget {
public:
    bool IsVisible() const;
    bool AutoHide() const;
    bool IsEnabled() const;
    void OnEvent(RenderFX::Event& event);
    void UpdateLocalization();

protected:
    unsigned char unobserved0[16];
    bool visible; // +16
    bool enabled; // +17
    unsigned char unobserved18[2];
};

namespace Widgets {

class Title : public MenuWidget {
public:
    void SetTextId(int id);

private:
    int textId; // +20
};

class Tutorial : public MenuWidget {
public:
    bool IsCursorPressed() const;

private:
    unsigned char unobserved20[16];
    bool cursorPressed; // +36
};

class Achievement : public MenuWidget {
public:
    void SetTitle(int id);
    bool AutoHide() const;

private:
    int titleId; // +20
};

class ConfirmPayment : public MenuWidget {
public:
    void SetPrice(int price);

private:
    unsigned char unobserved20[8];
    int price; // +28
};

class Dialog : public MenuWidget {
public:
    void SetMessage(int id);
    int GetPressedButton() const;

private:
    int messageId;     // +20
    int pressedButton; // +24
};

class IGMenu : public MenuWidget {
public:
    void SetTitleText(int id);
    void SetBackButtonText(int id);
    int GetLastPressedButton() const;

private:
    unsigned char unobserved20[40];
    int titleText;         // +60
    int backButtonText;    // +64
    unsigned char unobserved68[4];
    int lastPressedButton; // +72
};

class Objective : public MenuWidget {
public:
    void SetObjectiveText(int id);

private:
    int objectiveText; // +20
};

} // namespace Widgets

bool MenuWidget::IsVisible() const { return visible; }

bool MenuWidget::AutoHide() const { return true; }

bool MenuWidget::IsEnabled() const { return enabled; }

void MenuWidget::OnEvent(RenderFX::Event&) {}

void MenuWidget::UpdateLocalization() {}

void Widgets::Title::SetTextId(int id) { textId = id; }

bool Widgets::Tutorial::IsCursorPressed() const { return cursorPressed; }

void Widgets::Achievement::SetTitle(int id) { titleId = id; }

bool Widgets::Achievement::AutoHide() const { return false; }

void Widgets::ConfirmPayment::SetPrice(int value) { price = value; }

void Widgets::Dialog::SetMessage(int id) { messageId = id; }

int Widgets::Dialog::GetPressedButton() const { return pressedButton; }

void Widgets::IGMenu::SetTitleText(int id) { titleText = id; }

void Widgets::IGMenu::SetBackButtonText(int id) { backButtonText = id; }

int Widgets::IGMenu::GetLastPressedButton() const { return lastPressedButton; }

void Widgets::Objective::SetObjectiveText(int id) { objectiveText = id; }
