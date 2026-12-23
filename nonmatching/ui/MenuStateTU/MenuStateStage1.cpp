// MenuState.cpp translation unit (retail sources/Game/Menus/MenuState.cpp), stage 1.
// Not credited: see README.md in this directory.
// Merged from the per-function research units (MenuStateStubs.cpp,
// MenuStateTrivialFamily.cpp, MenuStateSmallFamily.cpp,
// MenuStateWidgetFocusFamily.cpp, MenuInGameLostFocusFamily.cpp,
// MenuStateShowSounds.cpp, MenuInfosUpdate.cpp, InfoAchievementsLostFocus.cpp and
// the MenusDestructorsPart*.cpp units). Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuState.h and
// MenuState.cpp; see src/game/world/WCH-LICENSE.txt. Miami widget indices, field
// offsets and virtual slot order were observed independently (retail vtables in
// .data.rel.ro 0x6502a0-0x650c90).
//
// Each class declares first the virtual that is its key function in this unit, so the
// unit emits exactly the vtables whose key function it defines. MenuFX::State's hooks
// and the Menus::* destructors are header-inline: retail keeps them as weak COMDAT
// copies referenced by those vtables. Only consumed fields are laid out; no complete
// object size is claimed.

void operator delete(void*) throw();

namespace glitch {
namespace core {
template <class T>
class vector3d;
}
}  // namespace glitch

namespace gameswf {
template <typename T>
class array {
public:
    array() : m_buffer(0), m_size(0), m_buffer_size(0) {}
private:
    T* m_buffer;
    int m_size;
    int m_buffer_size;
};
void free_internal(void* pointer, unsigned int size);
class character;
struct weak_proxy {
    int refCount;
    bool alive;
    void dropRef()
    {
        if (--refCount == 0)
            free_internal(this, 0);
    }
};
template <class T>
class weak_ptr {
public:
    ~weak_ptr()
    {
        if (proxy)
            proxy->dropRef();
    }
private:
    weak_proxy* proxy;
    T* pointer;
};
}  // namespace gameswf

namespace RenderFX {
class Event {
public:
    unsigned char unobserved0[36];
    bool consumed;  // +36
};
}  // namespace RenderFX

class MenuState;

class MenuWidget {
public:
    void SetListener(MenuState* listener);
};

namespace Widgets {
class IGMenu : public MenuWidget {
public:
    enum eButton { Invalid = -1, First, Second, Third, Fourth, Fifth };
    void SetActiveButton(eButton button, bool refresh);
};
class Dialog : public MenuWidget {
public:
    void SetMessage(int id);
};
class Confirm : public Dialog {};
class ConfirmPayment : public Confirm {
public:
    void SetPrice(int amount);
};
class Title : public MenuWidget {
public:
    void SetIcon(const char* icon);
};
}  // namespace Widgets

class MenuManager {
public:
    static MenuManager* getInstance();
    int getDepth() const;
    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }
private:
    unsigned char unobservedPrefix[488];
    MenuWidget** widgets;  // +488
    int widgetCount;       // +492
};

static inline MenuWidget* getWidgetByIndex(int index)
{
    return MenuManager::getInstance()->getWidgetByIndex(index);
}

class StateMachine {
public:
    static StateMachine* getInstance();
    void popState();
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop,
                       int channel);
};

class MenuFX {
public:
    class State {
    public:
        virtual ~State() {}
        virtual void Create() {}
        virtual void Show() {}
        virtual void Hide() {}
        virtual void GotFocus() {}
        virtual void LostFocus() {}
        virtual void Update() {}
        virtual void Update(int) { Update(); }
        virtual void UpdateBackground() {}
        virtual void UpdateBackground(int) { UpdateBackground(); }
        virtual void OnEvent(RenderFX::Event&) {}
        virtual void OnFSCommand(const char*, const char*) {}
        virtual bool CanHandleEvent(RenderFX::Event&) { return true; }
    private:
        unsigned char unobserved4[68];
        gameswf::weak_ptr<gameswf::character> first;   // +72
        gameswf::weak_ptr<gameswf::character> second;  // +80
        unsigned char unobserved88[4];
    };
};

class MenuState : public MenuFX::State {
public:
    using MenuFX::State::Update;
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
    virtual bool IsModal() const { return false; }
    int GetDepth() const;
protected:
    gameswf::array<int> widgetIds;  // +92
    bool unknown104;
    int depth;                      // +108
};

namespace Menus {

class MainMenu : public MenuState {
public:
    virtual void LostFocus();
    virtual ~MainMenu() {}
    virtual void GotFocus();
    virtual void Update(int elapsed);
    virtual bool Notify(const MenuWidget* widget, int event);
};

class Dialog : public MenuState {
public:
    virtual void LostFocus();
    virtual ~Dialog() {}
    virtual void GotFocus();
    virtual Widgets::Dialog* GetWidget() = 0;
    void SetMessage(int id);
};

class Confirm : public Dialog {
public:
    virtual void GotFocus();
    virtual ~Confirm() {}
    virtual bool Notify(const MenuWidget* widget, int event);
    virtual bool IsModal() const { return true; }
    virtual Widgets::Confirm* GetWidget();
private:
    unsigned char unobserved112[4];
    bool confirmed;  // +116
};

class ConfirmPayment : public Confirm {
public:
    virtual Widgets::ConfirmPayment* GetWidget();
    virtual ~ConfirmPayment() {}
    void SetPrice(int amount);
};

class InGameMenu : public MenuState {
public:
    virtual void LostFocus();
    virtual ~InGameMenu() {}
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class Infos : public InGameMenu {
public:
    virtual void Update(int elapsed);
    virtual ~Infos() {}
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class InfoStatistics : public Infos {
public:
    virtual void GotFocus();
    virtual ~InfoStatistics() {}
    virtual void OnFSCommand(const char* command, const char* arguments);
};

class InfoAchievements : public Infos {
public:
    virtual void LostFocus();
    virtual ~InfoAchievements() {}
    virtual void GotFocus();
    virtual void OnFSCommand(const char* command, const char* arguments);
    virtual bool Notify(const MenuWidget* widget, int event);
};

class InfoHelp : public Infos {
public:
    virtual void LostFocus();
    virtual ~InfoHelp() {}
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class Options : public InGameMenu {
public:
    virtual void GotFocus();
    virtual ~Options() {}
    virtual bool Notify(const MenuWidget* widget, int event);
};

class OptionControls : public Options {
public:
    virtual void GotFocus();
    virtual ~OptionControls() {}
};

class OptionVolumes : public Options {
public:
    virtual void LostFocus();
    virtual ~OptionVolumes() {}
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class Services : public InGameMenu {
public:
    virtual void GotFocus();
    virtual ~Services() {}
    virtual bool Notify(const MenuWidget* widget, int event);
};

class ServiceCorruption : public Services {
public:
    virtual void LostFocus();
    virtual ~ServiceCorruption() {}
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class ServiceCarRental : public Services {
public:
    virtual void LostFocus();
    virtual ~ServiceCarRental() {}
    virtual void GotFocus();
    virtual void Update(int elapsed);
    virtual bool Notify(const MenuWidget* widget, int event);
};

class InGameCarRental : public ServiceCarRental {
public:
    virtual void Hide();
    virtual ~InGameCarRental() {}
    virtual void GotFocus();
};

class ServiceWeaponShop : public Services {
public:
    virtual void LostFocus();
    virtual ~ServiceWeaponShop() {}
    virtual void GotFocus();
    virtual void Update(int elapsed);
    virtual bool Notify(const MenuWidget* widget, int event);
};

class InGameWeaponShop : public ServiceWeaponShop {
public:
    virtual void Hide();
    virtual ~InGameWeaponShop() {}
    virtual void GotFocus();
};

class ServiceMissions : public Services {
public:
    virtual void LostFocus();
    virtual ~ServiceMissions() {}
    virtual void Show();
    virtual void GotFocus();
    virtual void Update(int elapsed);
    virtual bool Notify(const MenuWidget* widget, int event);
};

class Map : public InGameMenu {
public:
    virtual void OnEvent(RenderFX::Event& event);
    virtual ~Map() {}
    virtual void GotFocus();
    virtual void LostFocus();
    virtual void Update(int elapsed);
    virtual bool Notify(const MenuWidget* widget, int event);
    void DisableConfirmation();
private:
    bool confirmationEnabled;  // +112
    int inputDelay;            // +116
};

class Achievement : public MenuState {
public:
    virtual void LostFocus();
    virtual ~Achievement() {}
    virtual void Show();
    virtual void GotFocus();
    virtual void Update();
private:
    int displayTime;  // +112
};

class Tutorial : public MenuState {
public:
    virtual void LostFocus();
    virtual ~Tutorial() {}
    virtual void Show();
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class BlockingTutorial : public Tutorial {
public:
    virtual void LostFocus();
    virtual ~BlockingTutorial() {}
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
};

}  // namespace Menus

// --- MenuState defaults --------------------------------------------------------------

void MenuState::Create() {}
void MenuState::LostFocus() {}
bool MenuState::Notify(const MenuWidget*, int) { return false; }
int MenuState::GetDepth() const { return depth; }

void Menus::Map::DisableConfirmation()
{
    confirmationEnabled = false;
}

void MenuState::Update(int)
{
    Update();
}

void MenuState::Show()
{
    depth = MenuManager::getInstance()->getDepth();
}

// --- Small overrides -----------------------------------------------------------------

Widgets::ConfirmPayment* Menus::ConfirmPayment::GetWidget()
{
    return static_cast<Widgets::ConfirmPayment*>(getWidgetByIndex(30));
}

Widgets::Confirm* Menus::Confirm::GetWidget()
{
    return static_cast<Widgets::Confirm*>(getWidgetByIndex(21));
}

void Menus::MainMenu::LostFocus()
{
    MenuState::LostFocus();
    getWidgetByIndex(0)->SetListener(0);
}

void Menus::Dialog::LostFocus()
{
    MenuState::LostFocus();
    GetWidget()->SetListener(0);
}

void Menus::ServiceMissions::LostFocus()
{
    MenuState::LostFocus();
    getWidgetByIndex(18)->SetListener(0);
}

void Menus::InGameMenu::LostFocus()
{
    MenuState::LostFocus();
    getWidgetByIndex(1)->SetListener(0);
}

void Menus::InfoHelp::LostFocus()
{
    InGameMenu::LostFocus();
    getWidgetByIndex(18)->SetListener(0);
}

void Menus::ServiceCorruption::LostFocus()
{
    InGameMenu::LostFocus();
    getWidgetByIndex(5)->SetListener(0);
}

void Menus::ServiceCarRental::LostFocus()
{
    InGameMenu::LostFocus();
    getWidgetByIndex(18)->SetListener(0);
}

void Menus::ServiceWeaponShop::LostFocus()
{
    InGameMenu::LostFocus();
    getWidgetByIndex(18)->SetListener(0);
}

void Menus::Achievement::LostFocus()
{
    MenuState::LostFocus();
    getWidgetByIndex(10)->SetListener(0);
}

void Menus::BlockingTutorial::LostFocus()
{
    MenuState::LostFocus();
    getWidgetByIndex(24)->SetListener(0);
}

void Menus::Tutorial::LostFocus()
{
    MenuState::LostFocus();
    getWidgetByIndex(23)->SetListener(0);
}

void Menus::ConfirmPayment::SetPrice(int amount)
{
    static_cast<Widgets::ConfirmPayment*>(getWidgetByIndex(30))->SetPrice(amount);
}

void Menus::Dialog::SetMessage(int id)
{
    GetWidget()->SetMessage(id);
}

void Menus::InfoAchievements::LostFocus()
{
    static_cast<Widgets::Title*>(getWidgetByIndex(15))->SetIcon(0);
    InGameMenu::LostFocus();
    getWidgetByIndex(18)->SetListener(0);
}

void Menus::Infos::Update(int elapsed)
{
    MenuState::Update(elapsed);
    MenuManager::getInstance();
}

void Menus::Map::OnEvent(RenderFX::Event& event)
{
    if (inputDelay > 0)
        event.consumed = true;
    else
        MenuState::OnEvent(event);
}

void Menus::Confirm::GotFocus()
{
    Dialog::GotFocus();
    confirmed = false;
}

void Menus::InGameCarRental::Hide()
{
    MenuState::Hide();
    StateMachine::getInstance()->popState();
}

void Menus::InGameWeaponShop::Hide()
{
    MenuState::Hide();
    StateMachine::getInstance()->popState();
}

void Menus::OptionVolumes::LostFocus()
{
    Options::GotFocus();
    getWidgetByIndex(7)->SetListener(0);
}

void Menus::InfoStatistics::GotFocus()
{
    Infos::GotFocus();
    static_cast<Widgets::IGMenu*>(getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Second, true);
}

void Menus::OptionControls::GotFocus()
{
    Options::GotFocus();
    static_cast<Widgets::IGMenu*>(getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Second, true);
}

void Menus::Achievement::GotFocus()
{
    MenuState::GotFocus();
    getWidgetByIndex(10)->SetListener(this);
}

void Menus::BlockingTutorial::GotFocus()
{
    MenuState::GotFocus();
    getWidgetByIndex(24)->SetListener(this);
}

void Menus::Tutorial::GotFocus()
{
    MenuState::GotFocus();
    getWidgetByIndex(23)->SetListener(this);
}

void Menus::Tutorial::Show()
{
    MenuState::Show();
    SoundManager::getInstance()->fireAndForget(106, 0, false, 0);
}

void Menus::Achievement::Show()
{
    MenuState::Show();
    SoundManager::getInstance()->fireAndForget(105, 0, false, 0);
    displayTime = 5000;
}
