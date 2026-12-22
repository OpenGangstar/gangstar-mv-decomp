// Reconstructed from Miami retail assembly.
// CarSounds::UpdateStartupSound.

class CarSoundCallbacks {
public:
    int (*isPlaying)(int sound, int channel);
    int (*setGain)(int sound, int channel, float gain, float pitch);   // +4
    void* stop;
    void* update;
};

class CarSounds {
public:
    void UpdateStartupSound();

    static CarSoundCallbacks s_SoundCallbacks;

private:
    unsigned char unknown000[20];
    float volume;                  // +20
    unsigned char unknown018[460 - 24];
    int startupSound;              // +460
    int startupChannel;            // +464
    float startupGain;             // +468
};

void CarSounds::UpdateStartupSound()
{
    float gain = volume * startupGain;
    if (!s_SoundCallbacks.isPlaying(startupSound, startupChannel))
        startupChannel = s_SoundCallbacks.setGain(startupSound, 0, gain, 1.0f);
}
