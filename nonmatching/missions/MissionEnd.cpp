// Mission::end (nonmatching).
// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; field names are provisional.

class MenuManager {
public:
    enum eText {};
};

class Message {
public:
    void setMessage(int text, int duration, MenuManager::eText type);
};

class CHudManager {
public:
    unsigned char unknown0[0xc4];
    Message* missionMessage;        // +196
    static CHudManager* s_hudManager;
};

class Player {
public:
    void addCash(int amount, int duration);
    void clearPhotoTargets();
    static Player* s_player;
};

class AchievementManager {
public:
    void recordMissionCash(int cash);
    void recordMissionEnded();
    static AchievementManager* s_achievementManager;
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void stop(int sound, int channel, float fade);
    float getSfxVolume() const;
    void setJustSfxVolume(float volume);
    void playPriorityAudio(int sound, bool loop);
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void resetWantedLevel();
};

struct MissionData {
    int cash;                       // +0
    int maskIndex;                  // +4
    int endText;                    // +8
    unsigned char unknown12[0x18 - 0xc];
    int maskValue24;                // +24
    int maskValue28;                // +28
};

class Mission {
public:
    bool end();
    void clearConditions();
    void setTextToPrint(int text);
    void setMissionInMissionMask(int index, int value, int mask);

private:
    unsigned char unknown0[0x4];
    int current;                    // +4
    int textTimer;                  // +8
    int textDuration;               // +12
    unsigned char unknown16[0x14 - 0x10];
    int text;                       // +20
    unsigned char unknown24[0x1c - 0x18];
    int state;                      // +28
    bool active;                    // +32
    unsigned char unknown33[0x50 - 0x21];
    MissionData** missions;         // +80
    unsigned char unknown84[0x80 - 0x54];
    int value128;                   // +128
    unsigned char unknown132[0x88 - 0x84];
    float savedSfxVolume;           // +136
};

bool Mission::end()
{
    if (current < 0)
        return false;
    clearConditions();
    textTimer = 3000;
    textDuration = 3000;
    setTextToPrint(missions[current]->endText);
    CHudManager::s_hudManager->missionMessage->setMessage(text, textDuration,
        (MenuManager::eText)9);
    Player::s_player->addCash(missions[current]->cash, textDuration);
    AchievementManager* achievements = AchievementManager::s_achievementManager;
    achievements->recordMissionCash(missions[current]->cash);
    Player::s_player->clearPhotoTargets();
    state = 5;
    active = false;
    SoundManager* sound = SoundManager::getInstance();
    sound->stop(17, -1, 0.0f);
    savedSfxVolume = sound->getSfxVolume();
    sound->setJustSfxVolume(0.0f);
    sound->playPriorityAudio(15, false);
    achievements->recordMissionEnded();
    WantedLevelManager::getInstance()->resetWantedLevel();
    value128 = 0;
    MissionData* data = missions[current];
    setMissionInMissionMask(data->maskIndex, data->maskValue28, data->maskValue24);
    return true;
}
