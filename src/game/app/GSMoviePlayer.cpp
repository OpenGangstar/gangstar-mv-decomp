// GSMoviePlayer.cpp: one source for the retail translation unit GSMoviePlayer.cpp
// (STT_FILE #1897), verified in miami_tu_v1. It merges the bodies of the former
// per-function units (GSMoviePlayerDtor.cpp, and the GSMoviePlayer parts of
// GameStateIsKindOf.cpp and GameStateStructors.cpp) and pool work (setMovie, from
// ApplicationLifecycle.cpp, and the ctor state hook, from GSMoviePlayerCtor.cpp) on
// one class view. Functions appear in retail address order. Not defined here yet:
// update. The GSMoviePlayer vtable is emitted here, as in retail, and IsKindOf is
// inline (retail WEAK); the StateBase virtual list follows the retail
// _ZTV13GSMoviePlayer and its destructor is inline.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/app/GSMoviePlayer.cpp and src/game/core/StateBase.h. MIT notice retained
// in src/game/rendering/WCH-LICENSE.txt. Miami differences are reconstructed from
// Miami retail assembly: the ctor hook hides the Korean rating clips, and the dtor
// hook clears menu text slot 18 and stops the movie player. Field roles are
// inferred from the retail bodies.

class StateMachine;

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

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179d8];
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

void GSMoviePlayer::dtor(const StateMachine*)
{
    MenuManager::getInstance()->setText(MenuManager::MovieText, -1, 0);
    if (movie && player)
        player->stop();
    player = 0;
    movie = 0;
}

static const char koreanRatingClip[] = "KoreanRating";
static const char koreanChartClip[] = "KoreanChart";

void GSMoviePlayer::ctor(const StateMachine*)
{
    MenuManager::getInstance()->getMenuFX()->SetVisible(koreanRatingClip, false);
    MenuManager::getInstance()->getMenuFX()->SetVisible(koreanChartClip, false);
}
