// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp:1418. See src/game/world/WCH-LICENSE.txt.
//
// Partial ABI views only. The manager widget table is at +0x1e8/+0x1ec.

namespace gameswf {
template<class T> class array {
public:
    int size() const { return m_size; }
    const T& operator[](int index) const { return m_buffer[index]; }

    T* m_buffer;
    int m_size;
    int m_buffer_size;
};
}

class MenuWidget {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void UpdateLocalization(); // +24
};

class MenuManager {
public:
    static MenuManager* getInstance();
    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < m_widgetCount ? m_widgets[index] : 0;
    }

    unsigned char unknown0[0x1e8];
    MenuWidget** m_widgets; // +0x1e8
    int m_widgetCount;      // +0x1ec
};

class MenuState {
public:
    void UpdateLocalization();

    unsigned char unknown0[92];
    gameswf::array<int> m_widgetIds; // +92
};

typedef char MenuStateWidgetIdsOffset[__builtin_offsetof(MenuState, m_widgetIds) == 92 ? 1 : -1];

void MenuState::UpdateLocalization()
{
    const int count = m_widgetIds.size();
    MenuManager* manager = MenuManager::getInstance();
    for (int i = 0; i < count; ++i) {
        const int index = m_widgetIds[i];
        MenuWidget* widget = index < 0 ? 0 : manager->getWidgetByIndex(index);
        widget->UpdateLocalization();
    }
}
