// Menus::InGameWeaponShop constructor. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuState.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Drops widget 19, uses scale 0.75 and marks the shop as in-game.

namespace gameswf {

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

class Tutorial : public MenuState {
public:
    Tutorial(const char* name);
    virtual ~Tutorial();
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

class ServiceWeaponShop : public Services {
public:
    ServiceWeaponShop(const char* name);
    virtual ~ServiceWeaponShop();

protected:
    float scale;         // 112
    bool inGame;         // 116
    int selectedWeapon;  // 120
};

class InGameWeaponShop : public ServiceWeaponShop {
public:
    InGameWeaponShop();
    virtual ~InGameWeaponShop();
};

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

}  // namespace Menus
