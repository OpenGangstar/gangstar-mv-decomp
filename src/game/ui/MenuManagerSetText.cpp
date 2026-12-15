// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuManager.cpp:236 and 487. See src/game/world/WCH-LICENSE.txt.
//
// Miami differences: 23 text slots. Partial ABI views only.

extern "C" int strcmp(const char*, const char*);

class StringManager {
public:
    const char* getString(int id) const;
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179e0];
    StringManager* m_strings; // +0x179e0
};

class MenuFX {
public:
    class State {
    public:
        const char* getName() const { return m_name; }
        unsigned char unknown0[8];
        char m_name[1]; // +8, inline name storage
    };
    State* GetCurrentState();
};

class MenuManager {
public:
    // Underlying range left at int width; Miami uses 23 slots.
    enum eText { TextFirst = 0, TextForceInt = 0x7fffffff };

    bool setText(eText slot, int textId, int* arguments);
    bool setText(eText slot, const char* text, int* arguments);
    int getTextId(eText slot) const;
    void popTo(const char* name, bool popTarget, bool silent);
    void pop(bool silent);
    int getDepth() const;

    unsigned char unknown0[180];
    MenuFX* m_menuFX;    // +180
    unsigned char unknown184[8];
    int m_textIds[23];   // +192
};

typedef char MenuManagerTextOffset[__builtin_offsetof(MenuManager, m_textIds) == 192 ? 1 : -1];

bool MenuManager::setText(eText slot, int textId, int* arguments)
{
    if (static_cast<unsigned int>(slot) < 23 && getTextId(slot) != textId) {
        const char* text = textId == -1 ? 0
            : Application::GetInstance()->m_strings->getString(textId);
        if (setText(slot, text, arguments)) {
            m_textIds[slot] = textId;
            return true;
        }
        return false;
    }
    if (textId == -1) {
        setText(slot, static_cast<const char*>(0), arguments);
        return true;
    }
    return false;
}

void MenuManager::popTo(const char* name, bool popTarget, bool silent)
{
    while (getDepth() > 0 && strcmp(m_menuFX->GetCurrentState()->getName(), name) != 0)
        pop(silent);
    if (__builtin_expect(!popTarget, true))
        return;
    pop(silent);
}
