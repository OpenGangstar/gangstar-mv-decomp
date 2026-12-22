// Reconstructed from Miami retail assembly.
// Application::InternalInterrupt handles Android-internal interruptions:
// it resumes the low-FPS music or pauses into the in-game menu.

extern "C" void appDebugLog(const char* tag, const char* format, ...);

extern bool gFirstFrame;
extern bool bIsInCutScene;

// Retail keeps this tag in another part of the file's string pool.
static const char logTag[] = "GameLoft";

class SoundManager {
public:
    static SoundManager* getInstance();
    void BlockSounds(bool block);
    void stopAllSounds(int mode);
    void playLowFpsMusic(int sound, bool loop);

    unsigned char unknown000[572];
    bool paused;                            // +572
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

    unsigned char unknown000[233];
    bool unknown0e9;                        // +233
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isSkipButtonVisible() const;
};

class GameState {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void slot03();
    virtual void slot04();
    virtual void slot05();
    virtual void slot06();
    virtual void slot07();
    virtual void slot08();
    virtual void slot09();
    virtual void slot10();
    virtual bool isA(int type);             // +0x2c
};

class GSInGameMenu;

class StateMachine {
public:
    static StateMachine* getInstance();
    template <class T> T* pushState();

    GameState* getCurrentState() const { return stackEnd[-1]; }

private:
    int unknown00[3];
    GameState** stackBegin;                 // +12
    GameState** stackEnd;                   // +16
};

class Application {
public:
    static Application* GetInstance();
    void InternalInterrupt(bool resume);

    unsigned char unknown00000[0x179dc];
    StateMachine* stateMachine;             // +0x179dc
};

void Application::InternalInterrupt(bool resume)
{
    if (gFirstFrame)
        return;

    appDebugLog(logTag, "InternalInterrupt appResume internal true");
    if (resume) {
        if (StateMachine::getInstance()->getCurrentState()->isA(3) || StateMachine::getInstance()->getCurrentState()->isA(2)
            || StateMachine::getInstance()->getCurrentState()->isA(4)) {
            appDebugLog(logTag, "InternalInterrupt appResume internal true 1");
            SoundManager::getInstance()->playLowFpsMusic(13, true);
        }
        return;
    }

    SoundManager::getInstance()->BlockSounds(true);
    SoundManager::getInstance()->stopAllSounds(2);
    SoundManager::getInstance()->paused = true;
    if (!CHudManager::s_hudManager->unknown0e9 && !StateMachine::getInstance()->getCurrentState()->isA(1)
        && !StateMachine::getInstance()->getCurrentState()->isA(2) && !StateMachine::getInstance()->getCurrentState()->isA(3)
        && !StateMachine::getInstance()->getCurrentState()->isA(4) && !StateMachine::getInstance()->getCurrentState()->isA(0)
        && !StateMachine::getInstance()->getCurrentState()->isA(5) && !bIsInCutScene
        && !ScriptManager::getInstance()->isSkipButtonVisible())
        Application::GetInstance()->stateMachine->pushState<GSInGameMenu>();
    SoundManager::getInstance()->BlockSounds(false);
}
