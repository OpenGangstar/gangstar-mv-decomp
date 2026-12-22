// Reconstructed from Miami retail assembly.
// CarSounds::InitOnOffCrossFadeGains and SoundFade::Update.

class SoundFade {
public:
    static void InitFadeGains(int frames);
    void Update();

    static int s_nbFadeFrames;
    static float* s_fadeGains;

    float gain;      // +0
    int counter;     // +4
    int state;       // +8: 1 fade in, 2 fade out
};

class CarSounds {
public:
    static void InitOnOffCrossFadeGains(int duration);

    static bool s_onOffFadingInitialized;
    static int s_onOffCrossFadeDuration;
};

void CarSounds::InitOnOffCrossFadeGains(int duration)
{
    s_onOffFadingInitialized = true;
    s_onOffCrossFadeDuration = duration;
    if (duration < 0) {
        s_onOffCrossFadeDuration = 0;
        duration = 0;
    } else if (duration > 10) {
        s_onOffCrossFadeDuration = 10;
        duration = 10;
    }
    SoundFade::InitFadeGains(duration);
}

void SoundFade::Update()
{
    int frame = --counter;
    if (frame < 0) {
        counter = 0;
        state = 0;
        return;
    }
    if (state == 1)
        gain = s_fadeGains[s_nbFadeFrames - frame + 1];
    else if (state == 2)
        gain = s_fadeGains[frame];
}
