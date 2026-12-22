// Reconstructed from Miami retail assembly.
// ResumeStateFromInterrupt restores sounds and the in-game menu after an OS
// interruption.

extern bool gFirstFrame;
extern bool InGameMenuA;
extern bool gSkipSplash;
extern bool isInIgp;

void IGP_Start();

class SoundManager {
public:
    static SoundManager* getInstance();
    void resumeAllSounds();
    void BlockSounds(bool block);
    void stopAllSounds(int mode);
    void playLowFpsMusic(int sound, bool loop);
};

class MenuManager {
public:
    static MenuManager* getInstance();
    int getDepth() const;
    void pop(bool animate);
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
    virtual bool slot11(int value);         // +0x2c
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

    unsigned char unknown00000[0x179dc];
    StateMachine* stateMachine;             // +0x179dc
};

void ResumeStateFromInterrupt()
{
    if (gFirstFrame)
        return;

    SoundManager::getInstance()->resumeAllSounds();
    SoundManager::getInstance()->BlockSounds(false);

    if (InGameMenuA) {
        Application::GetInstance()->stateMachine->pushState<GSInGameMenu>();
        InGameMenuA = false;
        SoundManager::getInstance()->stopAllSounds(0);
        SoundManager::getInstance()->playLowFpsMusic(13, true);
    } else if (StateMachine::getInstance()->getCurrentState()->slot11(3)) {
        if (MenuManager::getInstance()->getDepth() > 1)
            MenuManager::getInstance()->pop(false);
        SoundManager::getInstance()->playLowFpsMusic(13, true);
    }

    gSkipSplash = true;
    if (isInIgp)
        IGP_Start();
}
