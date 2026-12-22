// Destructors of the Miami menu framework: MenuManager, MenuFX, MenuState and
// Menus::OptionGameSettings, plus the MenuState constructors.
// Class shapes adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/RenderFX.h, menufx.cpp and src/game/ui/MenuState.h.
// WCH original contributions are under the MIT terms in ../rendering/WCH-LICENSE.txt.
// Offsets and the gameswf container shapes are from Miami retail assembly.

void CustomFree(void* pointer, int flags);

inline void* operator new(unsigned int, void* where)
{
    return where;
}

template <typename T>
inline void SafeDeleteArray(T*& pointer)
{
    delete[] pointer;
    pointer = 0;
}

namespace gameswf {
class character;
class player_context;
void free_internal(void* pointer, unsigned int size);

template <typename T>
class array {
public:
    ~array() { resize(0); }
    void resize(int new_size)
    {
        int old_size = m_size;
        for (int i = new_size; i < old_size; i++)
            (m_buffer + i)->~T();
        for (int i = old_size; i < new_size; i++)
            new (m_buffer + i) T();
        m_size = new_size;
        reserve(new_size);
    }
    void reserve(int capacity);
    T* m_buffer;
    int m_size;
    int m_buffer_size;
};

struct weak_proxy {
    void drop_ref()
    {
        if (--m_ref_count == 0)
            free_internal(this, 0);
    }
    int m_ref_count;
    bool m_alive;
};

template <typename T>
class weak_ptr {
public:
    ~weak_ptr()
    {
        if (m_proxy)
            m_proxy->drop_ref();
    }

private:
    weak_proxy* m_proxy;
    T* m_ptr;
};
}  // namespace gameswf

class MenuWidget;

class RenderFX {
public:
    struct Event;
    struct Cursor;

    class EventListener {
    public:
        virtual void OnEvent(Event& event) = 0;
        virtual void OnFSCommand(const char* command, const char* args) = 0;
        virtual bool CanHandleEvent(Event& event) = 0;
    };

    RenderFX();
    virtual ~RenderFX();
    virtual bool Load(const char* file, gameswf::player_context* context);
    virtual void Unload();
    virtual void Update(int elapsed, bool force);
    virtual void UpdateCursor(Cursor& cursor, int elapsed);

private:
    unsigned char unobserved4[252];
};

class MenuFX : public RenderFX, public RenderFX::EventListener {
public:
    class State {
    public:
        virtual ~State() {}
        virtual void Create();
        virtual void Show();
        virtual void Hide();
        virtual void GotFocus();
        virtual void LostFocus();
        virtual void Update();
        virtual void Update(int elapsed);
        virtual void UpdateBackground();
        virtual void UpdateBackground(int elapsed);
        virtual void OnEvent(Event& event);
        virtual void OnFSCommand(const char* command, const char* args);
        virtual bool CanHandleEvent(Event& event);

    protected:
        unsigned char unobserved4[68];
        gameswf::weak_ptr<gameswf::character> character;  // +72
        gameswf::weak_ptr<gameswf::character> background; // +80
        int unknown88;
    };

    virtual void Unload();
    virtual ~MenuFX();
    virtual void Update(int elapsed, bool force);
    virtual void OnEvent(Event& event);
    virtual void OnFSCommand(const char* command, const char* args);
    virtual bool CanHandleEvent(Event& event);
    virtual void SetFocusDefault();
    virtual void PushMenu(const char* name);
    virtual void SwitchMenu(const char* name);
    virtual void PopMenu();

private:
    gameswf::array<State*> states;      // +260
    bool unknown272;
    gameswf::array<State*> stateStack;  // +276
    bool unknown288;
};

MenuFX::~MenuFX()
{
}

class MenuState : public MenuFX::State {
public:
    virtual void Create();
    virtual ~MenuState();
    virtual void Show();
    virtual void Hide();
    virtual void GotFocus();
    virtual void LostFocus();
    virtual void Update(int elapsed);
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    virtual bool Notify(const MenuWidget* widget, int event);
    virtual bool IsModal() const;

private:
    gameswf::array<int> widgetIds;  // +92
};

MenuState::~MenuState()
{
}

class ScriptManager {
public:
    static ScriptManager* getInstance();

    unsigned char unobserved0[944];
    int gameSettingCount;  // +944
};

namespace Menus {

class InGameMenu : public MenuState {
public:
    virtual void GotFocus();
    virtual void LostFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class OptionGameSettings : public InGameMenu {
public:
    virtual void GotFocus();
    virtual ~OptionGameSettings();
    virtual void LostFocus();
    virtual bool Notify(const MenuWidget* widget, int event);

private:
    unsigned char unobserved104[44];
    char** values;  // +148
    char* labels;   // +152
};

OptionGameSettings::~OptionGameSettings()
{
    const int count = ScriptManager::getInstance()->gameSettingCount;
    for (int i = 0; i < count; i++) {
        char*& value = values[i];
        SafeDeleteArray(value);
    }
    SafeDeleteArray(values);
    SafeDeleteArray(labels);
}

}  // namespace Menus

class MenuManager {
public:
    virtual ~MenuManager();

private:
    struct OwnedBuffer {
        ~OwnedBuffer()
        {
            if (data)
                CustomFree(data, 0);
        }

        void* data;
        int unknown4;
        int unknown8;
    };

    unsigned char unobserved4[80];
    OwnedBuffer buffer;  // +84
    unsigned char unobserved96[392];
    gameswf::array<MenuWidget*> widgets;  // +488
    unsigned char unobserved500[20];
};

MenuManager::~MenuManager()
{
}
