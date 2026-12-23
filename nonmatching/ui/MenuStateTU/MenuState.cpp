// MenuState.cpp translation unit (retail sources/Game/Menus/MenuState.cpp), staged merge draft.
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
inline void* operator new(__SIZE_TYPE__, void* place) { return place; }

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
    array() : elements(0), size(0), capacity(0) {}
    ~array() { resize(0); }
    void resize(int newSize)
    {
        const int oldSize = size;
        if (newSize < oldSize) {
            for (int i = newSize; i < oldSize; ++i)
                (elements + i)->~T();
        } else {
            for (int i = oldSize; i < newSize; ++i)
                new (elements + i) T();
        }
        size = newSize;
        reserve(newSize);
    }
    void reserve(int count);
    void append(const T* other, int count);
    void remove(int index);

    T* elements;
    int size;
    int capacity;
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
    enum eButton { Invalid = -1, Button0, Button1, Button2, Button3, Button4 };
    void SetActiveButton(eButton button, bool refresh);
    void SetButtonInfo(eButton button, int textId, bool enabled);
    void SetTitleText(int textId);
    void SetBackButtonText(int textId);
    void GoToFrame(const char* name);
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
class BlackBox : public MenuWidget {
public:
    enum eState { StateZero = 0 };
    void SetState(eState state);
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
    MenuState* getState(const char* name) const;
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
        explicit State(const char* name);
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
    explicit MenuState(const char* name);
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
    MainMenu();
    virtual void LostFocus();
    virtual ~MainMenu() {}
    virtual void GotFocus();
    virtual void Update(int elapsed);
    virtual bool Notify(const MenuWidget* widget, int event);
private:
    bool unknown112;
    bool unknown113;
};

class Dialog : public MenuState {
public:
    explicit Dialog(const char* name);
    virtual void LostFocus();
    virtual ~Dialog() {}
    virtual void GotFocus();
    virtual Widgets::Dialog* GetWidget() = 0;
    void SetMessage(int id);
};

class Confirm : public Dialog {
public:
    explicit Confirm(const char* name);
    virtual void GotFocus();
    virtual ~Confirm() {}
    virtual bool Notify(const MenuWidget* widget, int event);
    virtual bool IsModal() const { return true; }
    virtual Widgets::Confirm* GetWidget();
private:
    unsigned char unobserved112[4];
    bool confirmed;  // +116
    bool unknown117;
};

class ConfirmPayment : public Confirm {
public:
    explicit ConfirmPayment(const char* name);
    virtual Widgets::ConfirmPayment* GetWidget();
    virtual ~ConfirmPayment() {}
    void SetPrice(int amount);
};

class InGameMenu : public MenuState {
public:
    explicit InGameMenu(const char* name);
    virtual void LostFocus();
    virtual ~InGameMenu() {}
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class Infos : public InGameMenu {
public:
    explicit Infos(const char* name);
    virtual void Update(int elapsed);
    virtual ~Infos() {}
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
protected:
    bool unknown112;
    bool unknown113;
    bool unknown114;
};

class InfoStatistics : public Infos {
public:
    InfoStatistics();
    virtual void GotFocus();
    virtual ~InfoStatistics() {}
    virtual void OnFSCommand(const char* command, const char* arguments);
};

class InfoAchievements : public Infos {
public:
    InfoAchievements();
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
    explicit Options(const char* name);
    virtual void GotFocus();
    virtual ~Options() {}
    virtual bool Notify(const MenuWidget* widget, int event);
};

class OptionControls : public Options {
public:
    OptionControls();
    virtual void GotFocus();
    virtual ~OptionControls() {}
};

class OptionVolumes : public Options {
public:
    OptionVolumes();
    virtual void LostFocus();
    virtual ~OptionVolumes() {}
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
private:
    int selection;  // +112
};

class Services : public InGameMenu {
public:
    explicit Services(const char* name);
    virtual void GotFocus();
    virtual ~Services() {}
    virtual bool Notify(const MenuWidget* widget, int event);
};

class ServiceCorruption : public Services {
public:
    ServiceCorruption();
    virtual void LostFocus();
    virtual ~ServiceCorruption() {}
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class ServiceCarRental : public Services {
public:
    explicit ServiceCarRental(const char* name);
    virtual void LostFocus();
    virtual ~ServiceCarRental() {}
    virtual void GotFocus();
    virtual void Update(int elapsed);
    virtual bool Notify(const MenuWidget* widget, int event);
protected:
    float scale;          // +112
    int selectedVehicle;  // +116
};

class InGameCarRental : public ServiceCarRental {
public:
    InGameCarRental();
    virtual void Hide();
    virtual ~InGameCarRental() {}
    virtual void GotFocus();
};

class ServiceWeaponShop : public Services {
public:
    explicit ServiceWeaponShop(const char* name);
    virtual void LostFocus();
    virtual ~ServiceWeaponShop() {}
    virtual void GotFocus();
    virtual void Update(int elapsed);
    virtual bool Notify(const MenuWidget* widget, int event);
protected:
    float scale;         // +112
    bool inGame;         // +116
    int selectedWeapon;  // +120
};

class InGameWeaponShop : public ServiceWeaponShop {
public:
    InGameWeaponShop();
    virtual void Hide();
    virtual ~InGameWeaponShop() {}
    virtual void GotFocus();
};

class ServiceMissions : public Services {
public:
    ServiceMissions();
    virtual void LostFocus();
    virtual ~ServiceMissions() {}
    virtual void Show();
    virtual void GotFocus();
    virtual void Update(int elapsed);
    virtual bool Notify(const MenuWidget* widget, int event);
private:
    bool unknown112;
    bool unknown113;
    bool unknown114;
    bool unknown115;
};

class Map : public InGameMenu {
public:
    Map();
    virtual void OnEvent(RenderFX::Event& event);
    virtual ~Map() {}
    virtual void GotFocus();
    virtual void LostFocus();
    virtual void Update(int elapsed);
    virtual bool Notify(const MenuWidget* widget, int event);
    void DisableConfirmation();
private:
    bool confirmationEnabled;  // +112
    bool unknown113;
    int inputDelay;            // +116
};

class Achievement : public MenuState {
public:
    Achievement();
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
    explicit Tutorial(const char* name);
    virtual void LostFocus();
    virtual ~Tutorial() {}
    virtual void Show();
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class BlockingTutorial : public Tutorial {
public:
    BlockingTutorial();
    virtual void LostFocus();
    virtual ~BlockingTutorial() {}
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class Splash : public MenuState {
public:
    Splash();
    virtual ~Splash() {}
};

class Minisave : public Confirm {
public:
    Minisave();
    virtual ~Minisave() {}
};

class CopBribe : public ConfirmPayment {
public:
    CopBribe();
    virtual ~CopBribe() {}
};

class CarRepair : public ConfirmPayment {
public:
    CarRepair();
    virtual ~CarRepair() {}
};

class OptionLanguage : public Options {
public:
    virtual void GotFocus();
    OptionLanguage();
    virtual ~OptionLanguage() {}
};

class InfoAbout : public Infos {
public:
    virtual void OnFSCommand(const char* command, const char* arguments);
    InfoAbout();
    virtual ~InfoAbout() {}
    virtual void GotFocus();
    virtual void LostFocus();
    virtual void Update(int elapsed);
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
        ->SetActiveButton(Widgets::IGMenu::Button1, true);
}

void Menus::OptionControls::GotFocus()
{
    Options::GotFocus();
    static_cast<Widgets::IGMenu*>(getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button1, true);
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

MenuState::~MenuState()
{
}

// --- Constructors ------------------------------------------------------------------

MenuState::MenuState(const char* name)
    : MenuFX::State(name), widgetIds(), unknown104(false), depth(0)
{
}

namespace Menus {

Dialog::Dialog(const char* name) : MenuState(name)
{
}

static const char mainMenuName[] = "MainMenu";

MainMenu::MainMenu()
    : MenuState(mainMenuName), unknown112(false), unknown113(false)
{
    const int ids[] = { 0, 20 };
    widgetIds.append(ids, 2);
}

static const char splashName[] = "Splash";

Splash::Splash()
    : MenuState(splashName)
{
    const int widgetId = 25;
    widgetIds.append(&widgetId, 1);
}

Confirm::Confirm(const char* name)
    : Dialog(name), confirmed(false)
{
    const int widgetId = 21;
    widgetIds.append(&widgetId, 1);
    unknown117 = false;
}

static const char minisaveName[] = "Minisave";
static const char copBribeName[] = "CopBribe";
static const char carRepairName[] = "CarRepair";

Minisave::Minisave() : Confirm(minisaveName)
{
}

ConfirmPayment::ConfirmPayment(const char* name)
    : Confirm(name)
{
    gameswf::array<int>* ids = &widgetIds;
    for (int i = 0; i < ids->size; ++i) {
        if (ids->elements[i] == 21) {
            ids->remove(i);
            break;
        }
    }
    const int widgets[3] = {30, 16, 32};
    ids->append(widgets, 3);
}

CopBribe::CopBribe() : ConfirmPayment(copBribeName)
{
}

CarRepair::CarRepair() : ConfirmPayment(carRepairName)
{
}

InGameMenu::InGameMenu(const char* name) : MenuState(name)
{
    const int ids[] = { 29, 1 };
    widgetIds.append(ids, 2);
}

Infos::Infos(const char* name)
    : InGameMenu(name), unknown112(false)
{
    const int ids[] = { 17, 19 };
    widgetIds.append(ids, 2);
}

static const char infoStatisticsName[] = "InfoStatistics";

InfoStatistics::InfoStatistics()
    : Infos(infoStatisticsName)
{
    unknown113 = true;
    const int widgetId = 12;
    widgetIds.append(&widgetId, 1);
}

static const char infoAchievementsName[] = "InfoAchievements";

InfoAchievements::InfoAchievements()
    : Infos(infoAchievementsName)
{
    unknown113 = true;
    const int ids[] = { 11, 18, 15 };
    widgetIds.append(ids, 3);
}

static const char infoAboutName[] = "InfoAbout";

InfoAbout::InfoAbout()
    : Infos(infoAboutName)
{
    unknown114 = true;
    const int ids[] = { 14, 18 };
    widgetIds.append(ids, 2);
}

Options::Options(const char* name) : InGameMenu(name)
{
    const int ids[] = { 17, 19 };
    widgetIds.append(ids, 2);
}

static const char optionLanguageName[] = "OptionLanguage";

OptionLanguage::OptionLanguage()
    : Options(optionLanguageName)
{
    const int widgetId = 9;
    widgetIds.append(&widgetId, 1);
}

static const char optionControlsName[] = "OptionControls";

OptionControls::OptionControls()
    : Options(optionControlsName)
{
    const int widgetId = 8;
    widgetIds.append(&widgetId, 1);
}

static const char optionVolumesName[] = "OptionVolumes";

OptionVolumes::OptionVolumes()
    : Options(optionVolumesName), selection(-2)
{
    const int widgetId = 7;
    widgetIds.append(&widgetId, 1);
}

Services::Services(const char* name) : InGameMenu(name)
{
    const int ids[] = { 17, 19 };
    widgetIds.append(ids, 2);
}

static const char serviceCorruptionName[] = "ServiceCorruption";

ServiceCorruption::ServiceCorruption()
    : Services(serviceCorruptionName)
{
    const int ids[] = { 16, 5 };
    widgetIds.append(ids, 2);
}

static const char inGameCarRentalName[] = "InGameCarRental";

InGameCarRental::InGameCarRental()
    : ServiceCarRental(inGameCarRentalName)
{
    gameswf::array<int>* ids = &widgetIds;
    for (int i = 0; i < ids->size; ++i) {
        if (ids->elements[i] == 19) {
            ids->remove(i);
            break;
        }
    }
    scale = 0.75f;
}

static const char inGameWeaponShopName[] = "InGameWeaponShop";

InGameWeaponShop::InGameWeaponShop()
    : ServiceWeaponShop(inGameWeaponShopName)
{
    gameswf::array<int>* ids = &widgetIds;
    for (int i = 0; i < ids->size; ++i) {
        if (ids->elements[i] == 19) {
            ids->remove(i);
            break;
        }
    }
    scale = 0.75f;
    inGame = true;
}

static const char serviceMissionsName[] = "ServiceMissions";

ServiceMissions::ServiceMissions()
    : Services(serviceMissionsName), unknown112(false), unknown113(false),
      unknown114(false), unknown115(false)
{
    const int ids[] = { 6, 18, 15 };
    widgetIds.append(ids, 3);
}

static const char mapName[] = "Map";

Map::Map()
    : InGameMenu(mapName), confirmationEnabled(false), unknown113(false), inputDelay(0)
{
    const int ids[] = { 2, 4 };
    widgetIds.append(ids, 2);
}

static const char achievementName[] = "Achievement";

Achievement::Achievement()
    : MenuState(achievementName), displayTime(0)
{
    const int widgetId = 10;
    widgetIds.append(&widgetId, 1);
}

Tutorial::Tutorial(const char* name) : MenuState(name)
{
    const int ids[] = { 23 };
    widgetIds.append(ids, 1);
}

static const char blockingTutorialName[] = "BlockingTutorial";

BlockingTutorial::BlockingTutorial()
    : Tutorial(blockingTutorialName)
{
    gameswf::array<int>* ids = &widgetIds;
    for (int i = 0; i < ids->size; ++i) {
        if (ids->elements[i] == 23) {
            ids->remove(i);
            break;
        }
    }
    const int widgetId = 24;
    ids->append(&widgetId, 1);
}

// --- Four-button in-game menus (former menu-focus-family profile) ---------------------

static const char fourButtonMenuFrame[] = "Show4";
static const char infosMenuFrame[] = "Show5";

}  // namespace Menus

namespace {
template <int first, int second, int third, int fourth, int title, bool showFifthSlot>
inline void configureFourButtonMenu(MenuManager* manager)
{
    Widgets::IGMenu* menu = static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1));
    menu->SetButtonInfo(Widgets::IGMenu::Button0, first, true);
    menu->SetButtonInfo(Widgets::IGMenu::Button1, second, true);
    menu->SetButtonInfo(Widgets::IGMenu::Button2, third, true);
    menu->SetButtonInfo(Widgets::IGMenu::Button3, fourth, true);
    menu->SetTitleText(title);
    menu->SetBackButtonText(4140);
    menu->GoToFrame(showFifthSlot ? Menus::infosMenuFrame : Menus::fourButtonMenuFrame);
    static_cast<Widgets::BlackBox*>(manager->getWidgetByIndex(29))
        ->SetState(Widgets::BlackBox::StateZero);
}
}  // namespace

void Menus::Infos::GotFocus()
{
    InGameMenu::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    manager->getState(mapName)->GetDepth();
    configureFourButtonMenu<4200, 4201, 4202, 4116, 4156, true>(manager);
}

void Menus::Options::GotFocus()
{
    InGameMenu::GotFocus();
    configureFourButtonMenu<4119, 4115, 4100, 4126, 4155, false>(MenuManager::getInstance());
}

void Menus::Services::GotFocus()
{
    InGameMenu::GotFocus();
    configureFourButtonMenu<4162, 4158, 4159, 4161, 4154, false>(MenuManager::getInstance());
}
