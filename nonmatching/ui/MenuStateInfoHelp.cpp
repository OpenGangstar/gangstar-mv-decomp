// Menus::InfoHelp constructor and GotFocus. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuState.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// MenuState.cpp starts with header statics: glitch::ps::vHalf and three AI
// transition lists. Their dynamic initialiser puts them in front of
// Menus::s_helpPageCount in the translation unit's anchored .bss. Miami keeps
// only the three vehicle transition tables.

namespace glitch {
namespace core {
template <typename T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X;
    T Y;
    T Z;
};
}  // namespace core
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}  // namespace glitch

namespace gameloft {
namespace ai {

typedef unsigned int TransitionWord;

struct LocalTransitionList {
    const unsigned int* transitions;
    unsigned int count;
    LocalTransitionList(const unsigned int* values, unsigned int length)
        : transitions(values), count(length) {}
};

static const TransitionWord civ_vehicle_trans[9] __attribute__((section(".rodata.ai_transitions"))) = {
    0, 2, 3,
    1, 0, 1,
    1, 2, 3,
};

static const TransitionWord cop_vehicle_trans[33] __attribute__((section(".rodata.ai_transitions"))) = {
    1, 0, 1,
    1, 2, 5,
    1, 3, 5,
    5, 4, 6,
    5, 6, 3,
    3, 7, 5,
    3, 4, 2,
    6, 3, 5,
    6, 0, 2,
    2, 3, 5,
    2, 1, 1,
};

static const TransitionWord scripted_vehicle_trans[18] __attribute__((section(".rodata.ai_transitions"))) = {
    1, 0, 1,
    1, 2, 1,
    5, 0, 5,
    5, 6, 3,
    3, 7, 5,
    3, 5, 7,
};

static LocalTransitionList civ_vehicle(civ_vehicle_trans, 9);
static LocalTransitionList cop_vehicle(cop_vehicle_trans, 33);
static LocalTransitionList scripted_vehicle(scripted_vehicle_trans, 18);

}  // namespace ai
}  // namespace gameloft

namespace gameswf {

class player_context;

template <class T>
class array {
public:
    void append(const T* data, int count);
    void remove(int index);

    T* elements;
    int size;
    int capacity;
};

}  // namespace gameswf

class MenuState;

class MenuWidget {
public:
    void SetListener(MenuState* listener);
};

class MenuManager {
public:
    static MenuManager* getInstance();

    void* getWidgetByIndex(int index) const
    {
        return __builtin_expect(index < widgetCount, 1) ? widgets[index] : 0;
    }

private:
    unsigned char unknown0[488];
    MenuWidget** widgets;  // 488
    int widgetCount;       // 492
};

// MenuState: vtable, name and widget state; widget indices at +92.
class MenuState {
public:
    MenuState(const char* name);
    virtual ~MenuState();

protected:
    unsigned char unknown4[88];
    gameswf::array<int> widgetIds;  // 92
    unsigned char unknown104[8];
};

namespace Widgets {

class IGMenu : public MenuWidget {
public:
    enum eButton { Button0, Button1, Button2, Button3 };
    void SetActiveButton(eButton button, bool active);
};

class Arrows : public MenuWidget {
public:
    void SetPageCount(int count, int page, bool enabled);
};

}  // namespace Widgets

namespace Menus {

class InGameMenu : public MenuState {
public:
    InGameMenu(const char* name);
    virtual ~InGameMenu();
};

class Infos : public InGameMenu {
public:
    Infos(const char* name);
    virtual ~Infos();
    void GotFocus();

protected:
    bool hideArrows;  // 112
    bool unknown113;
    bool unknown114;
};

class InfoHelp : public Infos {
public:
    InfoHelp();
    virtual ~InfoHelp();
    void GotFocus();
};

struct HelpCategory {
    int title;
    int firstPage;
    int endPage;
};

static int s_helpPageCount;

static const HelpCategory s_helpCategories[] = {
    { 4203, 4204, 4205 },
    { 4206, 4207, 4210 },
    { 4211, 4212, 4215 },
    { 4216, 4217, 4218 },
    { 4223, 4224, 4225 },
    { 4226, 4227, 4228 },
    { 4219, 4220, 4222 },
    { 4229, 4230, 4231 },
};

class Services : public MenuState {
public:
    Services(const char* name);
    virtual ~Services();
};

class ServiceWeaponShop : public Services {
public:
    ServiceWeaponShop(const char* name);
    virtual ~ServiceWeaponShop();

protected:
    float scale;         // 112
    bool inGame;         // 116
    int selectedWeapon;  // 120
};

ServiceWeaponShop::ServiceWeaponShop(const char* name)
    : Services(name), scale(1.0f), inGame(false), selectedWeapon(-1)
{
    const int ids[] = { 17, 16, 3, 18, 20 };
    widgetIds.append(ids, 5);
}

class ServiceCarRental : public Services {
public:
    ServiceCarRental(const char* name);
    virtual ~ServiceCarRental();

protected:
    float scale;          // 112
    int selectedVehicle;  // 116
};

ServiceCarRental::ServiceCarRental(const char* name)
    : Services(name), scale(1.0f), selectedVehicle(-1)
{
    const int ids[] = { 16, 3, 18, 20 };
    widgetIds.append(ids, 4);
}

void InfoHelp::GotFocus()
{
    Infos::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    arrows->SetListener(this);
    arrows->SetPageCount(s_helpPageCount, 0, !hideArrows);
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button2, true);
}

InfoHelp::InfoHelp()
    : Infos("InfoHelp")
{
    const int ids[] = { 18, 15, 13 };
    widgetIds.append(ids, 3);
    if (s_helpPageCount == 0) {
        int count = 0;
        for (unsigned int i = 0; i < sizeof(s_helpCategories) / sizeof(s_helpCategories[0]); ++i)
            count += s_helpCategories[i].endPage - s_helpCategories[i].firstPage;
        s_helpPageCount = count;
    }
}

}  // namespace Menus
