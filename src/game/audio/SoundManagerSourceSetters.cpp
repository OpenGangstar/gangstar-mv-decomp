// Reconstructed from Miami retail assembly.
// SoundManager per-source setters and the stop callback.

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    T X, Y, Z;
};
}
}

extern bool gUseSounds;
extern short SOUND_FILES_PRIORITY[];
extern float SOUND_PITCH[];

extern "C" void nativeSetPitch(int sound, int channel, float pitch);

class SoundSource {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void setPosition(const glitch::core::vector3d<float>& position);   // +24
    virtual void slot7();
    virtual void setVolume(float volume);                                      // +32
    virtual void slot9();
    virtual void setVelocity(const glitch::core::vector3d<float>& velocity);   // +40
};

typedef SoundSource* SoundChannels[4];

class SoundManager {
public:
    static SoundManager* getInstance();
    int _getSoundId(int sound);
    void stop(int sound, int channel, float fade);

    void setPitch(int sound, int channel, float pitch);
    void setVolume(int sound, int channel, float volume);
    void setVelocity(int sound, int channel, const glitch::core::vector3d<float>& velocity);
    void setSourcePos(int sound, int channel, const glitch::core::vector3d<float>& position);
    static void stopSoundCallback(int sound, int channel);

private:
    unsigned char unknown000[28];
    SoundChannels* channels;                // +28
    unsigned char unknown020[560 - 32];
    unsigned int flags;                     // +560: 2 initialized
};

void SoundManager::setPitch(int sound, int, float pitch)
{
    if (gUseSounds && SOUND_FILES_PRIORITY[sound]) {
        SOUND_PITCH[sound] = pitch;
        nativeSetPitch(sound, 0, pitch);
    }
}

void SoundManager::setVolume(int sound, int channel, float volume)
{
    if (gUseSounds && (flags & 2)) {
        int id = _getSoundId(sound);
        SoundSource* source = channels[id][channel];
        if (source)
            source->setVolume(volume);
    }
}

void SoundManager::setVelocity(int sound, int channel, const glitch::core::vector3d<float>& velocity)
{
    if (gUseSounds && (flags & 2)) {
        int id = _getSoundId(sound);
        SoundSource* source = channels[id][channel];
        if (source)
            source->setVelocity(velocity);
    }
}

void SoundManager::setSourcePos(int sound, int channel, const glitch::core::vector3d<float>& position)
{
    if (gUseSounds && (flags & 2)) {
        int id = _getSoundId(sound);
        SoundSource* source = channels[id][channel];
        if (source)
            source->setPosition(position);
    }
}

void SoundManager::stopSoundCallback(int sound, int channel)
{
    if (gUseSounds && channel >= 0) {
        getInstance()->setVolume(sound, channel, 0.0f);
        getInstance()->stop(sound, channel, 0.0f);
    }
}
