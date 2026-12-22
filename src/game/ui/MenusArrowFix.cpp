// Menus::arrowFix. Miami switches the three service states once, without
// pushing them, so their arrow widgets are set up.

class MenuManager {
public:
    static MenuManager* getInstance();
    void switchTo(const char* name, bool animate);
};

namespace Menus {

static const char serviceWeaponShopName[] = "ServiceWeaponShop";
static const char serviceCarRentalName[] = "ServiceCarRental";
static const char serviceMissionsName[] = "ServiceMissions";

void arrowFix()
{
    MenuManager* manager = MenuManager::getInstance();
    manager->switchTo(serviceWeaponShopName, false);
    manager->switchTo(serviceCarRentalName, false);
    manager->switchTo(serviceMissionsName, false);
}

}  // namespace Menus
