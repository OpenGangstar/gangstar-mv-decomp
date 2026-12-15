// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuManager.cpp:410. See src/game/world/WCH-LICENSE.txt.
//
// Miami differences: 35 widget slots instead of 32, and gameswf keeps the
// visibility flag as a plain byte at character+171 (inline accessors)
// instead of the WCH virtual get_visible/set_visible pair. The play state
// is still a virtual call, at vtable slot 38 (+152).

namespace gameswf {
// Partial view. Only the observed vtable slot and visibility byte are used.
class character {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void unknownSlot15();
    virtual void unknownSlot16();
    virtual void unknownSlot17();
    virtual void unknownSlot18();
    virtual void unknownSlot19();
    virtual void unknownSlot20();
    virtual void unknownSlot21();
    virtual void unknownSlot22();
    virtual void unknownSlot23();
    virtual void unknownSlot24();
    virtual void unknownSlot25();
    virtual void unknownSlot26();
    virtual void unknownSlot27();
    virtual void unknownSlot28();
    virtual void unknownSlot29();
    virtual void unknownSlot30();
    virtual void unknownSlot31();
    virtual void unknownSlot32();
    virtual void unknownSlot33();
    virtual void unknownSlot34();
    virtual void unknownSlot35();
    virtual void unknownSlot36();
    virtual void unknownSlot37();
    virtual int get_play_state() const; // +152

    bool get_visible() const { return m_visible != 0; }
    void set_visible(bool visible) { m_visible = visible; }

    unsigned char unknown4[167];
    bool m_visible; // +171
};
}

class MenuWidget {
public:
    bool IsVisible() const;
    gameswf::character* getCharacter() const { return m_character; }

    const void* vtable;
    gameswf::character* m_character; // +4
};

class MenuManager {
public:
    bool updateWidgetVisibility();

    unsigned char unknown0[0x1e8];
    MenuWidget** m_widgets; // +0x1e8
    int m_widgetCount;      // +0x1ec
};

typedef char MenuWidgetsOffset[__builtin_offsetof(MenuManager, m_widgets) == 0x1e8 ? 1 : -1];

bool MenuManager::updateWidgetVisibility()
{
    bool allHidden = true;
    for (int index = 0; index < 35; ++index) {
        MenuWidget* widget = index < m_widgetCount ? m_widgets[index] : 0;
        if (widget->IsVisible()) {
            allHidden = false;
        } else if (widget->getCharacter()->get_visible()) {
            if (widget->getCharacter()->get_play_state() == 1)
                widget->getCharacter()->set_visible(false);
            else
                allHidden = false;
        }
    }
    return allHidden;
}
