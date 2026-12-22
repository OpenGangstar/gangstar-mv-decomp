// Menus::Achievement::Update. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuState.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami reads the current mission from StoryManager and the message state
// from CHudManager::s_hudManager.

class StateMachine {
public:
    static StateMachine* getInstance();
    double getTimeStamp() const;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class Mission {
public:
    int getState() const;
};

class StoryManager {
public:
    static StoryManager* getInstance();

    void* unknown0;
    Mission* currentMission;  // 4
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

    bool isAnyMessageDisplayed();
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void pop(bool animate);
};

class MenuState {
public:
    virtual ~MenuState();

protected:
    unsigned char unknown4[108];
};

namespace Menus {

class Achievement : public MenuState {
public:
    virtual ~Achievement();
    void Update();

private:
    int displayTime;  // 112
};

void Achievement::Update()
{
    displayTime = static_cast<int>(displayTime - StateMachine::getInstance()->getTimeStamp());
    ScriptManager* scripts = ScriptManager::getInstance();
    StoryManager* story = StoryManager::getInstance();
    if (displayTime < 0 || scripts->isInCinematic() ||
        (story->currentMission->getState() != 0 && story->currentMission->getState() != 4) ||
        CHudManager::s_hudManager->isAnyMessageDisplayed()) {
        MenuManager::getInstance()->pop(true);
    }
}

}  // namespace Menus
