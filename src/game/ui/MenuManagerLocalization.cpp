// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuManager.cpp:502 and 762. See src/game/world/WCH-LICENSE.txt.
//
// Miami differences: 35 widget slots, 23 text slots and a fire-and-forget
// menu sound in popAll. Partial ABI views only.

namespace glitch { namespace core { template<class T> class vector3d; } }

class MenuWidget {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void UpdateLocalization(); // +24
    bool IsVisible() const;
};

class MenuFX {
public:
    unsigned char unknown0[280];
    int m_stackDepth; // +280
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int, const glitch::core::vector3d<float>*, bool, int);
};

class Application {
public:
    static Application* GetInstance();
};

class MenuManager {
public:
    // Underlying range left at int width; Miami uses 23 slots.
    enum eText { TextFirst = 0, TextForceInt = 0x7fffffff };

    void updateLocalization();
    void popAll(bool silent);
    void pop(bool silent);
    int getDepth() const;
    bool setText(eText slot, int id, int* arguments);

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < m_widgetCount ? m_widgets[index] : 0;
    }

    unsigned char unknown0[180];
    MenuFX* m_menuFX;           // +180
    unsigned char unknown184[8];
    int m_textIds[23];          // +192
    unsigned char unknown284[0x1e8 - 284];
    MenuWidget** m_widgets;     // +0x1e8
    int m_widgetCount;          // +0x1ec
};

typedef char MenuManagerTextOffset[__builtin_offsetof(MenuManager, m_textIds) == 192 ? 1 : -1];
typedef char MenuManagerWidgetOffset[__builtin_offsetof(MenuManager, m_widgets) == 0x1e8 ? 1 : -1];

void MenuManager::updateLocalization()
{
    Application::GetInstance();
    for (int index = 0; index < 35; ++index) {
        MenuWidget* widget = getWidgetByIndex(index);
        if (widget->IsVisible())
            widget->UpdateLocalization();
    }
    for (int index = 0; index < 23; ++index) {
        const eText slot = static_cast<eText>(index);
        const int previousId = m_textIds[index];
        setText(slot, -1, 0);
        setText(slot, previousId, 0);
    }
}

void MenuManager::popAll(bool silent)
{
    while (m_menuFX->m_stackDepth > 0)
        pop(true);

    if (!silent)
        SoundManager::getInstance()->fireAndForget(100, 0, false, 0);
}

