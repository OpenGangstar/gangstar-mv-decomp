// Reconstructed from Miami retail assembly.
// Application::Quit saves when needed and tears the game down.

extern "C" void appDebugLog(const char* tag, const char* format, ...);

extern bool gFirstFrame;
extern bool HandlingInterrupt;

class SoundManager {
public:
    static SoundManager* getInstance();
    void unInit();
};

class AchievementManager {
public:
    void clear();

    static AchievementManager* s_achievementManager;
};

class WeaponManager {
public:
    void clean();

    static WeaponManager* s_weaponManager;
};

class Mission {
public:
    int getState() const;
};

class StoryManager {
public:
    static StoryManager* getInstance();
    static void tearDown();

    int unknown00;
    Mission* mission;                       // +4
};

class GS3DStuff {
public:
    static void tearDown();
};

class GSLoading {
public:
    static bool isGameLoaded();
};

class GSInterruptLoading;

class SaveGame {
public:
    SaveGame();
    ~SaveGame();

    static const char* GetDefaultFilename();
    void SampleAndSave(const char* filename);

private:
    int unknown00[2];
};

class Vehicle {
public:
    static void UnRegisterCarSoundsCallbacks();
};

class SceneAnimationSet {
public:
    static void destroyColladaDatabase();
};

class CControlManager {
public:
    ~CControlManager();
};

class Deletable {
public:
    virtual ~Deletable();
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

class GSInterruptLoadingView : public GameState {
public:
    int unknown04;
    int videoDriver;                        // +8
    int unknown0c;
    int resumeData;                         // +16
    bool wasInMainMenu;                     // +20
};

class StateMachine {
public:
    static StateMachine* getInstance();
    template <class T> T* pushState();
    void popState();

    int getStackSize() const { return stackEnd - stackBegin; }
    GameState* getCurrentState() const { return stackEnd[-1]; }

    static bool s_isInMainMenu;

private:
    int unknown00[3];
    GameState** stackBegin;                 // +12
    GameState** stackEnd;                   // +16
};

class Device {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void slot03();                  // +0x0c

    int unknown04[3];
    int videoDriver;                        // +16
};

class Application {
public:
    void Quit();
    void ResumeFromInterrupt();
    void stopSoundThread();
    void resumeGame();

private:
    unsigned char unknown00000[0x179bc];
    Device* device;                         // +0x179bc
    unsigned char unknown179c0[0x179cc - 0x179c0];
    Deletable* object179cc;                 // +0x179cc
    Deletable* object179d0;                 // +0x179d0
    Deletable* object179d4;                 // +0x179d4
    int* buffer179d8;                       // +0x179d8
    StateMachine* stateMachine;             // +0x179dc
    Deletable* object179e0;                 // +0x179e0
    CControlManager* controlManager;        // +0x179e4
    unsigned char unknown179e8[0x17a0c - 0x179e8];
    int resumeData;                         // +0x17a0c
};

void Application::Quit()
{
    if (GSLoading::isGameLoaded() && StoryManager::getInstance()->mission->getState() != 4) {
        SaveGame save;
        save.SampleAndSave(SaveGame::GetDefaultFilename());
    }

    stopSoundThread();
    SoundManager::getInstance()->unInit();
    AchievementManager::s_achievementManager->clear();

    if (stateMachine) {
        while (stateMachine->getStackSize() > 0)
            stateMachine->popState();
    }

    WeaponManager::s_weaponManager->clean();
    StoryManager::tearDown();
    GS3DStuff::tearDown();

    if (buffer179d8)
        delete buffer179d8;
    buffer179d8 = 0;
    delete object179d4;
    object179d4 = 0;
    delete object179d0;
    object179d0 = 0;
    delete object179cc;
    object179cc = 0;
    delete controlManager;
    controlManager = 0;
    delete object179e0;
    object179e0 = 0;

    Vehicle::UnRegisterCarSoundsCallbacks();
    SceneAnimationSet::destroyColladaDatabase();
}
