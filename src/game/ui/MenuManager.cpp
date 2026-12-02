// Adapted from OpenGangstar/gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuManager.cpp
// and src/game/hud/MenuManager.h. License in ../rendering/WCH-LICENSE.txt.

// Partial storage view. Miami's constructors initialize the fields at
// 4..24, 40..80, and the vtable pointer at zero. The unresolved 28..39
// region and provisional field types follow the reference declaration.
// Full class size and virtual layout remain outside this body verification.
class MenuManager {
    const void* vtable;
    int unknown4;
    int unknown8;
    int unknown12;
    int unknown16;
    int unknown20;
    int unknown24;
    unsigned char unknown28[12];
    float unknown40;
    int unknown44;
    int unknown48;
    int unknown52;
    int unknown56;
    int mapMode;
    float unknown64;
    int inGameMenu;
    int tutorialId;
    int tutorialTextId;
    int repairCost;
public:
    void setRepairCost(int);
    int getRepairCost() const;
    void setTutorialIds(int, int);
    int isInGameMenu() const;
    int getCharAutoLineFeed();
    int getMapMode() const;
};

void MenuManager::setRepairCost(int cost)
{
    repairCost = cost;
}

int MenuManager::getRepairCost() const
{
    return repairCost;
}

void MenuManager::setTutorialIds(int id, int textId)
{
    tutorialId = id;
    tutorialTextId = textId;
}

int MenuManager::isInGameMenu() const
{
    return inGameMenu;
}

int MenuManager::getCharAutoLineFeed()
{
    return 17;
}

int MenuManager::getMapMode() const
{
    return mapMode;
}
