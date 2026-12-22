// Miami ScriptManager::setup reconstruction.
// WCH reference: games/gangstar-wch/src/game/scripting/ScriptManager.cpp.
// MIT reference notice: src/game/world/WCH-LICENSE.txt.

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

inline void* operator new(unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

#define SCRIPT_MANAGER_FILE "..\\..\\..\\project_vs2008/..\\sources\\Game\\Scripts\\ScriptManager.cpp"
static const char scriptManagerFile[] = SCRIPT_MANAGER_FILE;
static const char cinematicsHudFile[] = "./cinematics_hud.bsprite";

// Retail source lines of the original allocations.
#define GAME_NEW(line) new (scriptManagerFile, line, 1)

class IEventReceiver {
public:
    virtual ~IEventReceiver();
};

class EventManager {
public:
    static EventManager* s_eventManager;
    void attach(int event, IEventReceiver* receiver);
};

class ASprite {
public:
    ASprite(const char* filename);
    void MakeImage(int module, unsigned int flags);

    unsigned char unknown00[33];
    bool cached;                            // +33
    unsigned char unknown22[52 - 34];
};

class AnimObject {
public:
    AnimObject();
    void SetPosition(float x, float y, float z);

    unsigned char unknown00[40];
    ASprite* sprite;                        // +40
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

    unsigned char unknown00[36];
    ASprite* sprite;                        // +36
};

namespace EvVButton {
struct ButtonType {
    enum Type {
        Skip = 23,
        T_FORCE_32BIT = 0x7fffffff
    };
};
}

class VirtualButton {
public:
    VirtualButton(ASprite* sprite, int frame, EvVButton::ButtonType::Type type, bool toggle);
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void hide();                    // +12

    unsigned char unknown04[92 - 4];
};

class ScriptManager : public IEventReceiver {
public:
    void setup();

private:
    unsigned char unknown004[28 - 4];
    ASprite* cinematicsHudSprite;           // +28
    void* introSprite;                      // +32
    AnimObject* cinematicBars;              // +36
    AnimObject* introAnimation;             // +40
    VirtualButton* skipButton;              // +44
};

void ScriptManager::setup()
{
    introAnimation = GAME_NEW(353) AnimObject();
    introAnimation->sprite = CHudManager::s_hudManager->sprite;
    introAnimation->SetPosition(0, 0, 0);

    cinematicsHudSprite = GAME_NEW(357) ASprite(cinematicsHudFile);
    cinematicsHudSprite->MakeImage(0, 0);
    cinematicsHudSprite->cached = false;

    cinematicBars = GAME_NEW(361) AnimObject();
    cinematicBars->sprite = cinematicsHudSprite;
    cinematicBars->SetPosition(0, 0, 0);

    skipButton = GAME_NEW(378) VirtualButton(cinematicsHudSprite, 1, EvVButton::ButtonType::Skip, false);
    skipButton->hide();
    EventManager::s_eventManager->attach(13, this);
}
