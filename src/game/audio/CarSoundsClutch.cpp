// Reconstructed from Miami retail assembly.
// CarSounds::UpdateClutchSound and SoundFade::StartFade.

class CarSoundCallbacks {
public:
    void* play;
    int (*setGain)(int sound, int channel, float gain, float pitch);   // +4
    void* stop;
    void* update;
};

class CarSounds {
public:
    void UpdateClutchSound();

    static CarSoundCallbacks s_SoundCallbacks;

private:
    unsigned char unknown000[20];
    float volume;                  // +20
    unsigned char unknown018[52 - 24];
    bool clutchActive;             // +52
    unsigned char unknown035[476 - 53];
    int clutchSound;               // +476
    int clutchChannel;             // +480
    float clutchGain;              // +484
};

void CarSounds::UpdateClutchSound()
{
    if (clutchActive)
        clutchChannel = s_SoundCallbacks.setGain(clutchSound, 0, volume * clutchGain, 1.0f);
}

class SoundFade {
public:
    void StartFade(int type);

    static int s_nbFadeFrames;
    static float* s_fadeGains;

    float gain;      // +0
    int counter;     // +4
    int state;       // +8: 1 fade in, 2 fade out
};

void SoundFade::StartFade(int type)
{
    if (counter == 0) {
        state = type;
        if (type == 1) {
            gain = s_fadeGains[1];
            counter = s_nbFadeFrames;
        } else if (type == 2) {
            gain = s_fadeGains[s_nbFadeFrames];
            counter = s_nbFadeFrames;
        }
    }
}
