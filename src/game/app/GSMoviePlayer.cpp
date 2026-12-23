// GSMoviePlayer.cpp: one source for the retail translation unit GSMoviePlayer.cpp
// (STT_FILE #1897), verified in miami_tu_v1. It merges the bodies of the former
// per-function units (GSMoviePlayerDtor.cpp, and the GSMoviePlayer parts of
// GameStateIsKindOf.cpp and GameStateStructors.cpp) and pool work (setMovie, from
// ApplicationLifecycle.cpp, and the ctor state hook, from GSMoviePlayerCtor.cpp) on
// one class view. Functions appear in retail address order. The GSMoviePlayer vtable is emitted here, as in retail, and IsKindOf is
// inline (retail WEAK); the StateBase virtual list follows the retail
// _ZTV13GSMoviePlayer and its destructor is inline.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/app/GSMoviePlayer.cpp and src/game/core/StateBase.h. MIT notice retained
// in src/game/rendering/WCH-LICENSE.txt. Miami differences are reconstructed from
// Miami retail assembly: the ctor hook hides the Korean rating clips, and the dtor
// hook clears menu text slot 18 and stops the movie player. update leaves for GSLoading
// once 5000 ms have passed or an interrupt was counted, and until then shows text 0x6004. Field roles are
// inferred from the retail bodies. The clip names are plain literals, as in WCH:
// retail pooled them into another TU's string data.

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

class GSLoading;

class StateMachine {
public:
    template <class T> T* switchState();
};

extern unsigned int m_timerWarning;
extern int TotalInterruptCount;

class RenderFX {
public:
    void SetVisible(const char* name, bool visible);
};

class MenuManager {
public:
    enum eText { MovieText = 18 };
    static MenuManager* getInstance();
    RenderFX* getMenuFX();
    void setText(eText slot, int textId, int* arguments);
};

class MoviePlayer {
public:
    virtual void open(const char* movie);  // +0
    virtual void slot1();
    virtual void stop();                   // +8
};

class ITimer {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual unsigned int getTime();  // vtable +0x10
};

class Device {
public:
    ITimer* getTimer() { return timer; }

    unsigned char unknown0[32];
    ITimer* timer;  // +32
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    Device* device;            // +0x179bc
    unsigned char unknown179c0[0x179d8 - 0x179c0];
    MoviePlayer* moviePlayer;  // +0x179d8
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
    virtual void wakeup(const StateMachine*);
    virtual bool IsKindOf(int kind);
    virtual bool isDrawable();
};

class GSMoviePlayer : public StateBase {
public:
    GSMoviePlayer();
    virtual ~GSMoviePlayer();
    virtual void ctor(const StateMachine* machine);
    virtual void dtor(const StateMachine* machine);
    virtual void update(StateMachine* machine);
    virtual bool IsKindOf(int kind) { return kind == 0; }  // inline: retail WEAK

    void setMovie(const char* name);

private:
    const char* movie;     // +4
    MoviePlayer* player;   // +8
    bool unknown12;
    bool unknown13;
    int unknown16;
};

GSMoviePlayer::GSMoviePlayer()
    : movie(0), player(0), unknown12(false), unknown13(false), unknown16(0)
{
}

GSMoviePlayer::~GSMoviePlayer() {}

void GSMoviePlayer::setMovie(const char* name)
{
    movie = name;
    player = Application::GetInstance()->moviePlayer;
    if (movie && player) {
        player->open(movie);
    }
}

void GSMoviePlayer::update(StateMachine* machine)
{
    if (!m_timerWarning)
        m_timerWarning = Application::GetInstance()->device->timer->getTime();
    if (Application::GetInstance()->device->timer->getTime() - m_timerWarning > 5000 || TotalInterruptCount > 0)
        machine->switchState<GSLoading>();
    else
        MenuManager::getInstance()->setText(MenuManager::MovieText, 0x6004, 0);
}

void GSMoviePlayer::dtor(const StateMachine*)
{
    MenuManager::getInstance()->setText(MenuManager::MovieText, -1, 0);
    if (movie && player)
        player->stop();
    player = 0;
    movie = 0;
}

void GSMoviePlayer::ctor(const StateMachine*)
{
    MenuManager::getInstance()->getMenuFX()->SetVisible("KoreanRating", false);
    MenuManager::getInstance()->getMenuFX()->SetVisible("KoreanChart", false);
}
