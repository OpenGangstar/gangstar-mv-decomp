// Mission::start (nonmatching).
// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; field names are provisional. Message's virtual
// slots before showMessage are placeholders and none of its virtuals is
// defined here, so no vtable is emitted.

class MenuManager {
public:
    enum eText {};
    static MenuManager* getInstance();
    void showChapterIntro(int chapter, int mission, int title, int text, int image, int mask);
};

class Message {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16();
    virtual void showMessage(int text, int duration, int priority); // +68

    void setMessage(int text, int duration, MenuManager::eText type);
};

class CHudManager {
public:
    void hideMinisave();
    void deactivateScreen();
    void lock();
    bool isVisible() const;
    void hide();

    unsigned char unknown0[0xc4];
    Message* missionMessage;        // +196
    Message* titleMessage;          // +200
    Message* objectiveMessage;      // +204
    static CHudManager* s_hudManager;
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char* GetDefaultFilename();
    void SampleAndSave(const char* filename);

private:
    unsigned char unknown0[0x8];
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void stop(int sound, int channel, float fade);
    float getJustSfxVolume() const;
    void setJustSfxVolume(float volume);
    void playPriorityAudio(int sound, bool loop);
};

class SideMissionManager {
public:
    static void stop(bool failed);
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void resetWantedLevel();
};

struct MissionData {
    int cash;                       // +0
    int chapter;                    // +4
    unsigned char unknown8[0x18 - 0x8];
    int title;                      // +24
    int mission;                    // +28
    int text;                       // +32
    int image;                      // +36
};

class Mission {
public:
    bool start(int index, int duration, bool resume);
    int getMissionMask(int chapter, int mission) const;

private:
    unsigned char unknown0[0x4];
    int current;                    // +4
    int textTimer;                  // +8
    int textDuration;               // +12
    int introStage;                 // +16
    unsigned char unknown20[0x18 - 0x14];
    int value24;                    // +24
    int state;                      // +28
    unsigned char unknown32[0x50 - 0x20];
    MissionData** missions;         // +80
    int missionCount;               // +84
    unsigned char unknown88[0x7c - 0x58];
    int value124;                   // +124
    unsigned char unknown128[0x84 - 0x80];
    bool hudWasVisible;             // +132
    bool retrying;                  // +133
    unsigned char unknown134[0x88 - 0x86];
    float savedSfxVolume;           // +136
};

bool Mission::start(int index, int duration, bool resume)
{
    if (index < 0 || index >= missionCount)
        return false;
    SaveGame save;
    save.SampleAndSave(SaveGame::GetDefaultFilename());
    CHudManager* hud = CHudManager::s_hudManager;
    hud->titleMessage->setMessage(-1, 3000, (MenuManager::eText)11);
    hud->missionMessage->setMessage(-1, 3000, (MenuManager::eText)9);
    hud->objectiveMessage->showMessage(-1, 3000, 10);
    current = index;
    value124 = -1;
    value24 = -1;
    hud->hideMinisave();
    if (!resume) {
        state = 1;
        hud->deactivateScreen();
        textTimer = duration;
        textDuration = duration;
        if (duration == -1) {
            if (!retrying) {
                textTimer = 500;
                textDuration = 500;
                introStage = 1;
            } else {
                retrying = false;
                textTimer = 3000;
                textDuration = 3000;
                state = 2;
            }
        }
        MissionData* data = missions[current];
        int mask = getMissionMask(data->chapter, data->mission);
        MenuManager::getInstance()->showChapterIntro(data->chapter, data->mission, data->title,
            data->text, data->image, mask);
        SoundManager* sound = SoundManager::getInstance();
        sound->stop(15, -1, 0.0f);
        savedSfxVolume = sound->getJustSfxVolume();
        sound->setJustSfxVolume(0.0f);
        SoundManager::getInstance()->playPriorityAudio(17, false);
        CHudManager* hudManager = CHudManager::s_hudManager;
        hudManager->lock();
        hudWasVisible = hudManager->isVisible();
        if (hudWasVisible)
            hudManager->hide();
    }
    SideMissionManager::stop(false);
    WantedLevelManager::getInstance()->resetWantedLevel();
    return true;
}
