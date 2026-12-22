// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/CarSounds.cpp:490-623 and CarSoundCallbacks.h.
// MIT notice retained in src/game/rendering/WCH-LICENSE.txt.

// Isolated ARM32 views of the accessed storage. Full layouts, ownership,
// parameter names and the types of copied words remain provisional.
// Eight elements per engine region are inferred from the 32-byte spacing.
void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

inline void* operator new[](unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

class SoundFade {
    float gain;
    int remainingFrames;
    int fadeState;

public:
    SoundFade();
};

struct CarSoundSettings {
    int maximumRpm;
    int initialRpm;
    int initialLoad;
    unsigned int initialGear;
    unsigned int unknownGear16;
    unsigned int unknownGear20;
    unsigned char unobserved24[324];

    int onEngineCount;
    int onEngineIds[8];
    float onEngineGain;
    int onEngineReferenceRpm[8];
    int onEngineLowerRpm[8];
    int onEngineUpperRpm[8];

    int offEngineCount;
    int offEngineIds[8];
    float offEngineGain;
    int offEngineReferenceRpm[8];
    int offEngineLowerRpm[8];
    int offEngineUpperRpm[8];

    bool rumbleEnabled;
    bool rumbleOffThrottleOnly;
    bool rumbleVariablePitch;
    unsigned char unobserved623;
    int rumbleSoundId;
    float rumbleVolume;
    int rumbleReferenceRpm;
    int rumbleRampEndRpm;
    int rumbleMinimumRpm;
    int rumbleMaximumRpm;

    bool startupEnabled;
    unsigned char unobserved649[3];
    int startupSound;
    float startupGain;

    bool clutchEnabled;
    unsigned char unobserved661[3];
    int clutchSoundId;
    float clutchVolume;

    bool turboEnabled;
    bool useRpmCopyB;
    unsigned char unobserved674[2];
    int turboInitialRpm;
    bool useRpmCopyA;
    unsigned char unobserved681[3];
    int secondaryTurboInitialRpm;
    int turboSoundId;
    float turboBasePitch;
    int turboReferenceRpm;
    float turboGain;
    int turboMaximumRpm;
    int turboMinimumRpm;
    int secondaryTurboSoundId;
    float secondaryTurboGain;
    int secondaryTurboMaximumRpm;
    int secondaryTurboMinimumRpm;
    int auxiliaryTurboCount;
    int* auxiliaryTurboIds;
    int* auxiliaryTurboThresholds;
    float auxiliaryTurboGain;
    bool filterRpm;
    unsigned char unobserved745[3];
    float filterFrequency;
};

class CarSounds {
public:
    void Init(CarSoundSettings* settings);

private:
    static bool s_onOffFadingInitialized;
    static int s_onOffCrossFadeDuration;
    static void InitOnOffCrossFadeGains(int duration);

    // Separate Miami callee. Factor = 2.0f - cosf(frequency * pi_f).
    // Feedback = sqrtf(factor * factor - 1.0f) - factor.
    // Input coefficient = feedback + 1.0f. Filtered RPM resets to 0.0f.
    void SetRPMFilterCoefficients(float frequency);

    int soundMode;
    bool engineSoundsEnabled;
    unsigned char unknown5[3];
    int load;
    int previousLoad;
    int rpmMargin;
    float masterVolume;
    int maximumRpm;
    int rpm;
    int unknown32;
    unsigned int soundGear;
    unsigned int previousGear;
    unsigned int unknownGear44;
    unsigned int unknownGear48;
    bool clutchTriggered;
    bool filterRpm;
    unsigned char unknown54[2];
    float filterFrequency;
    float filteredRpm;
    float rpmInputCoefficient;
    float rpmFeedbackCoefficient;

    int onEngineCount;
    int onEngineIds[8];
    int onEngineChannels[8];
    float onEngineGain;
    int onEngineReferenceRpm[8];
    int onEngineLowerRpm[8];
    int onEngineUpperRpm[8];
    SoundFade* onFade;
    int onEngineActive;

    int offEngineCount;
    int offEngineIds[8];
    int offEngineChannels[8];
    float offEngineGain;
    int offEngineReferenceRpm[8];
    int offEngineLowerRpm[8];
    int offEngineUpperRpm[8];
    SoundFade* offFade;
    int offEngineActive;

    bool rumbleEnabled;
    bool rumbleOffThrottleOnly;
    bool rumbleVariablePitch;
    unsigned char unobserved427;
    int rumbleSoundId;
    int rumbleChannel;
    float rumbleVolume;
    int rumbleReferenceRpm;
    int rumbleRampEndRpm;
    int rumbleMinimumRpm;
    int rumbleMaximumRpm;

    bool startupEnabled;
    bool startupTriggered;
    unsigned char unobserved458[2];
    int startupSound;
    int startupChannel;
    float startupGain;

    bool clutchEnabled;
    unsigned char unobserved473[3];
    int clutchSoundId;
    int clutchChannel;
    float clutchVolume;

    bool turboEnabled;
    bool useRpmCopyB;
    unsigned char unobserved490[2];
    int turboRpm;
    bool useRpmCopyA;
    unsigned char unobserved497[3];
    int secondaryTurboRpm;
    int turboSoundId;
    int turboChannel;
    float turboPitchMix;
    int turboReferenceRpm;
    float turboGain;
    int turboMaximumRpm;
    int turboMinimumRpm;
    int secondaryTurboSoundId;
    int secondaryTurboChannel;
    float secondaryTurboGain;
    int secondaryTurboMaximumRpm;
    int secondaryTurboMinimumRpm;
    int auxiliaryTurboCount;
    int* auxiliaryTurboIds;
    int* auxiliaryTurboChannels;
    int* auxiliaryTurboThresholds;
    float auxiliaryTurboGain;
};

void CarSounds::Init(CarSoundSettings* settings)
{
    const char* const source =
        "..\\..\\..\\project_vs2008/..\\sources\\IO\\Audio\\CarSounds.cpp";

    maximumRpm = settings->maximumRpm;
    rpm = settings->initialRpm;
    load = settings->initialLoad;
    previousLoad = 1 - load;
    rpmMargin = 20;
    unknown32 = 0;
    if (!s_onOffFadingInitialized)
        InitOnOffCrossFadeGains(s_onOffCrossFadeDuration);
    unknownGear44 = settings->unknownGear16;
    unknownGear48 = settings->unknownGear20;
    previousGear = soundGear = settings->initialGear;
    clutchTriggered = false;
    filterRpm = settings->filterRpm;
    filterFrequency = settings->filterFrequency;
    if (filterRpm)
        SetRPMFilterCoefficients(filterFrequency);

    onEngineCount = settings->onEngineCount;
    onEngineGain = settings->onEngineGain;
    for (int i = 0; i < onEngineCount; ++i) {
        onEngineIds[i] = settings->onEngineIds[i];
        onEngineChannels[i] = -1;
        onEngineReferenceRpm[i] = settings->onEngineReferenceRpm[i];
        onEngineLowerRpm[i] = settings->onEngineLowerRpm[i];
        onEngineUpperRpm[i] = settings->onEngineUpperRpm[i];
    }
    onFade = new (source, 548, 1) SoundFade;
    onEngineActive = 0;

    offEngineCount = settings->offEngineCount;
    offEngineGain = settings->offEngineGain;
    for (int i = 0; i < offEngineCount; ++i) {
        offEngineIds[i] = settings->offEngineIds[i];
        offEngineChannels[i] = -1;
        offEngineReferenceRpm[i] = settings->offEngineReferenceRpm[i];
        offEngineLowerRpm[i] = settings->offEngineLowerRpm[i];
        offEngineUpperRpm[i] = settings->offEngineUpperRpm[i];
    }
    offFade = new (source, 570, 1) SoundFade;
    offEngineActive = 0;

    rumbleEnabled = settings->rumbleEnabled;
    if (rumbleEnabled) {
        rumbleOffThrottleOnly = settings->rumbleOffThrottleOnly;
        rumbleVariablePitch = settings->rumbleVariablePitch;
        rumbleSoundId = settings->rumbleSoundId;
        rumbleChannel = -1;
        rumbleVolume = settings->rumbleVolume;
        rumbleReferenceRpm = settings->rumbleReferenceRpm;
        rumbleRampEndRpm = settings->rumbleRampEndRpm;
        rumbleMinimumRpm = settings->rumbleMinimumRpm;
        rumbleMaximumRpm = settings->rumbleMaximumRpm;
    }

    startupEnabled = settings->startupEnabled;
    if (startupEnabled) {
        startupTriggered = false;
        startupSound = settings->startupSound;
        startupChannel = -1;
        startupGain = settings->startupGain;
    }

    clutchEnabled = settings->clutchEnabled;
    if (clutchEnabled) {
        clutchSoundId = settings->clutchSoundId;
        clutchChannel = -1;
        clutchVolume = settings->clutchVolume;
    }

    turboEnabled = settings->turboEnabled;
    if (turboEnabled) {
        useRpmCopyB = settings->useRpmCopyB;
        if (useRpmCopyB) {
            turboRpm = settings->turboInitialRpm;
            turboMaximumRpm = settings->turboMaximumRpm;
            turboMinimumRpm = settings->turboMinimumRpm;
            turboReferenceRpm = settings->turboReferenceRpm;
            secondaryTurboMaximumRpm = settings->secondaryTurboMaximumRpm;
            secondaryTurboMinimumRpm = settings->secondaryTurboMinimumRpm;
        } else {
            turboRpm = rpm;
            turboReferenceRpm = static_cast<int>(static_cast<float>(maximumRpm) * 0.3f);
            turboMaximumRpm = static_cast<int>(static_cast<float>(maximumRpm) * 0.6f);
            turboMinimumRpm = static_cast<int>(static_cast<float>(maximumRpm) * 0.08f);
            secondaryTurboMaximumRpm = maximumRpm;
            secondaryTurboMinimumRpm = 0;
        }
        turboSoundId = settings->turboSoundId;
        turboChannel = -1;
        turboPitchMix = 1.0f - settings->turboBasePitch;
        turboGain = settings->turboGain;
        secondaryTurboSoundId = settings->secondaryTurboSoundId;
        secondaryTurboChannel = -1;
        secondaryTurboGain = settings->secondaryTurboGain;

        auxiliaryTurboCount = settings->auxiliaryTurboCount;
        auxiliaryTurboIds = new (source, 647, 2) int[auxiliaryTurboCount];
        auxiliaryTurboChannels = new (source, 648, 2) int[auxiliaryTurboCount];
        for (int i = 0; i < auxiliaryTurboCount; ++i) {
            auxiliaryTurboIds[i] = settings->auxiliaryTurboIds[i];
            auxiliaryTurboChannels[i] = -1;
        }

        const int rpmCount = auxiliaryTurboCount + 1;
        auxiliaryTurboThresholds = new (source, 656, 2) int[rpmCount];
        useRpmCopyA = settings->useRpmCopyA;
        if (useRpmCopyA) {
            secondaryTurboRpm = settings->secondaryTurboInitialRpm;
            for (int i = 0; i < rpmCount; ++i)
                auxiliaryTurboThresholds[i] = settings->auxiliaryTurboThresholds[i];
        } else {
            secondaryTurboRpm = rpm;
            auxiliaryTurboThresholds[0] = 0;
            auxiliaryTurboThresholds[auxiliaryTurboCount] = maximumRpm;
            const int step = static_cast<int>(static_cast<float>(maximumRpm) / static_cast<float>(auxiliaryTurboCount));
            for (int i = auxiliaryTurboCount - 1; i != 0; --i)
                auxiliaryTurboThresholds[i] = auxiliaryTurboThresholds[i + 1] - step;
        }
        auxiliaryTurboGain = settings->auxiliaryTurboGain;
    }
    engineSoundsEnabled = true;
}
