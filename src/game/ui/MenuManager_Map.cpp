// Adapted from OpenGangstar/gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuManager.cpp
// and src/game/hud/MenuManager.h. License in ../rendering/WCH-LICENSE.txt.
// Retail translation unit MenuManager_Map.cpp (file symbol 14916). getMapMode
// came from menu-manager-repair-cost, cleanupMap from ui-menu-manager-accessors.
// Only the Miami fields consumed here are laid out.

class TargetMarker {
public:
    static TargetMarker* getInstance();

    unsigned char unobserved0[16];
    bool enabled; // +16
};

class MenuManager {
public:
    int getMapMode() const;
    void cleanupMap();

private:
    unsigned char unobserved0[60];
    int mapMode;                 // +60
};

int MenuManager::getMapMode() const
{
    return mapMode;
}

void MenuManager::cleanupMap() { TargetMarker::getInstance()->enabled = true; }
