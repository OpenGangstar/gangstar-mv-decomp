// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp (Menus::ServiceMissions::GotFocus and
// Menus::ServiceMissions::Notify). See src/game/rendering/WCH-LICENSE.txt.
//
// Miami reads the mission table from StoryManager, asks ScriptManager for
// the current mission too when no other mission is available, and keeps the
// last shown script in the mission widget.

void CustomFree(void* pointer, int hint);

template <class T>
class GameAllocator {};

namespace std {

// STLport vector storage: start, finish and end of storage.
template <class T, class Allocator>
class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }

    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }

private:
    T* start;
    T* finish;
    T* endOfStorage;
};

}  // namespace std

class Script {
public:
    int getMissionID() const;
};

typedef std::vector<Script*, GameAllocator<Script*> > ScriptList;

class ScriptManager {
public:
    static ScriptManager* getInstance();
    int getAvailableMissionScripts(ScriptList& scripts, bool includeCurrent) const;

    unsigned char unknown0[20];
    Script* currentScript;  // 20
};

namespace Structs {
struct Mission {
    unsigned char unknown0[16];
    int titleTextId;  // 16
};
}  // namespace Structs

class Mission {
public:
    const Structs::Mission* mission(int id) const;
};

class StoryManager {
public:
    static StoryManager* getInstance();

    int unknown0;
    Mission* mission;  // 4
};

class Application {
public:
    static Application* GetInstance();
};

class MenuState;

class MenuWidget {
public:
    virtual bool AutoHide() const;
    virtual void Show();
    virtual void Hide(bool animate);
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent();
    virtual void UpdateLocalization();  // 24

    void SetListener(MenuState* listener);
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
    int GetCurrentPage() const;
};

class Title : public MenuWidget {
public:
    void SetTextId(int textId);
};

class Mission : public MenuWidget {
public:
    bool Available() const;

    Script* GetScript() const { return script; }
    void SetScript(Script* value)
    {
        if (value)
            script = value;
    }

    unsigned char unknown4[16];
    Script* script;          // 20
    Script* previousScript;  // 24
};

}  // namespace Widgets

// Partial storage view confirmed by MenuManager::setup and the focus routines.
class MenuManager {
public:
    static MenuManager* getInstance();

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

private:
    unsigned char unobservedPrefix[488];
    MenuWidget** widgets;  // 488
    int widgetCount;       // 492
};

class MenuState {};

namespace Menus {

// The primary vtables establish these virtual methods. This study declares
// their direct-call ABI only.
class Services : public MenuState {
public:
    void GotFocus();
    bool Notify(const MenuWidget* widget, int event);
};

class ServiceMissions : public Services {
public:
    void GotFocus();
    bool Notify(const MenuWidget* widget, int event);
};

}  // namespace Menus

bool Menus::ServiceMissions::Notify(const MenuWidget* widget, int event)
{
    if (Services::Notify(widget, event))
        return true;
    MenuManager* manager = MenuManager::getInstance();
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    if (widget != arrows)
        return false;
    switch (event) {
    case 1:
    case 2:
        break;
    default:
        return false;
    }

    ScriptManager* scriptManager = ScriptManager::getInstance();
    ScriptList scripts;
    scriptManager->getAvailableMissionScripts(scripts, false);
    const Mission* mission = StoryManager::getInstance()->mission;
    Application::GetInstance();
    arrows->GetCurrentPage();

    Script* chosen = 0;
    const Structs::Mission* record = 0;
    int valid = 0;
    for (int index = 0; index < scripts.size() && arrows->GetCurrentPage() >= valid; ++index) {
        record = mission->mission(scripts[index]->getMissionID());
        if (record) {
            chosen = scripts[index];
            ++valid;
        }
    }

    Widgets::Mission* missionWidget = static_cast<Widgets::Mission*>(manager->getWidgetByIndex(6));
    if (!record && missionWidget->GetScript())
        record = mission->mission(missionWidget->GetScript()->getMissionID());
    missionWidget->SetScript(chosen);
    missionWidget->UpdateLocalization();

    Widgets::Title* title = static_cast<Widgets::Title*>(manager->getWidgetByIndex(15));
    if (record && missionWidget->Available())
        title->SetTextId(record->titleTextId);
    else
        title->SetTextId(0x1054);
    title->UpdateLocalization();
    return true;
}

void Menus::ServiceMissions::GotFocus()
{
    Services::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button0, true);
    ScriptManager* scriptManager = ScriptManager::getInstance();
    ScriptList scripts;
    scriptManager->getAvailableMissionScripts(scripts, false);
    const Mission* mission = StoryManager::getInstance()->mission;
    int index;
    int count;
    if (scripts.size() == 0) {
        scriptManager->getAvailableMissionScripts(scripts, true);
        Widgets::Mission* missionWidget =
            static_cast<Widgets::Mission*>(manager->getWidgetByIndex(6));
        if (scripts.size() != 0) {
            missionWidget->script = scripts[0];
            count = 0;
            missionWidget->previousScript = scripts[0];
        } else {
            missionWidget->script = ScriptManager::getInstance()->currentScript;
            count = 0;
            missionWidget->previousScript = ScriptManager::getInstance()->currentScript;
        }
    } else {
        index = 0;
        count = 0;
        for (; index < scripts.size(); ++index) {
            if (mission->mission(scripts[index]->getMissionID()))
                ++count;
        }
    }
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    arrows->SetListener(this);
    arrows->SetPageCount(count, 0, true);
}
