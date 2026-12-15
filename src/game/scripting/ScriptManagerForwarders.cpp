// Reconstructed from Miami retail assembly.
// ScriptManager field accessors and one-call forwarders.

class AnimObject {
public:
    void Draw();
    void SetAnim(int anim);
};

class Mission {
public:
    void message(int id);
};

class StoryManager {
public:
    static StoryManager* getInstance();

private:
    int unknown0;

public:
    Mission* mission; // +4
};

class MenuManager {
public:
    enum eText {
        TEXT_CAR_NAME = 0,
        TEXT_LOADING = 22
    };
    static MenuManager* getInstance();
    void setText(eText text, int id, int* args);
};

class GS3DStuff {
public:
    static void streamingInit();
};

struct ScriptProp {
    int unknown0;
    int unknown4;
    int unknown8;
};

class ScriptManager {
public:
    int getCurrentDialog() const;
    bool canSkipDialog() const;
    int getSaveOnScriptEnd() const;
    ScriptProp* getProp(int index) const;
    void drawCinematicBars() const;
    void message(int id);
    void hideLoading();
    void WaitForStreaming(bool wait);
    void hideCarName();

private:
    unsigned char unknown0[36];
    AnimObject* cinematicBars; // +36
    AnimObject* carName;       // +40
    unsigned char unknown44[748];
    int currentDialog;         // +792
    bool skipDialog;           // +796
    unsigned char unknown797[3];
    int saveOnScriptEnd;       // +800
    ScriptProp* props;         // +804
    unsigned char unknown808[144];
    bool waitForStreaming;     // +952
};

int ScriptManager::getCurrentDialog() const
{
    return currentDialog;
}

bool ScriptManager::canSkipDialog() const
{
    return skipDialog;
}

int ScriptManager::getSaveOnScriptEnd() const
{
    return saveOnScriptEnd;
}

ScriptProp* ScriptManager::getProp(int index) const
{
    return &props[index];
}

void ScriptManager::drawCinematicBars() const
{
    cinematicBars->Draw();
}

void ScriptManager::message(int id)
{
    StoryManager::getInstance()->mission->message(id);
}

void ScriptManager::hideLoading()
{
    MenuManager::getInstance()->setText(MenuManager::TEXT_LOADING, -1, 0);
}

void ScriptManager::WaitForStreaming(bool wait)
{
    waitForStreaming = wait;
    GS3DStuff::streamingInit();
}

void ScriptManager::hideCarName()
{
    carName->SetAnim(-1);
    MenuManager::getInstance()->setText(MenuManager::TEXT_CAR_NAME, -1, 0);
}
