// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/CarSounds.cpp:33. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI views only. Miami's CarSounds layout differs from WCH:
// fades are owned objects and turbo arrays live past offset 550. Field
// names follow WCH where the access pattern agrees; others are provisional.

extern "C" float cosf(float);
extern "C" float sqrtf(float);

template<class T>
inline void SafeDeleteArray(T*& pointer)
{
    if (pointer)
        delete[] pointer;
    pointer = 0;
}

class SoundFade {
public:
    ~SoundFade();
};

struct CarSoundParameters {
    CarSoundParameters();
};

struct CarSoundSettings {
    CarSoundSettings();
    ~CarSoundSettings();
    unsigned char unobserved0[24];
    int* onEngineIds; // 24
    unsigned char unobserved28[704];
    int* auxiliaryTurboIds; // 732
    int* auxiliaryTurboThresholds; // 736
};

struct TurboSoundSettings {
    TurboSoundSettings();
    ~TurboSoundSettings();
    unsigned char unobserved0[60];
    int* auxiliaryTurboIds; // 60
    int* auxiliaryTurboThresholds; // 64
};

class CarSounds {
public:
    CarSounds();
    ~CarSounds();
    void RemoveTurboSounds(TurboSoundSettings* settings);

private:
    int FilterRPMValues(int value);
    float InterpolateLinear(int minimum, int maximum, int value, float lowerGain, float upperGain);
    float InterpolateFlatEnded(int begin, int end, int value, float from, float to);
    void SetRPMFilterCoefficients(float frequency);
    void StopAllSounds();

    int soundMode; // 0
    bool engineSoundsEnabled; // 4
    unsigned char unobserved5[55];
    float filteredRpm; // 60
    float rpmInputCoefficient; // 64
    float rpmFeedbackCoefficient; // 68
    unsigned char unobserved72[168];
    SoundFade* onFade; // 240
    unsigned char unobserved244[172];
    SoundFade* offFade; // 416
    unsigned char unobserved420[68];
    bool turboEnabled; // 488
    unsigned char unobserved489[67];
    int* auxiliaryTurboIds; // 556
    int* auxiliaryTurboChannels; // 560
    int* turboArray564; // 564
};

CarSoundParameters::CarSoundParameters()
{
}

CarSoundSettings::CarSoundSettings()
{
    auxiliaryTurboIds = 0;
    auxiliaryTurboThresholds = 0;
    onEngineIds = 0;
}

TurboSoundSettings::TurboSoundSettings()
{
    auxiliaryTurboIds = 0;
    auxiliaryTurboThresholds = 0;
}

CarSounds::CarSounds()
{
    auxiliaryTurboIds = 0;
    auxiliaryTurboChannels = 0;
    engineSoundsEnabled = false;
    soundMode = 0;
    turboArray564 = 0;
}

int CarSounds::FilterRPMValues(int value)
{
    filteredRpm = static_cast<float>(value) * rpmInputCoefficient
        - rpmFeedbackCoefficient * filteredRpm;
    return static_cast<int>(filteredRpm);
}

void CarSounds::RemoveTurboSounds(TurboSoundSettings*)
{
    turboEnabled = false;
}

float CarSounds::InterpolateLinear(int minimum, int maximum, int value, float lowerGain, float upperGain)
{
    return static_cast<float>(value - minimum) *
        ((upperGain - lowerGain) / static_cast<float>(maximum - minimum)) + lowerGain;
}

float CarSounds::InterpolateFlatEnded(int begin, int end, int value, float from, float to)
{
    if (to != from) {
        const float ratio = static_cast<float>(value - begin) / static_cast<float>(end - begin);
        const float c = cosf(ratio * 3.14159265358979323846f);
        from += (to - from) * ((1.0f - c) * 0.5f);
    }
    return from;
}

void CarSounds::SetRPMFilterCoefficients(float frequency)
{
    const float factor = 2.0f - cosf(frequency * 3.14159265358979323846f);
    rpmFeedbackCoefficient = sqrtf(factor * factor - 1.0f) - factor;
    rpmInputCoefficient = rpmFeedbackCoefficient + 1.0f;
    filteredRpm = 0.0f;
}

CarSoundSettings::~CarSoundSettings()
{
    if (auxiliaryTurboIds) {
        delete[] auxiliaryTurboIds;
        auxiliaryTurboIds = 0;
    }
    if (auxiliaryTurboThresholds) {
        delete[] auxiliaryTurboThresholds;
        auxiliaryTurboThresholds = 0;
    }
}

TurboSoundSettings::~TurboSoundSettings()
{
    if (auxiliaryTurboIds) {
        delete[] auxiliaryTurboIds;
        auxiliaryTurboIds = 0;
    }
    if (auxiliaryTurboThresholds) {
        delete[] auxiliaryTurboThresholds;
        auxiliaryTurboThresholds = 0;
    }
}

CarSounds::~CarSounds()
{
    StopAllSounds();
    if (engineSoundsEnabled) {
        delete onFade;
        delete offFade;
    }
    if (turboEnabled) {
        SafeDeleteArray(auxiliaryTurboIds);
        SafeDeleteArray(auxiliaryTurboChannels);
        SafeDeleteArray(turboArray564);
    }
}
