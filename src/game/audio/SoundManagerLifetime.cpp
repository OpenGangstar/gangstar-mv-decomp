// Reconstructed from Miami retail assembly.
// SoundManager destructor, pause and small callbacks.

namespace vox {
class DataHandle;
class VoxEngine {
public:
    static VoxEngine* GetVoxEngine();
    void DestroyVoxEngine();
};
}

extern bool gUseSounds;

extern "C" {
void nativePauseAllSounds();
}

void CustomFree(void* pointer, int flags);
template <class T> void SafeDeleteArray(T*& array);

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(int time);
};

class RadioStationController {
public:
    ~RadioStationController();
};

struct PlayingSound {
    int sound;
};

struct PlayingList {
    ~PlayingList()
    {
        if (begin)
            CustomFree(begin, 0);
    }

    PlayingSound** begin;
    PlayingSound** end;
};

class SoundSource;

class SoundManager : public IUpdatable {
public:
    struct SoundInfo;

    virtual void update(int time);
    virtual ~SoundManager();

    static SoundManager* getInstance();
    void unInit();
    void stop(int sound, int channel, float fade);
    void setVolume(int sound, int channel, float volume);
    float getSfxVolume() const;

    void useIPodRadio();
    void pauseAllSounds();
    static void setVolumeCallback(int sound, int channel, float volume);

private:
    int unknown04;
    PlayingList playing;                    // +8
    int unknown10;
    int time;                               // +20
    vox::DataHandle* dataHandles;           // +24
    SoundSource** channels;                 // +28
    unsigned char unknown020[552 - 32];
    int bigSound;                           // +552
    unsigned char unknown22c[572 - 556];
    bool paused;                            // +572
    unsigned char unknown23d[584 - 573];
    int* frequencies;                       // +584
    int unknown24c;
    SoundInfo* soundInfos;                  // +592
    int unknown254[2];
    RadioStationController radio;           // +604
};

SoundManager::~SoundManager()
{
    unInit();
    delete[] channels;
    channels = 0;
    SafeDeleteArray(dataHandles);
    SafeDeleteArray(soundInfos);
    delete[] frequencies;
    frequencies = 0;
    vox::VoxEngine::GetVoxEngine()->DestroyVoxEngine();
}

void SoundManager::useIPodRadio()
{
}

void SoundManager::pauseAllSounds()
{
    if (gUseSounds) {
        if (bigSound > 0)
            stop(bigSound, -1, 0.0f);
        paused = true;
        nativePauseAllSounds();
        while (playing.begin != playing.end)
            stop((*playing.begin)->sound, 0, 0.0f);
    }
}

void SoundManager::setVolumeCallback(int sound, int channel, float volume)
{
    if (gUseSounds && channel >= 0)
        getInstance()->setVolume(sound, channel, volume * 0.01f * getInstance()->getSfxVolume());
}

class AdpcmState {
public:
    ~AdpcmState();

    short sample;
    unsigned char index;
};

AdpcmState::~AdpcmState()
{
}
