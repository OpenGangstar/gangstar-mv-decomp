// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/scripting/ScriptManager.cpp:114. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Field offsets and virtual slots are observed in the
// Miami bodies. Miami's resumeBlockingCommands reaches the mission through StoryManager.
class HudElement {
public:
    virtual ~HudElement();
    virtual void unknown8();
    virtual void hide();            // +12
    virtual void show();            // +16
    virtual bool isVisible() const; // +20
};

class MenuWidget {
public:
    virtual ~MenuWidget();
    virtual void Hide(bool hidden); // +8
};

class MenuManager {
public:
    enum eText { SkipButtonText = 3 };

    static MenuManager* getInstance();
    void setText(eText slot, int textId, int* arguments);

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

private:
    unsigned char unobservedPrefix[488];
    MenuWidget** widgets; // +488
    int widgetCount;      // +492
};

class Mission {
public:
    void update(int elapsed);
};

class StoryManager {
public:
    static StoryManager* getInstance();

    unsigned char unknown0[4];
    Mission* mission; // +4
};

class ScriptManager {
public:
    bool isInCinematic() const;
    bool isSkipButtonVisible() const;
    void pause();
    void hideSkipButton();
    void showSkipButton();
    void resumeBlockingCommands();

private:
    unsigned char unknown0[12];
    int cinematicState;          // +12
    int commandCursor;           // +16
    unsigned char unknown20[24];
    HudElement* skipButton;      // +44
    bool paused;                 // +48
    unsigned char unknown49[19];
    int carNameVisible;          // +68
};

bool ScriptManager::isInCinematic() const
{
    return cinematicState == 1 || cinematicState == 3 || cinematicState == 2 ||
           cinematicState == 4 || cinematicState == 6 || cinematicState == 5;
}

bool ScriptManager::isSkipButtonVisible() const
{
    return skipButton && skipButton->isVisible();
}

void ScriptManager::pause()
{
    paused = true;
    if (carNameVisible) {
        carNameVisible = 0;
        MenuManager::getInstance()->getWidgetByIndex(10)->Hide(true);
    }
}

void ScriptManager::hideSkipButton()
{
    if (skipButton) {
        skipButton->hide();
        MenuManager::getInstance()->setText(MenuManager::SkipButtonText, -1, 0);
    }
}

void ScriptManager::showSkipButton()
{
    if (skipButton) {
        skipButton->show();
        MenuManager::getInstance()->setText(MenuManager::SkipButtonText, 4141, 0);
    }
}

void ScriptManager::resumeBlockingCommands()
{
    if (commandCursor > 0) {
        if (commandCursor == 1)
            StoryManager::getInstance()->mission->update(0);
        --commandCursor;
    }
}
