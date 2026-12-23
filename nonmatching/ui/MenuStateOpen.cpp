// Functions of MenuState.cpp (translation unit 14947) that the verified unit tu-menu-state
// leaves out. Compiles on top of the verified source; see MenuStateOpen.md for each status.

#include "../../src/game/ui/MenuState.cpp"

namespace glitch {
namespace ps {
// From the particle headers; its dynamic initializer puts it first in the TU's .bss.
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}  // namespace ps
}  // namespace glitch

// The AI headers' vehicle transition tables, instantiated in every file that includes them.
// Retail addresses them from anchors of their own, apart from the other .rodata objects of
// this file, which GCC does for tables placed in .rodata by name.
namespace gameloft {
namespace ai {

struct TransitionList {
    TransitionList(const unsigned int* values, unsigned int length)
        : transitions(values), count(length) {}

    const unsigned int* transitions;
    unsigned int count;
};

static const unsigned int civ_vehicle_trans[9]
    __attribute__((section(".rodata"))) = {
    0, 2, 3,
    1, 0, 1,
    1, 2, 3,
};

static const unsigned int cop_vehicle_trans[33]
    __attribute__((section(".rodata"))) = {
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

static const unsigned int scripted_vehicle_trans[18]
    __attribute__((section(".rodata"))) = {
    1, 0, 1,
    1, 2, 1,
    5, 0, 5,
    5, 6, 3,
    3, 7, 5,
    3, 5, 7,
};

static TransitionList civ_vehicle(civ_vehicle_trans, 9);
static TransitionList cop_vehicle(cop_vehicle_trans, 33);
static TransitionList scripted_vehicle(scripted_vehicle_trans, 18);

}  // namespace ai
}  // namespace gameloft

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

static const char numberFormat[] __attribute__((section(".rodata._ZL12numberFormat"))) =
    "%d";
static const char paddedNumberFormat[] __attribute__((section(".rodata._ZL18paddedNumberFormat"))) =
    "%d%d";

MenuState::~MenuState()
{
}

void Menus::Achievement::SetAchievement(const AchievementManager::Achievement* achievement)
{
    Widgets::Achievement* widget = static_cast<Widgets::Achievement*>(getWidgetByIndex(10));
    widget->SetTitle(achievement->title);

    char icon[16] = "achievement";
    char number[16];
    if (achievement->icon < 10)
        sprintf(number, paddedNumberFormat, 0, achievement->icon);
    else
        sprintf(number, numberFormat, achievement->icon);
    strcat(icon, number);
    widget->SetIcon(icon);
}

void Menus::InfoHelp::GotFocus()
{
    Infos::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    arrows->SetListener(this);
    arrows->SetPageCount(s_helpPageCount, 0, !unknown112);
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button2, true);
}

namespace Menus {

ServiceWeaponShop::ServiceWeaponShop(const char* name)
    : Services(name), scale(1.0f), inGame(false), selectedWeapon(-1)
{
    const int ids[] = { 17, 16, 3, 18, 20 };
    widgetIds.append(ids, 5);
}

ServiceCarRental::ServiceCarRental(const char* name)
    : Services(name), scale(1.0f), selectedVehicle(-1)
{
    const int ids[] = { 16, 3, 18, 20 };
    widgetIds.append(ids, 4);
}

InfoHelp::InfoHelp()
    : Infos(infoHelpName)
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
