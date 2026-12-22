// Reconstructed from Miami retail assembly.
// SoundManager group-gain setters and changeRadioStation.

extern bool gUseSounds;

extern "C" {
void nativeStopSoundBig(int sound);
void nativePlaySoundBig(int sound, float volume, int loop);
}

namespace vox {
class VoxEngine {
public:
    static VoxEngine* GetVoxEngine();
    void SetGroupGain(unsigned int group, float gain, float time);
};
}

class SoundManager {
public:
    void playRadio(int station);

    void setJustSfxVolume(float volume);
    void setInterfaceVolume(float volume);
    void changeRadioStation(int station);

private:
    unsigned char unknown000[552];
    int bigSound;                           // +552
    int radioStation;                       // +556
    unsigned int flags;                     // +560: 1 radio
};

void SoundManager::setJustSfxVolume(float volume)
{
    if (gUseSounds) {
        vox::VoxEngine* engine = vox::VoxEngine::GetVoxEngine();
        if (volume > 1.0f)
            volume = 1.0f;
        else if (volume < 0.0f)
            volume = 0.0f;
        engine->SetGroupGain(4, volume, 0.0f);
    }
}

void SoundManager::setInterfaceVolume(float volume)
{
    if (gUseSounds) {
        vox::VoxEngine* engine = vox::VoxEngine::GetVoxEngine();
        if (volume > 1.0f)
            volume = 1.0f;
        else if (volume < 0.0f)
            volume = 0.0f;
        engine->SetGroupGain(256, volume, 0.0f);
    }
}

void SoundManager::changeRadioStation(int station)
{
    if (gUseSounds && (flags & 1)) {
        nativeStopSoundBig(bigSound);
        bigSound = 298;
        nativePlaySoundBig(298, 85.0f, 0);
        radioStation = station;
        playRadio(station);
    }
}
