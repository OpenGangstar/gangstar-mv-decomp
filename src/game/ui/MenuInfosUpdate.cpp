// Reconstructed from Miami retail assembly. Infos::Update forwards to
// MenuState::Update(int) and touches the MenuManager singleton (result unused).

class MenuManager {
public:
    static MenuManager* getInstance();
};

class MenuState {
public:
    void Update(int elapsed);
};

namespace Menus {
class Infos : public MenuState {
public:
    void Update(int elapsed);
};
}  // namespace Menus

void Menus::Infos::Update(int elapsed)
{
    MenuState::Update(elapsed);
    MenuManager::getInstance();
}
