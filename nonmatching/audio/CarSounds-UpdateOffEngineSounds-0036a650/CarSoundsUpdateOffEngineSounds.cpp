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
    void UpdateOffEngineSounds();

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
    unsigned char unobserved32[216];
    int offEngineCount;           // 248
    int offEngineIds[8];          // 252
    int offEngineChannels[8];     // 284
    float offEngineGain;          // 316
    int offEngineReferenceRpm[8]; // 320
    int offEngineLowerRpm[8];     // 352
    int offEngineUpperRpm[8];     // 384
    SoundFade* offFade;           // 416
    int offEngineActive;          // 420
};

void CarSounds::UpdateOffEngineSounds()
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
    const int state = offFade->GetState();
    const int remaining = offFade->GetNbRemainingFades();
    if (state == 2 && remaining == 0) {
        for (i = 0; i < offEngineCount; ++i) {
            s_SoundCallbacks.stop(offEngineIds[i], offEngineChannels[i]);
            offEngineChannels[i] = -1;
            offEngineActive = 0;
        }
    } else if (state == 1 && remaining == s_onOffCrossFadeDuration) {
        offEngineActive = 1;
    }
    if (offEngineActive != 1)
        return;

    if (state == 0)
        gain = offEngineGain * masterVolume;
    else
        gain = offEngineGain * masterVolume * offFade->GetVolume();

    previousUpper = 0;
    for (i = 0; i < offEngineCount; ++i) {
        channel = offEngineChannels[i];
        id = offEngineIds[i];
        reference = offEngineReferenceRpm[i];
        lower = offEngineLowerRpm[i];
        upper = offEngineUpperRpm[i];
        if (i < offEngineCount - 1)
            nextLower = offEngineLowerRpm[i + 1];
        else
            nextLower = maximumRpm;
        margin = rpmMargin;
        minimum = lower - margin;
        maximum = upper + margin;
        playing = s_SoundCallbacks.isSoundPlaying(id, channel);
        if (playing) {
            if (rpm < minimum || rpm > maximum) {
                s_SoundCallbacks.stop(id, channel);
                offEngineChannels[i] = -1;
                previousUpper = upper;
                continue;
            }
        } else {
            const int currentRpm = rpm;
            if (currentRpm > upper || currentRpm < lower) {
                previousUpper = upper;
                continue;
            }
        }
        pitch = static_cast<float>(rpm) / static_cast<float>(reference);
        if (rpm < lower)
            volume = 0.0f;
        else if (rpm < previousUpper)
            volume = InterpolateLinear(lower, previousUpper, rpm, 0.0f, gain);
        else if (rpm < nextLower)
            volume = gain;
        else if (rpm < upper)
            volume = InterpolateLinear(nextLower, upper, rpm, gain, 0.0f);
        else
            volume = 0.0f;
        if (!playing) {
            offEngineChannels[i] = s_SoundCallbacks.play(id, true, volume, pitch);
        } else {
            s_SoundCallbacks.setVolume(id, channel, volume);
            s_SoundCallbacks.setPitch(id, channel, pitch);
        }
        previousUpper = upper;
    }
}
