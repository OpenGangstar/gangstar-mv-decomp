// Menus::InfoAbout::Notify, written from the Miami retail Thumb code. The
// About arrows (widget 18) flip the About text widget (14) between two string
// ranges; OK on the About widget pushes Confirm with a mission-state dependent
// message.

class MenuWidget {
public:
    virtual ~MenuWidget();
};

class MenuState {
public:
    virtual ~MenuState();
};

class MenuManager {
public:
    static MenuManager* getInstance();
    MenuState* getState(const char* name) const;
    void push(const char* name, bool keep);

    MenuWidget* getWidget(int index) const
    {
        MenuWidget* widget = 0;
        if (index < widgetCount)
            widget = widgets[index];
        return widget;
    }

private:
    unsigned char unknown0[0x1e8];
    MenuWidget** widgets;
    int widgetCount;
};

class Mission {
public:
    int getState() const;
};

class StoryManager {
public:
    static StoryManager* getInstance();

    int unknown0;
    Mission* mission;
};

namespace Widgets {
class Arrows : public MenuWidget {
public:
    int GetCurrentPage() const;
};

class About : public MenuWidget {
public:
    void SetStringIDs(int first, int last);
};
}

namespace Menus {
class Dialog {
public:
    void SetMessage(int id);
};

class Infos : public MenuState {
public:
    bool Notify(const MenuWidget* widget, int event);
};

class InfoAbout : public Infos {
public:
    bool Notify(const MenuWidget* widget, int event);

private:
    unsigned char unknown4[113 - 4];
    bool confirmReturn;
};
}

static const char confirmMenuName[] = "Confirm";

enum {
    AboutArrowsWidget = 18,
    AboutTextWidget = 14
};

bool Menus::InfoAbout::Notify(const MenuWidget* widget, int event)
{
    if (Infos::Notify(widget, event))
        return true;

    MenuManager* manager = MenuManager::getInstance();
    if (widget == manager->getWidget(AboutArrowsWidget)) {
        switch (event) {
        case 1:
        case 2: {
            int first;
            int last;
            if (static_cast<const Widgets::Arrows*>(widget)->GetCurrentPage() == 1) {
                first = 0xb000;
                last = 0xb063;
            } else {
                first = 0;
                last = 0x169;
            }
            static_cast<Widgets::About*>(MenuManager::getInstance()->getWidget(AboutTextWidget))->SetStringIDs(first, last);
            return true;
        }
        }
    }

    if (widget == MenuManager::getInstance()->getWidget(AboutTextWidget)) {
        if (event == 1) {
            Menus::Dialog* confirm = reinterpret_cast<Menus::Dialog*>(manager->getState(confirmMenuName));
            confirm->SetMessage(0x1025 - (StoryManager::getInstance()->mission->getState() != 4));
            manager->push(confirmMenuName, false);
            confirmReturn = true;
            return true;
        }
    }
    return false;
}
