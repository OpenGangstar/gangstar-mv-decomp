// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/audio/SoundManager.cpp:54. See src/game/world/WCH-LICENSE.txt.
// Miami bodies differ from the WCH stubs (vox engine listener, playlist
// state, fixed four-channel slots); they follow the Miami retail assembly.
// Partial Miami receiver view only.

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X, Y, Z;
};
} }

namespace vox {
class VoxEngine {
public:
    static VoxEngine* GetVoxEngine();
    void Set3DListenerPosition(float x, float y, float z);
    void Set3DListenerOrientation(float atX, float atY, float atZ,
                                  float upX, float upY, float upZ);
};
}

extern "C" void nativeResumeAllSounds();

class CSound;

class SoundManager {
public:
    static SoundManager* getInstance();
    void unInit();
    void useBuiltInRadio();
    int getPlaylistCount() const;
    void setPlaylist(int playlist);
    int getNumberOfAllocatedSounds();
    static glitch::core::vector3d<float> convertVisual3DToSound3D(const glitch::core::vector3d<float>& position);
    int _getSoundId(int resourceId);
    int _getResId(int soundId);
    void setListenerPos(const glitch::core::vector3d<float>& position,
                        const glitch::core::vector3d<float>& at,
                        const glitch::core::vector3d<float>& up);
    void resumeAllSounds();
    void stopAllSounds(int fade);
    bool isSoundPlaying(int resourceId, int channel);
    static bool isSoundPlayingCallback(int resourceId, int channel);

private:
    void _cleanupLowFpsMusic();

    unsigned char unobserved0[28];
    CSound* (*soundSlots)[4]; // 28
    unsigned char unobserved32[528];
    unsigned int flags; // 560: 2 initialized, 32 custom playlist
    unsigned char unobserved564[4];
    int playlist; // 568
    bool paused; // 572
    unsigned char unobserved573[23];
    int soundCount; // 596
    int resourceIdBase; // 600
};

void SoundManager::useBuiltInRadio()
{
    playlist = -2;
    flags &= ~32u;
}

int SoundManager::getPlaylistCount() const
{
    return 4;
}

void SoundManager::setPlaylist(int value)
{
    if (value >= -1) {
        flags |= 32;
        playlist = value;
    } else {
        flags &= ~32u;
        playlist = -2;
    }
}

int SoundManager::getNumberOfAllocatedSounds()
{
    int count = 0;
    for (int id = 0; id < soundCount; ++id)
        for (int channel = 0; channel < 4; ++channel)
            if (soundSlots[id][channel])
                ++count;
    return count;
}

glitch::core::vector3d<float> SoundManager::convertVisual3DToSound3D(const glitch::core::vector3d<float>& position)
{
    return position;
}

int SoundManager::_getSoundId(int resourceId)
{
    int soundId = resourceId - resourceIdBase;
    if (soundId >= 0 && soundId < soundCount)
        return soundId;
    return -1;
}

int SoundManager::_getResId(int soundId)
{
    return soundId + resourceIdBase;
}

void SoundManager::setListenerPos(const glitch::core::vector3d<float>& position,
                                  const glitch::core::vector3d<float>& at,
                                  const glitch::core::vector3d<float>& up)
{
    vox::VoxEngine* engine = vox::VoxEngine::GetVoxEngine();
    engine->Set3DListenerPosition(position.X, position.Y, position.Z);
    engine->Set3DListenerOrientation(at.X, at.Y, at.Z, up.X, up.Y, up.Z);
}

void SoundManager::resumeAllSounds()
{
    nativeResumeAllSounds();
    paused = false;
}

void SoundManager::unInit()
{
    if (flags & 2) {
        stopAllSounds(0);
        for (int id = 0; id < soundCount; ++id)
            for (int channel = 0; channel < 4; ++channel)
                if (soundSlots[id][channel])
                    soundSlots[id][channel] = 0;
        _cleanupLowFpsMusic();
        flags &= ~2u;
    }
}

bool SoundManager::isSoundPlayingCallback(int resourceId, int channel)
{
    if (channel >= 0)
        return getInstance()->isSoundPlaying(resourceId, channel);
    return false;
}
