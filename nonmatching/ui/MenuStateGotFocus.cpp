// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp:1070. See src/game/rendering/WCH-LICENSE.txt.
//
// Nonmatching research source; see the .md beside it.
// Miami's manager owns 35 widgets (West Coast Hustle: 32).

class MenuWidget {
public:
    virtual bool AutoHide() const;  // 0
    virtual void Show();            // 4
    virtual void Hide(bool animate);  // 8
    virtual void Enable();          // 12
    virtual void Disable();         // 16

    bool IsVisible() const;
};

// Partial storage view confirmed by MenuManager::setup and the focus routines.
class MenuManager {
public:
    static MenuManager* getInstance();
    bool areAnimsEnabled() const;

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

    MenuWidget** widgetTable() const { return widgets; }
    int widgetTableCount() const { return widgetCount; }

private:
    unsigned char unobservedPrefix[488];
    MenuWidget** widgets;  // 488
    int widgetCount;       // 492
};

class MenuState {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void unknownSlot15();
    virtual bool IsModal();  // 64

    void GotFocus();

private:
    unsigned char unknown4[88];
    struct IdArray {
        int* elements;
        int size;
    };

    IdArray widgetIds;   // 92
};

void MenuState::GotFocus()
{
    const int count = widgetIds.size;
    MenuManager* manager = MenuManager::getInstance();
    const bool animate = manager->areAnimsEnabled();
    for (int index = 0; index < 35; ++index) {
        MenuWidget* widget = manager->getWidgetByIndex(index);
        if (widget->IsVisible()) {
            int entry;
            for (entry = 0; entry < count; ++entry) {
                if (index == widgetIds.elements[entry])
                    break;
            }
            if (entry < count)
                widget->Enable();
            else if (IsModal())
                widget->Disable();
            else if (widget->AutoHide())
                widget->Hide(animate);
        }
    }
    for (int entry = 0; entry < count; ++entry) {
        const int index = widgetIds.elements[entry];
        MenuWidget* widget = index >= 0 && index < manager->widgetTableCount()
            ? manager->widgetTable()[index] : 0;
        if (!widget->IsVisible())
            widget->Show();
    }
}
