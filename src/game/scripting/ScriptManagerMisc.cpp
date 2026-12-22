// Miami ScriptManager draw / mission-fail / cinematic rewind reconstruction.
// WCH reference: games/gangstar-wch/src/game/scripting/ScriptManager.cpp.
// MIT reference notice: src/game/world/WCH-LICENSE.txt.

class Application {
public:
    static Application* GetInstance();
    void GetScreenDimensions(int& width, int& height) const;
};

class AnimObject {
public:
    void Draw();

    unsigned char unknown00[16];
    int animation;                          // +16
};

class Widget {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual bool isVisible();               // +20
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void draw();                    // +60
};

class Mission {
public:
    void draw();
};

class StoryManager {
public:
    static StoryManager* getInstance();

    void* unknown00;
    Mission* mission;                       // +4
};

class Player {
public:
    enum eContext {
        AnyContext = -1,
        EAC_FORCE_32BIT = 0x7fffffff
    };

    static Player* s_player;
    static Player* s_defaultPlayer;
    static void switchPlayer(Player* player);
    void Respawn();

    unsigned char unknown000[0x754];
    int context;                            // +0x754
};

class Script {
public:
    enum eType {
        Normal = 0,
        ET_FORCE_32BIT = 0x7fffffff
    };

    int getState() const;
    void run();
    void rewindTo(int opcode);

    unsigned char unknown00[32];
    int context;                            // +32
    bool cinematic;                         // +36
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    static int s_fadeTime;
    static int s_fadeIntensity;

    void draw();
    void handleMissionFail(int flags);
    void rewindToCineStart();

    bool isInCinematic() const;
    void drawCinematicBars() const;
    void drawFade() const;
    bool isChapterStartup(const Script* script) const;
    Script* getScript(int id, Script::eType type) const;
    void freezeRunningScripts(const Script* except, Player::eContext context, int reason);

private:
    unsigned char unknown000[20];
    Script* currentScript;                  // +20
    unsigned char unknown018[40 - 24];
    AnimObject* introAnimation;             // +40
    Widget* nameWidget;                     // +44
    bool paused;                            // +48
    unsigned char unknown031[0x2e8 - 0x31];
    Script** scripts;                       // +0x2e8
    unsigned char unknown2ec[0x2f8 - 0x2ec];
    int scriptCount;                        // +0x2f8
};

void ScriptManager::draw()
{
    if (paused)
        return;

    int width, height;
    Application::GetInstance()->GetScreenDimensions(width, height);
    if (isInCinematic())
        drawCinematicBars();
    if (s_fadeIntensity != -999) {
        if (s_fadeIntensity > 255)
            s_fadeIntensity = 255;
        else if (s_fadeIntensity < 0)
            s_fadeIntensity = 0;
        drawFade();
    }
    if (introAnimation->animation != -1)
        introAnimation->Draw();
    if (StoryManager::getInstance())
        StoryManager::getInstance()->mission->draw();
    if (nameWidget->isVisible())
        nameWidget->draw();
}

void ScriptManager::handleMissionFail(int flags)
{
    if (isChapterStartup(currentScript)) {
        Player::switchPlayer(Player::s_defaultPlayer);
        if (flags & 4)
            Player::s_player->Respawn();
        return;
    }

    Script* script;
    if (flags & 4) {
        Player::s_player->Respawn();
        script = getInstance()->getScript(103, Script::Normal);
    } else if (flags & 2) {
        Player::s_player->Respawn();
        script = getInstance()->getScript(102, Script::Normal);
    } else {
        script = getInstance()->getScript(104, Script::Normal);
    }
    script->run();
    getInstance()->freezeRunningScripts(script, Player::AnyContext, -1);
}

void ScriptManager::rewindToCineStart()
{
    s_fadeTime = -999;
    s_fadeIntensity = -999;
    int context = Player::s_player->context;
    for (int i = 0; i < scriptCount; ++i) {
        if (scripts[i]->context == context && scripts[i]->cinematic &&
            scripts[i]->getState() == 2)
            scripts[i]->rewindTo(88);
    }
}
