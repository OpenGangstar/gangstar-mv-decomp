// Menus::Map::EnableConfirmation. Miami marks the map confirmation as active,
// sets the Confirm dialog text from the current mission state and pushes it.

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

class MenuState;

class MenuManager {
public:
    static MenuManager* getInstance();
    MenuState* getState(const char* name) const;
    void push(const char* name, bool animate);
};

class MenuState {
public:
    virtual ~MenuState();

protected:
    unsigned char unknown4[108];
};

namespace Menus {

class Dialog : public MenuState {
public:
    void SetMessage(int textId);
};

class InGameMenu : public MenuState {
public:
    virtual ~InGameMenu();
};

class Map : public InGameMenu {
public:
    virtual ~Map();
    void EnableConfirmation();

private:
    bool confirming;  // 112
};

static const char confirmName[] = "Confirm";

void Map::EnableConfirmation()
{
    MenuManager* manager = MenuManager::getInstance();
    confirming = true;
    Dialog* dialog = static_cast<Dialog*>(manager->getState(confirmName));
    dialog->SetMessage(0x1025 - (StoryManager::getInstance()->currentMission->getState() != 4));
    manager->push(confirmName, false);
}

}  // namespace Menus
