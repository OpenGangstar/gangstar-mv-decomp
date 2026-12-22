// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp (Widgets::IGMenu::HideButtons/ShowButtons). Its
// MIT notice is retained in WCH-LICENSE.txt. Miami formats the five
// widgetIGMenu.groupBoutons.btnMenu%d paths into a 64-byte stack buffer.

extern "C" int sprintf(char* buffer, const char* format, ...);

class RenderFX {
public:
    void SetVisible(const char* path, bool visible);
};

class MenuWidget {
public:
    virtual ~MenuWidget();

protected:
    void* character;
    RenderFX* renderFX;
};

namespace Widgets {
class IGMenu : public MenuWidget {
public:
    void HideButtons();
    void ShowButtons();
};
}

static const char igMenuButtonPathFormat[] = "widgetIGMenu.groupBoutons.btnMenu%d";

void Widgets::IGMenu::HideButtons()
{
    char path[64];
    for (int index = 0; index < 5; ++index) {
        sprintf(path, igMenuButtonPathFormat, index);
        renderFX->SetVisible(path, false);
    }
}

void Widgets::IGMenu::ShowButtons()
{
    char path[64];
    for (int index = 0; index < 5; ++index) {
        sprintf(path, igMenuButtonPathFormat, index);
        renderFX->SetVisible(path, true);
    }
}
