// CarSounds::UpdateRumbleSound(), Miami reconstruction.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/CarSounds.cpp:219. See src/game/world/WCH-LICENSE.txt.
// Partial storage view of CarSounds: only the fields this function reads are named.

struct CarSoundCallbacks {
    bool (*isSoundPlaying)(int, int);
    int (*play)(int, bool, float, float);
    void (*stop)(int, int);
    void (*setPitch)(int, int, float);
    void (*setVolume)(int, int, float);
};

class CarSounds {
public:
    void UpdateRumbleSound();

    static CarSoundCallbacks s_SoundCallbacks;

private:
    float InterpolateLinear(int begin, int end, int value, float from, float to);

    int soundMode;
    bool engineSoundsEnabled;
    unsigned char unobserved5[3];
    int load; // 8
    int previousLoad;
    int rpmMargin;
    float masterVolume; // 20
    int maximumRpm;
    int rpm; // 28
    unsigned char unobserved32[392];
    bool rumbleEnabled; // 424
    bool rumbleOffThrottleOnly; // 425
    bool rumbleVariablePitch; // 426
    unsigned char unobserved427;
    int rumbleSoundId; // 428
    int rumbleChannel; // 432
    float rumbleVolume; // 436
    int rumbleReferenceRpm; // 440
    int rumbleRampEndRpm; // 444
    int rumbleMinimumRpm; // 448
    int rumbleMaximumRpm; // 452
};

void CarSounds::UpdateRumbleSound()
{
    if ((rumbleOffThrottleOnly && load > 0) || rpm <= rumbleMinimumRpm || rpm >= rumbleMaximumRpm) {
        s_SoundCallbacks.stop(rumbleSoundId, rumbleChannel);
        rumbleChannel = -1;
        return;
    }

    const float fullVolume = masterVolume * rumbleVolume;
    const float volume = rpm > rumbleRampEndRpm
        ? fullVolume
        : InterpolateLinear(rumbleMinimumRpm, rumbleRampEndRpm, rpm, 0.0f, fullVolume);

    float pitch = 1.0f;
    if (rumbleVariablePitch)
        pitch = static_cast<float>(rpm) / static_cast<float>(rumbleReferenceRpm);
    if (s_SoundCallbacks.isSoundPlaying(rumbleSoundId, rumbleChannel)) {
        s_SoundCallbacks.setVolume(rumbleSoundId, rumbleChannel, volume);
        s_SoundCallbacks.setPitch(rumbleSoundId, rumbleChannel, pitch);
    } else {
        rumbleChannel = s_SoundCallbacks.play(rumbleSoundId, true, volume, pitch);
    }
}
