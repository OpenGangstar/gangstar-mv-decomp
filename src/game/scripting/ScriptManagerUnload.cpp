// Miami ScriptManager::unload / tearDown reconstruction.
// WCH reference: games/gangstar-wch/src/game/scripting/ScriptManager.cpp.
// Miami keeps two script arrays (normal and chapter startup) with their
// capacities and counts, and detaches from event 13 on tear-down.
// MIT reference notice: src/game/world/WCH-LICENSE.txt.

class IEventReceiver {
public:
    virtual ~IEventReceiver();
};

class EventManager {
public:
    static EventManager* s_eventManager;
    void detach(int event, IEventReceiver* receiver);
};

class AnimObject {
public:
    ~AnimObject();
    void SetAnim(int animation);
};

class Sprite {
public:
    virtual ~Sprite();
};

class Script {
public:
    ~Script();
};

template<class T> static inline void SafeDelete(T*& pointer)
{
    if (pointer)
        delete pointer;
    pointer = 0;
}

class ScriptManager : public IEventReceiver {
public:
    static void* s_me;
    static int s_fadeIntensity;
    static int s_fadeTime;
    static int s_failure;
    static int s_failureTime;

    void unload();
    void tearDown();
    void clearProps();

private:
    unsigned char unknown004[28 - 4];
    Sprite* cinematicsHudSprite;            // +28
    Sprite* introSprite;                    // +32
    AnimObject* cinematicBars;              // +36
    AnimObject* introAnimation;             // +40
    Sprite* skipButton;                     // +44
    unsigned char unknown030[0x2e8 - 0x30];
    Script** scripts[2];                    // +0x2e8
    int scriptCapacity[2];                  // +0x2f0
    int scriptCount[2];                     // +0x2f8
    unsigned char unknown300[0x3b4 - 0x300];
    int* scriptIDs;                         // +0x3b4
};

void ScriptManager::unload()
{
    clearProps();
    introAnimation->SetAnim(-1);
    cinematicBars->SetAnim(-1);
    for (int type = 0; type < 2; ++type) {
        if (scripts[type]) {
            for (int i = 0; i < scriptCount[type]; ++i)
                SafeDelete(scripts[type][i]);
            if (scripts[type])
                delete[] scripts[type];
            scripts[type] = 0;
        }
        scriptCapacity[type] = 0;
        scriptCount[type] = 0;
    }
    if (scriptIDs)
        delete[] scriptIDs;
    scriptIDs = 0;
    s_me = 0;
    s_fadeIntensity = -999;
    s_fadeTime = -999;
    s_failure = 0;
    s_failureTime = 0;
}

void ScriptManager::tearDown()
{
    unload();
    delete skipButton;
    skipButton = 0;
    SafeDelete(introAnimation);
    SafeDelete(cinematicBars);
    delete cinematicsHudSprite;
    cinematicsHudSprite = 0;
    delete introSprite;
    introSprite = 0;
    for (int type = 0; type < 2; ++type) {
        if (scripts[type]) {
            for (int i = 0; i < scriptCount[type]; ++i)
                SafeDelete(scripts[type][i]);
            if (scripts[type])
                delete[] scripts[type];
            scripts[type] = 0;
        }
    }
    EventManager::s_eventManager->detach(13, this);
}
