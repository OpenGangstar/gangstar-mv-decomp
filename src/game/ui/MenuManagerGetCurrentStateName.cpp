// Reconstructed from Miami retail assembly. MenuFX::State keeps its name
// array at +8 (WCH MenuState.h: menu pointer +4, char name[64] +8).

class MenuFX {
public:
    class State {
    public:
        const char* getName() const { return name; }

    private:
        void* vtable;  // +0
        MenuFX* menu;  // +4
        char name[64]; // +8
    };

    State* GetCurrentState();
};

class MenuManager {
public:
    const char* GetCurrentStateName() const;

private:
    unsigned char unobserved0[180];
    MenuFX* menuFX;  // +180
};

const char* MenuManager::GetCurrentStateName() const
{
    if (!menuFX->GetCurrentState())
        return 0;
    return menuFX->GetCurrentState()->getName();
}
