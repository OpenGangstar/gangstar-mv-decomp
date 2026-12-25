// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/CarSounds.cpp. WCH MIT notice retained in
// src/game/rendering/WCH-LICENSE.txt.
// Miami stores the per-engine rpm tables inline in CarSounds.
#include "../../../src/game/audio/CarSoundCallbacks.h"

class SoundFade {
public:
    int GetNbRemainingFades();
    float GetVolume();
    int GetState();
};

class CarSounds {
public:
    void UpdateOnEngineSounds();

private:
    float InterpolateLinear(int minimum, int maximum, int value, float low, float high);

    static CarSoundCallbacks s_SoundCallbacks;
    static int s_onOffCrossFadeDuration;

    int soundMode;
    bool engineSoundsEnabled;     // 4
    unsigned char unobserved5[3];
    int load;                     // 8
    int previousLoad;             // 12
    int rpmMargin;                // 16
    float masterVolume;           // 20
    int maximumRpm;               // 24
    int rpm;                      // 28
    unsigned char unobserved32[40];
    int onEngineCount;            // 72
    int onEngineIds[8];           // 76
    int onEngineChannels[8];      // 108
    float onEngineGain;           // 140
    int onEngineReferenceRpm[8];  // 144
    int onEngineLowerRpm[8];      // 176
    int onEngineUpperRpm[8];      // 208
    SoundFade* onFade;            // 240
    int onEngineActive;           // 244
};

void CarSounds::UpdateOnEngineSounds()
{
    int previousUpper;
    int id;
    int channel;
    int reference;
    int lower;
    int upper;
    int nextLower;
    int minimum;
    int maximum;
    int margin;
    bool playing;
    float pitch;
    float volume;
    float gain;
    int i;
    int engineRpm;
    const int state = onFade->GetState();
    const int remaining = onFade->GetNbRemainingFades();
    if (state == 2 && remaining == 0) {
        for (i = 0; i < onEngineCount; ++i) {
            s_SoundCallbacks.stop(onEngineIds[i], onEngineChannels[i]);
            onEngineChannels[i] = -1;
            onEngineActive = 0;
        }
    } else if (state == 1 && remaining == s_onOffCrossFadeDuration) {
        onEngineActive = 1;
    }
    if (onEngineActive != 1)
        return;

    if (state == 0)
        gain = onEngineGain * masterVolume;
    else
        gain = onEngineGain * masterVolume * onFade->GetVolume();

    previousUpper = 0;
    for (i = 0; i < onEngineCount; ++i) {
        channel = onEngineChannels[i];
        id = onEngineIds[i];
        reference = onEngineReferenceRpm[i];
        lower = onEngineLowerRpm[i];
        upper = onEngineUpperRpm[i];
        if (i < onEngineCount - 1)
            nextLower = onEngineLowerRpm[i + 1];
        else
            nextLower = maximumRpm;
        margin = rpmMargin;
        minimum = lower - margin;
        maximum = upper + margin;
        playing = s_SoundCallbacks.isSoundPlaying(id, channel);
        if (playing) {
            if (rpm < minimum || rpm > maximum) {
                s_SoundCallbacks.stop(id, channel);
                onEngineChannels[i] = -1;
                previousUpper = upper;
                continue;
            }
            engineRpm = rpm;
        } else {
            engineRpm = rpm;
            if (upper < engineRpm || lower > engineRpm) {
                previousUpper = upper;
                continue;
            }
        }
        pitch = static_cast<float>(engineRpm) / static_cast<float>(reference);
        if (engineRpm < lower)
            volume = 0.0f;
        else if (engineRpm < previousUpper)
            volume = InterpolateLinear(lower, previousUpper, engineRpm, 0.0f, gain);
        else if (engineRpm < nextLower)
            volume = gain;
        else if (engineRpm < upper)
            volume = InterpolateLinear(nextLower, upper, engineRpm, gain, 0.0f);
        else
            volume = 0.0f;
        if (!playing) {
            onEngineChannels[i] = s_SoundCallbacks.play(id, true, volume, pitch);
        }
        if (playing) {
            s_SoundCallbacks.setVolume(id, channel, volume);
            s_SoundCallbacks.setPitch(id, channel, pitch);
        }
        previousUpper = upper;
    }
}
