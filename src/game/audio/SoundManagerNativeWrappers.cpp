// Reconstructed from Miami retail assembly.
// SoundManager wrappers around the native Android sound bridge, the
// volume getters, clear() and soundEndCallback().

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
};
}
}

namespace vox {
class VoxEngine {
public:
    static VoxEngine* GetVoxEngine();
    float GetGroupGain(int group);
};
}

extern bool gUseSounds;
extern float musicGain;
extern float sfxGain;
extern float vfxGain;

extern "C" {
void nativeStopSoundBig(int sound);
void nativeStopAllSounds();
void nativeResumeSoundBig(int sound);
void nativePauseSoundBig(int sound);
bool nativeIsMediaPlaying(int sound);
void nativePlaySoundBig(int sound, float volume, int loop);
}

enum {
    LowFpsMusic = 13
};

class SoundManager {
public:
    virtual ~SoundManager();

    static SoundManager* getInstance();
    static SoundManager* s_soundManager;
    static int s_soundsPlaying;

    bool canUseIPod() const;
    void _cleanupLowFpsMusic();
    void stopLowFpsMusic();
    void stopAllMusic();
    void resume(int sound);
    void resumeLowFpsMusic();
    void pause(int sound);
    void pauseLowFpsMusic();
    void clear();
    float getMusicVolume() const;
    float getSfxVolume() const;
    float getVfxVolume() const;
    bool isSoundPlaying(int sound);
    bool isLowFpsMusicPlaying() const;
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop,
                       int priority);
    float getJustSfxVolume() const;
    float getInterfaceVolume() const;
    void endCutscene();
};

bool SoundManager::canUseIPod() const
{
    return gUseSounds;
}

void SoundManager::_cleanupLowFpsMusic()
{
    if (gUseSounds)
        nativeStopSoundBig(LowFpsMusic);
}

void SoundManager::stopLowFpsMusic()
{
    if (gUseSounds)
        nativeStopSoundBig(LowFpsMusic);
}

void SoundManager::stopAllMusic()
{
    if (gUseSounds)
        nativeStopAllSounds();
}

void SoundManager::resume(int sound)
{
    if (gUseSounds)
        nativeResumeSoundBig(sound);
}

void SoundManager::resumeLowFpsMusic()
{
    if (gUseSounds)
        nativeResumeSoundBig(LowFpsMusic);
}

void SoundManager::pause(int sound)
{
    if (gUseSounds)
        nativePauseSoundBig(sound);
}

void SoundManager::pauseLowFpsMusic()
{
    if (gUseSounds)
        nativePauseSoundBig(LowFpsMusic);
}

void SoundManager::clear()
{
    delete this;
    s_soundManager = 0;
}

float SoundManager::getMusicVolume() const
{
    if (gUseSounds)
        return musicGain;
    return 0.0f;
}

float SoundManager::getSfxVolume() const
{
    if (gUseSounds)
        return sfxGain;
    return 0.0f;
}

float SoundManager::getVfxVolume() const
{
    if (gUseSounds)
        return vfxGain;
    return 0.0f;
}

bool SoundManager::isSoundPlaying(int sound)
{
    return gUseSounds && nativeIsMediaPlaying(sound);
}

bool SoundManager::isLowFpsMusicPlaying() const
{
    return gUseSounds && nativeIsMediaPlaying(LowFpsMusic);
}

void SoundManager::fireAndForget(int sound, const glitch::core::vector3d<float>*, bool, int)
{
    if (gUseSounds)
        nativePlaySoundBig(sound, 50.0f, 0);
}

float SoundManager::getJustSfxVolume() const
{
    if (gUseSounds)
        return vox::VoxEngine::GetVoxEngine()->GetGroupGain(2);
    return 0.0f;
}

float SoundManager::getInterfaceVolume() const
{
    if (gUseSounds)
        return vox::VoxEngine::GetVoxEngine()->GetGroupGain(8);
    return 0.0f;
}

void soundEndCallback()
{
    if (SoundManager::s_soundsPlaying > 0)
        SoundManager::getInstance()->endCutscene();
}
