// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuManager.cpp:428, 502 and 762. See src/game/world/WCH-LICENSE.txt.
//
// Miami differences: 35 widget slots and 23 text slots, a fire-and-forget
// menu sound in popAll, and an inlined gameswf weak pointer for the current
// state's character in topSetVisible. Partial ABI views only.

namespace glitch { namespace core { template<class T> class vector3d; } }

namespace gameswf {
void free_internal(void* pointer, unsigned int size);

// Shared alive flag behind gameswf::weak_ptr.
struct weak_proxy {
    int m_ref_count; // +0
    bool m_alive;    // +4

    bool is_alive() const { return m_alive; }
    void add_ref() { ++m_ref_count; }
    void drop_ref()
    {
        if (--m_ref_count != 0)
            return;
        delete this;
    }
    void operator delete(void* pointer) { free_internal(pointer, 0); }
};

template<class T> class smart_ptr {
public:
    void operator=(T* pointer) { set_ref(pointer); }
    void set_ref(T* pointer)
    {
        if (pointer != m_ptr) {
            if (m_ptr)
                m_ptr->drop_ref();
            m_ptr = pointer;
            if (m_ptr)
                m_ptr->add_ref();
        }
    }
    T* operator->() const { return m_ptr; }
    T* m_ptr;
};

template<class T> class weak_ptr {
public:
    T* get_ptr() const
    {
        check_proxy();
        return m_ptr;
    }
    void check_proxy() const
    {
        if (m_ptr && !m_proxy->is_alive()) {
            m_proxy = 0;
            m_ptr = 0;
        }
    }
    mutable smart_ptr<weak_proxy> m_proxy; // +0
    mutable T* m_ptr;                       // +4
};

// Partial view. Visibility is a plain byte at +171.
class character {
public:
    void set_visible(bool visible) { m_visible = visible; }
    unsigned char unknown0[171];
    bool m_visible; // +171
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
    bool IsVisible() const;
};

class MenuFX {
public:
    class State {
    public:
        gameswf::character* getCharacter() const { return m_character.get_ptr(); }
        unsigned char unknown0[72];
        gameswf::weak_ptr<gameswf::character> m_character; // +72
    };
    State* GetCurrentState();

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
    void topSetVisible(bool visible);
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

void MenuManager::topSetVisible(bool visible)
{
    if (getDepth() > 0)
        m_menuFX->GetCurrentState()->getCharacter()->set_visible(visible);
}
