// Reconstructed from Miami retail assembly.
// Script::setState.

class Player {
public:
    enum eContext {
        AnyContext = -1,
        EAC_FORCE_32BIT = 0x7fffffff
    };

    static Player* s_player;

    unsigned char unknown000[0x754];
    int context;                            // +0x754
};

class Script {
public:
    enum eState {
        Frozen = 1,
        Running = 2,
        ES_FORCE_32BIT = 0x7fffffff
    };

    void setState(eState state, Player::eContext context);

    unsigned char unknown00[24];
    int state;                              // +24
    unsigned char unknown1c[4];
    int context;                            // +32
};

void Script::setState(eState newState, Player::eContext newContext)
{
    state = newState;
    if (newState == Running) {
        if (newContext == Player::AnyContext)
            newContext = static_cast<Player::eContext>(Player::s_player->context);
        else if (newContext != Player::s_player->context)
            state = Frozen;
        context = newContext;
    }
}
