// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/Widgets*.cpp and Menus*.cpp. See src/game/world/WCH-LICENSE.txt.
// Plain Menus accessors; only Miami offsets
// consumed here are laid out, and the classes are declared without vtables.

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

bool Menus::Confirm::Confirmed() const { return confirmed; }

bool Menus::MainMenu::GameContinue() const { return gameContinue; }

void Menus::OptionGameSettings::SetOrientation(int orientation)
{
    SetOrientation(static_cast<stGameSetting::eOrientation>(orientation));
}
