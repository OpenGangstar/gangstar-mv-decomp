// Miami ScriptManager freeze/unlock reconstruction.
// WCH reference: games/gangstar-wch/src/game/scripting/ScriptManager.cpp
// (freezeRunningScripts, unlockFrozenScripts). Miami freezes through
// Script::freeze and reads the context from Player::s_player.
// MIT reference notice: src/game/world/WCH-LICENSE.txt.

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

    int getState() const;
    void setState(eState state, Player::eContext context);
    void freeze(int reason);

    unsigned char unknown00[32];
    int context;                            // +32
};

class ScriptManager {
public:
    void freezeRunningScripts(const Script* except, Player::eContext context, int reason);
    void unlockFrozenScripts();

private:
    unsigned char unknown000[0x2e8];
    Script** scripts;                       // +0x2e8
    unsigned char unknown2ec[0x2f8 - 0x2ec];
    int scriptCount;                        // +0x2f8
};

void ScriptManager::freezeRunningScripts(const Script* except, Player::eContext context, int reason)
{
    if (Player* player = Player::s_player) {
        if (context == Player::AnyContext)
            context = (Player::eContext)player->context;
    }

    for (int i = 0; i < scriptCount; ++i) {
        if (scripts[i] != except && scripts[i]->getState() == Script::Running &&
            scripts[i]->context == context)
            scripts[i]->freeze(reason);
    }
}

void ScriptManager::unlockFrozenScripts()
{
    int context = Player::s_player->context;
    for (int i = 0; i < scriptCount; ++i) {
        if (scripts[i]->getState() == Script::Frozen && scripts[i]->context == context)
            scripts[i]->setState(Script::Running, Player::AnyContext);
    }
}
