// Reconstructed from Miami retail assembly.
// SoundManager master volume setters for music, sound effects and voice.

extern "C" int sprintf(char* buffer, const char* format, ...);

extern bool gUseSounds;
extern float musicGain;
extern float sfxGain;
extern float vfxGain;
extern bool volumeChanged;

extern "C" {
int nativeIsMediaPlaying(int sound);
void nativePlaySoundBig(int sound, float volume, int loop);
int nativeSetMusicGain(float gain);
int nativeSetSfxGain(float gain);
int nativeSetVfxGain(float gain);
}

namespace vox {
class VoxEngine {
public:
    static VoxEngine* GetVoxEngine();
    void SetGroupGain(unsigned int group, float gain, float time);
};
}

#define CLAMP_VOLUME(v) ((v) > 1.0f ? 1.0f : ((v) < 0.0f ? 0.0f : (v)))

class SoundManager {
public:
    void setMusicVolume(float volume);
    void setSfxVolume(float volume);
    void setVfxVolume(float volume);
};

void SoundManager::setMusicVolume(float volume)
{
    if (!gUseSounds)
        return;

    float gain;
    if (volume > 1.0f)
        gain = 1.0f;
    else if (volume < 0.0f)
        gain = 0.0f;
    else
        gain = volume;
    musicGain = gain;
    nativeSetMusicGain(gain);

    if (nativeIsMediaPlaying(13))
        nativePlaySoundBig(13, musicGain * 85.0f, 1);
    else if (nativeIsMediaPlaying(12))
        nativePlaySoundBig(12, musicGain * 85.0f, 1);

    volumeChanged = true;

    char text[100] = "";
    sprintf(text, "%f", volume);

    vox::VoxEngine* engine = vox::VoxEngine::GetVoxEngine();
    if (volume > 1.0f)
        volume = 1.0f;
    else if (volume < 0.0f)
        volume = 0.0f;
    engine->SetGroupGain(2, volume, 0.0f);
}

void SoundManager::setSfxVolume(float volume)
{
    if (!gUseSounds)
        return;

    float gain = CLAMP_VOLUME(volume);
    sfxGain = gain;
    nativeSetSfxGain(gain);
    vox::VoxEngine::GetVoxEngine()->SetGroupGain(4, gain, 0.0f);
    vox::VoxEngine::GetVoxEngine()->SetGroupGain(256, CLAMP_VOLUME(volume), 0.0f);
}

void SoundManager::setVfxVolume(float volume)
{
    if (!gUseSounds)
        return;

    float gain = CLAMP_VOLUME(volume);
    vfxGain = gain;
    nativeSetVfxGain(gain * 0.85);
    vox::VoxEngine::GetVoxEngine()->SetGroupGain(16, CLAMP_VOLUME(volume), 0.0f);
}
