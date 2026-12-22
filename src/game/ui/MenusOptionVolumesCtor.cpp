// Menus::OptionVolumes constructor. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuState.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami's volume options start with selection -2 and show widget 7.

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

class OptionVolumes : public Options {
public:
    OptionVolumes();
    virtual ~OptionVolumes();

private:
    int selection;  // 112
};

static const char optionVolumesName[] = "OptionVolumes";

OptionVolumes::OptionVolumes()
    : Options(optionVolumesName), selection(-2)
{
    const int widgetId = 7;
    widgetIds.append(&widgetId, 1);
}

}  // namespace Menus
