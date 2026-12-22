// Adapted from gangstar-wch-decomp 69988911, src/game/app/GSFailure.cpp:50. See src/game/world/WCH-LICENSE.txt.
// Miami draws no fade rectangle: of the overlay colour only the failure-cause
// query survives. The failure texts come from the story manager.

class AnimObject {
public:
    void Draw();
    bool IsAnimOver(float time);
};

class Application {
public:
    static Application* GetInstance();
    void GetScreenDimensions(int& width, int& height) const;
};

class StateMachine {
public:
    double getTimeStamp() const;
};

class ScriptManager {
public:
    static int getFailureCause();
};

class Mission {
public:
    int failureCause() const;
};

class StoryManager {
public:
    static StoryManager* getInstance();
    int getFailureStringID() const;

    void* vtable;
    Mission* mission;  // +4
};

class MenuManager {
public:
    enum eText {
        TEXT_FAILURE_TITLE = 4,
        TEXT_FAILURE_REASON = 5,
        TEXT_FAILURE_PROMPT = 6
    };

    static MenuManager* getInstance();
    void setText(eText text, int stringId, int* arguments);
};

class GSFailure {
public:
    void draw2d(const StateMachine* machine);

private:
    void* vtable;
    AnimObject* animation;  // +4
    int timer;              // +8
};

void GSFailure::draw2d(const StateMachine* machine)
{
    Application* app = Application::GetInstance();
    int width, height;
    app->GetScreenDimensions(width, height);
    if (ScriptManager::getFailureCause() & 6) {
        int alpha = timer > 0 ? 128 - timer * 128 / 1000 : 128;
        if (alpha > 0) {
            unsigned int color = alpha << 24;
            if (ScriptManager::getFailureCause() & 2)
                color |= 0xff0000;
            else
                color |= 0xff;
        }
    }
    animation->Draw();
    if (animation->IsAnimOver(machine->getTimeStamp())) {
        int text, value;
        if (ScriptManager::getFailureCause() & 4) {
            text = 0x306b;
            value = -1;
        } else if (ScriptManager::getFailureCause() & 2) {
            text = 0x306e;
            value = -1;
        } else if (ScriptManager::getFailureCause() & 16) {
            text = 0x305e;
            value = -1;
        } else if (ScriptManager::getFailureCause() & 8) {
            value = StoryManager::getInstance()->getFailureStringID();
            text = 0x3057;
        } else {
            value = StoryManager::getInstance()->mission->failureCause();
            text = 0x3057;
        }
        MenuManager::getInstance()->setText(MenuManager::TEXT_FAILURE_TITLE, text, 0);
        MenuManager::getInstance()->setText(MenuManager::TEXT_FAILURE_REASON, value, 0);
        if (timer < 0 && (timer & 0x200))
            MenuManager::getInstance()->setText(MenuManager::TEXT_FAILURE_PROMPT, 0x6001, 0);
        else
            MenuManager::getInstance()->setText(MenuManager::TEXT_FAILURE_PROMPT, -1, 0);
    }
}
