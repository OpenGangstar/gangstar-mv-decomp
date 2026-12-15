// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp:655, :1649. See src/game/world/WCH-LICENSE.txt.
// Miami uses SoundManager::fireAndForget (WCH playEx with a mute toggle).

namespace glitch {
namespace core {
template <class T>
class vector3d;
}
}  // namespace glitch

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop,
                       int channel);
};

class MenuState {
public:
    void Show();
};

namespace Menus {

class Tutorial : public MenuState {
public:
    void Show();
};

class Achievement : public MenuState {
public:
    void Show();

private:
    unsigned char unobserved0[112];
    int displayTime;  // +112
};

}  // namespace Menus

void Menus::Tutorial::Show()
{
    MenuState::Show();
    SoundManager::getInstance()->fireAndForget(106, 0, false, 0);
}

void Menus::Achievement::Show()
{
    MenuState::Show();
    SoundManager::getInstance()->fireAndForget(105, 0, false, 0);
    displayTime = 5000;
}
