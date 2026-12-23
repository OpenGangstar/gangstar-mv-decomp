// GSFailure.cpp: one source for the retail translation unit GSFailure.cpp
// (STT_FILE #1659, Game/States), verified in per-TU mode (miami_tu_v1). It merges the
// GSFailure bodies of the former units GameStateStructors.cpp and GSFailureDraw2d.cpp, and
// the unintegrated legacy-b units GSFailureCtor.cpp and GSFailureDtor.cpp, on one class
// view. Functions appear in retail address order.
// Not reconstructed here yet: update.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/core/StateBase.h and src/game/app/GSFailure.cpp. WCH MIT notice retained in
// src/game/world/WCH-LICENSE.txt. Miami draws no fade rectangle (of the overlay colour
// only the failure-cause query survives); its ctor clears the HUD message, deactivates the
// HUD screen, fails the mission through StoryManager and notifies the player's vehicle; its
// dtor stops sounds 16 and 14 first, then, when a minisave exists outside a chapter start,
// shows the minisave HUD item and, once, its tutorial (texts 12453/12454), restarts
// streaming and clears the vehicle. Unnamed vtable slots are placeholders.
//
// update, not defined in this unit, is declared first so that it is GSFailure's key
// function: this file emits no vtable, and the constructors and destructors reach
// _ZTV9GSFailure through the GOT.
// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// Shared header statics of gameloft::ai: the vehicle state transition tables.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}

#define VSLOT(n) virtual void slot##n();
#define VSLOT10(n) VSLOT(n##0) VSLOT(n##1) VSLOT(n##2) VSLOT(n##3) VSLOT(n##4) \
    VSLOT(n##5) VSLOT(n##6) VSLOT(n##7) VSLOT(n##8) VSLOT(n##9)

void* CustomAlloc(unsigned int size, const char* source, int line, int category);

inline void* operator new(unsigned int size, const char* source, int line, int category)
{
    return CustomAlloc(size, source, line, category);
}

class ASprite;
class Script;

class StateMachine {
public:
    double getTimeStamp() const;
};

class StateBase {
public:
    virtual ~StateBase() {}
    virtual void ctor(const StateMachine*);
    virtual void dtor(const StateMachine*);
    virtual void pause(const StateMachine*);
    virtual void resume(const StateMachine*);
    virtual void update(StateMachine*);
    virtual void draw(const StateMachine*);
    virtual void draw2d(const StateMachine*);
    virtual void sleep(const StateMachine*);
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    void clear();
};

class Message {
public:
    void clearMessage(bool immediate);
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void hide();
    void show();
    void deactivateScreen();
    void showMinisave();
    void blink(int item);

    unsigned char unknown0[204];
    Message* message; // +0xcc
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    static int getFailureCause();
    void pause();
    void resume();
    ASprite* getCinematicsHudSprite() const;
    bool isChapterStartup(const Script* script) const;

private:
    unsigned char before20[20];

public:
    Script* currentScript;       // +20
};

class AnimObject {
public:
    AnimObject();
    ~AnimObject();
    void SetPosition(float x, float y, float z);
    void SetAnim(int animation, int frame);
    void Draw();
    bool IsAnimOver(float time);

    unsigned char unknown0[40];
    ASprite* sprite; // +0x28
};

class Mission {
public:
    int getState() const;
    void idle();
    void fail();
    int failureCause() const;
};

class StoryManager {
public:
    static StoryManager* getInstance();
    int getFailureStringID() const;

    int unknown0;
    Mission* mission; // +0x4
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void beginCutscene();
    void stop(int id, int channel, float fade);
    void playPriorityAudio(int id, bool loop);
};

class MenuManager {
public:
    enum eText {
        TEXT_FAILURE_TITLE = 4,
        TEXT_FAILURE_REASON = 5,
        TEXT_FAILURE_PROMPT = 6
    };

    static MenuManager* getInstance();
    bool setText(eText slot, int textId, int* arguments);
    void setTutorialIds(int title, int text);
    void showTutorial();
};

class Vehicle {
public:
    VSLOT10(0) VSLOT10(1) VSLOT10(2) VSLOT10(3) VSLOT(40)
    virtual void onMissionFailed(); // +0xa4
};

class PlayerBase {
public:
    VSLOT(0) VSLOT(1) VSLOT(2) VSLOT(3) VSLOT(4) VSLOT(5) VSLOT(6) VSLOT(7)
    virtual void Stop(); // +0x20
    VSLOT(9) VSLOT(10) VSLOT(11) VSLOT(12) VSLOT(13) VSLOT(14) VSLOT(15) VSLOT(16)
    virtual Vehicle* getVehicle(); // +0x44
};

class Character {
public:
    VSLOT10(0) VSLOT10(1) VSLOT10(2) VSLOT(30) VSLOT(31) VSLOT(32) VSLOT(33)
    virtual bool isDead() const; // +0x88
};

class Player : public PlayerBase, public Character {
public:
    static Player* s_player;
    static bool s_minisaveTutoPopped;

    unsigned char unknown8[1872 - 8];
    bool busted; // +0x750
};

class CControlManager {
public:
    void unlock();
};

class Application {
public:
    static Application* GetInstance();
    void GetScreenDimensions(int& width, int& height) const;

private:
    unsigned char beforeControlManager[0x179e4];

public:
    CControlManager* controlManager; // +0x179e4
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    bool MiniSaveExists() const;

private:
    unsigned int storage[2];
};

class GS3DStuff {
public:
    static void streamingInit();
};

class GSFailure : public StateBase {
public:
    virtual void update(StateMachine* machine);
    GSFailure();
    virtual ~GSFailure();
    virtual void ctor(const StateMachine* machine);
    virtual void dtor(const StateMachine* machine);
    virtual void draw2d(const StateMachine* machine);

private:
    AnimObject* animation;  // +4
    int timer;              // +8
    Vehicle* vehicle;       // +12
};

// ---------------------------------------------------------------------------
// Bodies, retail address order.

GSFailure::GSFailure() : animation(0), timer(0), vehicle(0) {}

GSFailure::~GSFailure() {}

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

void GSFailure::dtor(const StateMachine*)
{
    SoundManager::getInstance()->stop(16, -1, 500.0f);
    SoundManager::getInstance()->stop(14, -1, 500.0f);
    MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(4), -1, 0);
    MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(5), -1, 0);
    MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(6), -1, 0);
    delete animation;
    CHudManager* hud = CHudManager::s_hudManager;
    hud->show();
    ScriptManager::getInstance()->resume();
    Application::GetInstance()->controlManager->unlock();
    Player::s_player->Stop();

    SaveGame save;
    if (save.MiniSaveExists()) {
        ScriptManager* scripts = ScriptManager::getInstance();
        if (!scripts->isChapterStartup(ScriptManager::getInstance()->currentScript)) {
            hud->showMinisave();
            if (!Player::s_minisaveTutoPopped) {
                MenuManager::getInstance()->setTutorialIds(12453, 12454);
                MenuManager::getInstance()->showTutorial();
                hud->blink(9);
                Player::s_minisaveTutoPopped = true;
            }
        }
    }
    GS3DStuff::streamingInit();
    vehicle = 0;
}

void GSFailure::ctor(const StateMachine*)
{
    TouchScreenBase::s_touchScreenBase->clear();
    CHudManager* hud = CHudManager::s_hudManager;
    hud->hide();
    hud->message->clearMessage(false);
    ScriptManager::getInstance()->pause();
    AnimObject* object =
        new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\States\\GSFailure.cpp", 57, 1) AnimObject;
    animation = object;
    object->sprite = ScriptManager::getInstance()->getCinematicsHudSprite();
    animation->SetPosition(0, 0, 0);
    animation->SetAnim(3, 0);
    hud->deactivateScreen();
    timer = 1000;
    Mission* mission = StoryManager::getInstance()->mission;
    if (mission->getState() == 5)
        mission->idle();
    else
        mission->fail();
    vehicle = Player::s_player->getVehicle();
    if (vehicle)
        vehicle->onMissionFailed();
    SoundManager::getInstance()->beginCutscene();
    if (Player::s_player->isDead()) {
        SoundManager::getInstance()->stop(288, -1, 0);
        animation->SetAnim(3, 0);
        SoundManager::getInstance()->playPriorityAudio(14, false);
    } else if (Player::s_player->busted) {
        SoundManager::getInstance()->stop(288, -1, 0);
        animation->SetAnim(5, 0);
        SoundManager::getInstance()->playPriorityAudio(14, false);
    } else {
        animation->SetAnim(4, 0);
        SoundManager::getInstance()->playPriorityAudio(16, false);
    }
}
