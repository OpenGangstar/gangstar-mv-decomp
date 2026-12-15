// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuManager.cpp:269. See src/game/world/WCH-LICENSE.txt.

class MenuFX {
public:
    class State;
    State* GetState(const char* name);
    State* GetCurrentState();
};

class MenuManager {
public:
    bool isCurrentState(const char* name) const;

private:
    unsigned char unobserved0[180];
    MenuFX* menuFX;  // +180
};

bool MenuManager::isCurrentState(const char* name) const
{
    MenuFX::State* state = menuFX->GetState(name);
    return state == menuFX->GetCurrentState();
}
