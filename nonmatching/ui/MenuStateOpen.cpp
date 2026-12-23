// Functions of MenuState.cpp (translation unit 14947) that the verified unit tu-menu-state
// leaves out. Compiles on top of the verified source; see MenuStateOpen.md for each status.

#include "../../src/game/ui/MenuState.cpp"

MenuState::~MenuState()
{
}

namespace Menus {

ServiceWeaponShop::ServiceWeaponShop(const char* name)
    : Services(name), scale(1.0f), inGame(false), selectedWeapon(-1)
{
    const int ids[] = { 17, 16, 3, 18, 20 };
    widgetIds.append(ids, 5);
}

ServiceCarRental::ServiceCarRental(const char* name)
    : Services(name), scale(1.0f), selectedVehicle(-1)
{
    const int ids[] = { 16, 3, 18, 20 };
    widgetIds.append(ids, 4);
}

}  // namespace Menus
