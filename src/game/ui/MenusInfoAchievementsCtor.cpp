// Menus::InfoAchievements constructor. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuState.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami's achievements page sets the Infos flag at +113 and shows widgets 11, 18 and 15.

namespace gameswf {

template <class T>
class array {
public:
    void append(const T* data, int count);

private:
    T* buffer;
    int size;
    int capacity;
};

}  // namespace gameswf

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

namespace Menus {

class Options : public MenuState {
public:
    Options(const char* name);
    virtual ~Options();
};

class Services : public MenuState {
public:
    Services(const char* name);
    virtual ~Services();
};

class Dialog : public MenuState {
public:
    Dialog(const char* name);
    virtual ~Dialog();
};

class InGameMenu : public MenuState {
public:
    InGameMenu(const char* name);
    virtual ~InGameMenu();
};

class Infos : public InGameMenu {
public:
    Infos(const char* name);
    virtual ~Infos();

protected:
    bool unknown112;
    bool unknown113;
    bool unknown114;
};

}  // namespace Menus

namespace Menus {

class InfoAchievements : public Infos {
public:
    InfoAchievements();
    virtual ~InfoAchievements();
};

static const char infoAchievementsName[] = "InfoAchievements";

InfoAchievements::InfoAchievements()
    : Infos(infoAchievementsName)
{
    unknown113 = true;
    const int ids[] = { 11, 18, 15 };
    widgetIds.append(ids, 3);
}

}  // namespace Menus
