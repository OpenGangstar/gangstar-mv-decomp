// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuManager.cpp:193, :284. See src/game/world/WCH-LICENSE.txt.
// clearFocus is reconstructed from Miami retail assembly.
// Miami offsets: tutorial ids +72/+76, MyMenuFX +180, clearing flag +189,
// Asian-font flag +472.

class MyMenuFX {
public:
    void ClearFocus();
};

class MenuManager {
public:
    bool getTutorialIds(int& id, int& textId) const;
    bool enableAsianFont(bool enabled);
    void clearFocus();

private:
    unsigned char unobserved0[72];
    int tutorialId;      // +72
    int tutorialTextId;  // +76
    unsigned char unobserved80[100];
    MyMenuFX* menuFX;    // +180
    unsigned char unobserved184[5];
    bool clearingFocus;  // +189
    unsigned char unobserved190[282];
    bool asianFont;      // +472
};

bool MenuManager::getTutorialIds(int& id, int& textId) const
{
    id = tutorialId;
    textId = tutorialTextId;
    return id != -1 && textId != -1;
}

bool MenuManager::enableAsianFont(bool enabled)
{
    if (asianFont == enabled)
        return false;
    asianFont = enabled;
    return true;
}

void MenuManager::clearFocus()
{
    clearingFocus = true;
    menuFX->ClearFocus();
    clearingFocus = false;
}
