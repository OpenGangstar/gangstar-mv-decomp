// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuManager.cpp and MyMenuFX.cpp. See src/game/world/WCH-LICENSE.txt.
// Only the Miami MenuManager fields consumed here are laid out.

namespace gameswf {
class character;
}

class RenderFX {
public:
    void SetFocus(gameswf::character* character, int controller);
};

class MenuState;

class MenuFX : public RenderFX {
public:
    MenuState* GetState(const char* name);

    unsigned char unobserved0[280];
    int depth; // +280
};

class MyMenuFX : public MenuFX {
public:
    void ClearFocus();
};

class TargetMarker {
public:
    static TargetMarker* getInstance();

    unsigned char unobserved0[16];
    bool enabled; // +16
};

class MenuManager {
public:
    void resetWidgetVisibility();
    bool isCheatsUnlockAllowed() const;
    bool isClearingFocus() const;
    MenuFX* getMenuFX();
    int getDepth() const;
    int consumedCursors() const;
    void consumeCursor();
    void enableAnims(bool enable);
    bool areAnimsEnabled() const;
    MenuState* getState(const char* name) const;
    void cleanupMap();

private:
    unsigned char unobserved0[180];
    MenuFX* menuFX;              // +180
    unsigned char unobserved184[4];
    bool widgetVisibility;       // +188
    bool clearingFocus;          // +189
    unsigned char unobserved190[283];
    bool animsEnabled;           // +473
    unsigned char unobserved474[1];
    bool cheatsUnlockAllowed;    // +475
    unsigned char unobserved476[4];
    int cursorsConsumed;         // +480
};

void MenuManager::resetWidgetVisibility() { widgetVisibility = false; }

bool MenuManager::isCheatsUnlockAllowed() const { return cheatsUnlockAllowed; }

bool MenuManager::isClearingFocus() const { return clearingFocus; }

MenuFX* MenuManager::getMenuFX() { return menuFX; }

int MenuManager::getDepth() const { return menuFX->depth; }

int MenuManager::consumedCursors() const { return cursorsConsumed; }

void MenuManager::consumeCursor() { ++cursorsConsumed; }

void MenuManager::enableAnims(bool enable) { animsEnabled = enable; }

bool MenuManager::areAnimsEnabled() const { return animsEnabled; }

MenuState* MenuManager::getState(const char* name) const { return menuFX->GetState(name); }

void MyMenuFX::ClearFocus() { SetFocus(0, 0); }

void MenuManager::cleanupMap() { TargetMarker::getInstance()->enabled = true; }
