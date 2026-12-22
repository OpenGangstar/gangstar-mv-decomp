// Menus::InGameMenu, Options, Services, Tutorial and Dialog constructors.
// Class shapes adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp; see src/game/rendering/WCH-LICENSE.txt.
// Widget ids are from Miami retail assembly.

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

class MenuState {
public:
    MenuState(const char* name);
    virtual ~MenuState();

protected:
    unsigned char unknown4[88];
    gameswf::array<int> widgetIds;  // +92
    unsigned char unknown104[8];
};

namespace Menus {

class InGameMenu : public MenuState {
public:
    InGameMenu(const char* name);
    virtual ~InGameMenu();
};

InGameMenu::InGameMenu(const char* name) : MenuState(name)
{
    const int ids[] = { 29, 1 };
    widgetIds.append(ids, 2);
}

class Options : public InGameMenu {
public:
    Options(const char* name);
    virtual ~Options();
};

Options::Options(const char* name) : InGameMenu(name)
{
    const int ids[] = { 17, 19 };
    widgetIds.append(ids, 2);
}

class Services : public InGameMenu {
public:
    Services(const char* name);
    virtual ~Services();
};

Services::Services(const char* name) : InGameMenu(name)
{
    const int ids[] = { 17, 19 };
    widgetIds.append(ids, 2);
}

class Tutorial : public MenuState {
public:
    Tutorial(const char* name);
    virtual ~Tutorial();
};

Tutorial::Tutorial(const char* name) : MenuState(name)
{
    const int ids[] = { 23 };
    widgetIds.append(ids, 1);
}

class Dialog : public MenuState {
public:
    Dialog(const char* name);
    virtual ~Dialog();
};

Dialog::Dialog(const char* name) : MenuState(name)
{
}

}  // namespace Menus
