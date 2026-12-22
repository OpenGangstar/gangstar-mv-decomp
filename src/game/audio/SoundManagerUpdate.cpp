// Reconstructed from Miami retail assembly.
// SoundManager::update restarts finished looping pool sounds, completes the
// current script sound and resumes the radio when nothing else is playing.

struct timeval {
    long tv_sec;
    long tv_usec;
};

extern "C" int gettimeofday(timeval* tv, void* tz);

extern "C" void nativeStopSound(int sound, int pool);
extern "C" void nativePlaySound(int sound, int loop, float volume, float pitch);

extern bool gUseSounds;
extern short SOUND_FILES_PRIORITY[];
extern float SOUND_PITCH[];
extern int currentScriptSound;
extern bool currentScriptSoundCompleted;
extern int Sound_Lengths[];
extern int SOUND_STARTED_TIME[];

class Player {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void slot03();
    virtual void slot04();
    virtual void slot05();
    virtual void slot06();
    virtual void slot07();
    virtual void slot08();
    virtual void slot09();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual bool isInVehicleWithRadio();    // +0x44

    static Player* s_player;
};

struct LoopingSound {
    int sound;                              // +0
    int length;                             // +4
    int startTime;                          // +8
};

class SoundManager {
public:
    void update(double dt);
    bool isSoundPlaying(int sound);
    void playRadio(int station);

private:
    int unknown000[2];
    struct Vector {
        LoopingSound** first;
        LoopingSound** last;
        int capacity;
        LoopingSound** begin() { return first; }
        LoopingSound** end() { return last; }
    } looping;                              // +8
    int time;                               // +20
    unsigned char unknown018[552 - 24];
    int bigSound;                           // +552
    int radioStation;                       // +556
    unsigned int flags;                     // +560
    int unknown234[2];
    bool paused;                            // +572
};

void SoundManager::update(double dt)
{
    if (!gUseSounds)
        return;

    timeval tv;
    gettimeofday(&tv, 0);
    time = (tv.tv_sec * 1000000 + tv.tv_usec) / 1000;

    for (LoopingSound** it = looping.begin(); it != looping.end(); ++it) {
        if ((*it)->length + (*it)->startTime < time) {
            nativeStopSound((*it)->sound, 0);
            int sound = (*it)->sound;
            nativePlaySound(sound, SOUND_FILES_PRIORITY[sound], 50.0f, SOUND_PITCH[sound]);
            (*it)->startTime = time;
        }
    }

    if (currentScriptSound != -1
        && Sound_Lengths[currentScriptSound] + SOUND_STARTED_TIME[currentScriptSound] < time) {
        currentScriptSoundCompleted = true;
        currentScriptSound = -1;
        SOUND_STARTED_TIME[currentScriptSound] = -1;
    }

    if ((flags & 1) && !(flags & 0xa0) && !isSoundPlaying(bigSound) && !paused
        && Player::s_player->isInVehicleWithRadio())
        playRadio(radioStation);
}
