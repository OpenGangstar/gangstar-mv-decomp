// Reconstructed from Miami retail assembly.
// Mission::update: mission intro/run/outro state machine. Partial Miami ABI
// view; field names are provisional.

class Script;

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool areBlockingCommandsSkipped() const;
    bool isInCinematic() const;
    bool isChapterStartup(const Script* script) const;
    bool checkScreenPress();

    unsigned char unknown0[0x14];
    Script* currentScript; // +20
};

class MenuManager {
public:
    enum eText { eTextForceInt = 0x7fffffff };

    static MenuManager* getInstance();
    void setText(eText text, int value, int* extra);
    void hideChapterIntro();

    unsigned char unknown0[0x1f8];
    bool redrawAll;          // +504
    unsigned char unknown505[0x204 - 0x1f9];
    int chapterIntroState;   // +516
};

class Message {
public:
    void setMessage(int text, int value, MenuManager::eText kind);
    void clearMessage(bool immediate);
};

class CHudManager {
public:
    static CHudManager* const s_hudManager;

    void activateScreen();
    void show();
    void unlock();

    unsigned char unknown0[0xc4];
    Message* message; // +196
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void setJustSfxVolume(float volume);
};

class Application {
public:
    static Application* GetInstance();
    void SetDrawAll(bool drawAll);
};

class IMissionCondition {
public:
    virtual void conditionSlot0();
    virtual void conditionSlot1();
    virtual bool evaluate(int dt);    // +8
    virtual void conditionSlot3();
    virtual int failureCause();       // +16
};

#define BLOCKING_SKIPPED() (ScriptManager::getInstance()->areBlockingCommandsSkipped())

class Mission {
public:
    void update(int dt);
    int setTextToPrint(int text);
    void fail();
    // Inferred helper: three separate returns give retail's order at the end of update().
    bool isTextOver() const
    {
        if (currentMessage < 0)
            return false;
        if (duration <= 0)
            return true;
        return timer <= 0;
    }

private:
    const void* vtable;
    int currentMissionId;                // +4
    int timer;                           // +8
    int duration;                        // +12
    int fadeDirection;                   // +16
    int currentMessage;                  // +20
    int lastObjectiveText;               // +24
    int state;                           // +28
    bool chapterStartup;                 // +32
    unsigned char unknown33[0x58 - 0x21];
    IMissionCondition* conditions[8];    // +88
    int conditionCount;                  // +120
    int failCause;                       // +124
    unsigned char unknown128[4];
    bool showHud;                        // +132
    float sfxVolume;                     // +136
};

// Inferred. The flag is never written, so GCC removes the test after the branches were estimated and
// retail cannot show it. Its only effect is that the switch counts as colder than the function entry.
static bool s_updatePaused = false;

void Mission::update(int dt)
{
    if (timer > 0)
        timer -= dt;
    if (s_updatePaused)
        return;

    switch (state) {
    default:
        break;
    case 5:
        if (duration <= 0 || timer <= 0 || BLOCKING_SKIPPED()) {
            state = 0;
            SoundManager::getInstance()->setJustSfxVolume(sfxVolume);
            currentMissionId = -1;
            setTextToPrint(-1);
            MenuManager::getInstance()->setText((MenuManager::eText)11, -1, 0);
        }
        break;
    case 1:
        if (timer <= 0 || BLOCKING_SKIPPED()) {
            timer = 3000;
            duration = 3000;
            CHudManager::s_hudManager->message->setMessage(currentMessage, -1,
                (MenuManager::eText)12);
            state = 2;
        }
        break;
    case 3:
        if (timer <= 0 || BLOCKING_SKIPPED()) {
            timer = 0;
            duration = 0;
            if (MenuManager::getInstance()->chapterIntroState == 3 || BLOCKING_SKIPPED()) {
                state = 4;
                chapterStartup = ScriptManager::getInstance()->isChapterStartup(
                    ScriptManager::getInstance()->currentScript);
                CHudManager* hud = CHudManager::s_hudManager;
                hud->activateScreen();
                if (showHud && !ScriptManager::getInstance()->isInCinematic())
                    hud->show();
                hud->unlock();
                hud->message->clearMessage(true);
                SoundManager::getInstance()->setJustSfxVolume(sfxVolume);
            } else if (MenuManager::getInstance()->chapterIntroState == 1) {
                MenuManager::getInstance()->hideChapterIntro();
                timer = 500;
                duration = 500;
            }
        }
        break;
    case 2:
        if (ScriptManager::getInstance()->checkScreenPress() || BLOCKING_SKIPPED()
            || duration <= 0 || timer <= 0) {
            timer = 1000;
            duration = 1000;
            state = 3;
            fadeDirection = 0;
            // Inferred: the comparison with zero raises the estimate of this branch, the code stays the same.
            const int skipped = BLOCKING_SKIPPED();
            if (skipped > 0) {
                state = 4;
                timer = 0;
                duration = 0;
                chapterStartup = ScriptManager::getInstance()->isChapterStartup(
                    ScriptManager::getInstance()->currentScript);
                CHudManager* hud = CHudManager::s_hudManager;
                hud->activateScreen();
                if (showHud && !ScriptManager::getInstance()->isInCinematic())
                    hud->show();
            }
            CHudManager::s_hudManager->message->clearMessage(false);
        }
        break;
    case 4:
        if (MenuManager::getInstance()->redrawAll) {
            Application::GetInstance()->SetDrawAll(true);
            MenuManager::getInstance()->redrawAll = false;
        }
        for (int i = 0; i < conditionCount; i++) {
            if (!conditions[i]->evaluate(dt)) {
                failCause = conditions[i]->failureCause();
                fail();
                goto clearText;
            }
        }
        break;
    }

    if (isTextOver()) {
clearText:
        setTextToPrint(-1);
    }
}
