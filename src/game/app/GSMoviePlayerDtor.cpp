// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/app/GSMoviePlayer.cpp:35. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. WCH's dtor state hook is empty; Miami clears menu
// text slot 18 and releases a player object at +8 when the flag at +4 is set.
// Field roles are inferred from the retail body.
class StateMachine;

class MenuManager {
public:
    enum eText { MovieText = 18 };
    static MenuManager* getInstance();
    void setText(eText slot, int textId, int* arguments);
};

class MoviePlayer {
public:
    virtual ~MoviePlayer();
    virtual void stop(); // +8
};

class GSMoviePlayer {
public:
    void dtor(const StateMachine*);

private:
    const void* vtable;   // +0
    int playing;          // +4
    MoviePlayer* player;  // +8
};

void GSMoviePlayer::dtor(const StateMachine*)
{
    MenuManager::getInstance()->setText(MenuManager::MovieText, -1, 0);
    if (playing && player)
        player->stop();
    player = 0;
    playing = 0;
}
