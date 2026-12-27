// CarSounds.cpp: one source for the retail translation unit CarSounds.cpp (STT_FILE #16564),
// verified in got-tools per-TU mode (miami_tu_v1). It merges the bodies of the former
// per-function units (AudioStubs.cpp, AudioTrivialMembers.cpp, CarSoundCallbacks.cpp,
// CarSoundCallbacksConstructor.cpp, the old CarSounds.cpp stubs, CarSoundsCallbacks.cpp,
// CarSoundsClutch.cpp, CarSoundsFadeSetup.cpp, CarSoundsInit.cpp, CarSoundsMembers.cpp,
// CarSoundsStartup.cpp, CarSoundsUpdate.cpp, SoundFadeInitGains.cpp,
// SoundFadeConstructors.cpp and SoundFade.cpp) on one class view. Functions appear in
// retail address order.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/CarSounds.cpp and CarSoundCallbacks.h, where an operation matches;
// the WCH MIT notice is retained at src/game/world/WCH-LICENSE.txt. Miami's CarSounds
// layout differs from WCH: the fades are owned objects and the turbo arrays live past
// offset 550. Other bodies follow the Miami listing alone.
//
// StopAllSounds, UpdateTurboSounds and AddTurboSounds are folded in from the legacy-b
// pool worker. CarSounds::UnregisterCallbacks and SoundFade::Clean were retired into this unit
// from their closed profiles (car-sounds-unregister, soundfade-clean).
//
// Offsets are those of the retail loads and stores; gaps are unobserved padding.
// Only consumed members are declared; no complete object size is claimed.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

extern "C" float sinf(float value);
extern "C" float cosf(float value);
extern "C" float sqrtf(float value);

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

inline void* operator new[](unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

template<class T>
inline void SafeDeleteArray(T*& pointer)
{
    if (pointer)
        delete[] pointer;
    pointer = 0;
}

// --- Callback defaults --------------------------------------------------------------
// Return types follow the reference callback declarations and remain provisional for
// Miami; these bodies do not consume their arguments.
bool IsSoundPlayingStub(int, int);
int PlayStub(int, bool, float, float);
void StopStub(int, int);
void SetPitchStub(int, int, float);
void SetVolumeStub(int, int, float);

// Miami establishes five consecutive pointer words. The callback signatures remain
// inferred from the WCH declaration and Miami callback symbols.
struct CarSoundCallbacks {
    bool (*isSoundPlaying)(int, int);           // +0
    int (*play)(int, bool, float, float);       // +4
    void (*stop)(int, int);                     // +8
    void (*setPitch)(int, int, float);          // +12
    void (*setVolume)(int, int, float);         // +16

    CarSoundCallbacks();
    ~CarSoundCallbacks();
    CarSoundCallbacks& operator=(const CarSoundCallbacks&);
};

// --- Parameters and settings --------------------------------------------------------
struct CarSoundParameters {
    CarSoundParameters();
    ~CarSoundParameters();

    int mode;                       // +0
    bool trigger;                   // +4
    unsigned char unobserved5[3];
    int rpm;                        // +8
    int load;                       // +12
    unsigned int gear;              // +16
    float scale;                    // +20
    int rpmCopyA;                   // +24
    int rpmCopyB;                   // +28
};

// Eight elements per engine region are inferred from the 32-byte spacing.
struct CarSoundSettings {
    CarSoundSettings();
    ~CarSoundSettings();

    int maximumRpm;                 // +0
    int initialRpm;
    int initialLoad;
    unsigned int initialGear;
    unsigned int unknownGear16;
    unsigned int unknownGear20;
    int* pointer24;                 // +24: cleared by the constructor
    unsigned char unobserved28[320];

    int onEngineCount;              // +348
    int onEngineIds[8];
    float onEngineGain;
    int onEngineReferenceRpm[8];
    int onEngineLowerRpm[8];
    int onEngineUpperRpm[8];

    int offEngineCount;             // +484
    int offEngineIds[8];
    float offEngineGain;
    int offEngineReferenceRpm[8];
    int offEngineLowerRpm[8];
    int offEngineUpperRpm[8];

    bool rumbleEnabled;             // +620
    bool rumbleOffThrottleOnly;
    bool rumbleVariablePitch;
    unsigned char unobserved623;
    int rumbleSoundId;
    float rumbleVolume;
    int rumbleReferenceRpm;
    int rumbleRampEndRpm;
    int rumbleMinimumRpm;
    int rumbleMaximumRpm;

    bool startupEnabled;            // +648
    unsigned char unobserved649[3];
    int startupSound;
    float startupGain;

    bool clutchEnabled;             // +660
    unsigned char unobserved661[3];
    int clutchSoundId;
    float clutchVolume;

    bool turboEnabled;              // +672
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
    int auxiliaryTurboCount;        // +728
    int* auxiliaryTurboIds;         // +732
    int* auxiliaryTurboThresholds;  // +736
    float auxiliaryTurboGain;
    bool filterRpm;                 // +744
    unsigned char unobserved745[3];
    float filterFrequency;          // +748
};

struct TurboSoundSettings {
    TurboSoundSettings();
    ~TurboSoundSettings();

    bool customPrimaryRpm;
    unsigned char unknown1[3];
    int primaryRpm;
    bool customSecondaryRpm;
    unsigned char unknown9[3];
    int secondaryRpm;
    int primarySoundId;
    float blend;
    int primaryRpm236;
    float primaryGain;
    int primaryRpm244;
    int primaryRpm248;
    int secondarySoundId;
    float secondaryGain;
    int primaryRpm264;
    int primaryRpm268;
    int auxiliaryCount;
    int* auxiliaryTurboIds;         // +60
    int* auxiliaryTurboThresholds;  // +64
    float auxiliaryTurboGain;
};

// --- SoundFade ----------------------------------------------------------------------
class SoundFade {
public:
    SoundFade();
    ~SoundFade();

    int GetNbRemainingFades();
    int GetState();
    float GetVolume();
    void StartFade(int type);
    void Update();
    static void Clean();
    static void InitFadeGains(int frames);

    static int s_nbFadeFrames;
    static float* s_fadeGains;

    float gain;                     // +0
    int counter;                    // +4: remaining frames
    int state;                      // +8: 1 fade in, 2 fade out
};

// --- CarSounds ----------------------------------------------------------------------
class CarSounds {
public:
    CarSounds();
    ~CarSounds();

    int FilterRPMValues(int value);
    static void RegisterCallbacks(const CarSoundCallbacks& callbacks);
    static void UnregisterCallbacks();
    void AddTurboSounds(TurboSoundSettings* settings);
    void RemoveTurboSounds(TurboSoundSettings* settings);
    float InterpolateLinear(int minimum, int maximum, int value, float lowerGain, float upperGain);
    void StopAllSounds();
    void UpdateClutchSound();
    void UpdateOffEngineSounds();
    void UpdateOnEngineSounds();
    void UpdateRumbleSound();
    void UpdateStartupSound();
    float InterpolateFlatEnded(int begin, int end, int value, float from, float to);
    void UpdateTurboSounds();
    void Update(CarSoundParameters* parameters);
    void SetRPMFilterCoefficients(float frequency);
    static void Clean();
    static void InitOnOffCrossFadeGains(int duration);
    void Init(CarSoundSettings* settings);

    static CarSoundCallbacks s_SoundCallbacks;
    static bool s_onOffFadingInitialized;
    static int s_onOffCrossFadeDuration;

    int soundMode;                  // +0
    bool engineSoundsEnabled;       // +4
    unsigned char unknown5[3];
    int load;                       // +8
    int previousLoad;               // +12
    int rpmMargin;                  // +16
    float masterVolume;             // +20
    int maximumRpm;                 // +24
    int rpm;                        // +28
    int unknown32;                  // +32
    unsigned int soundGear;         // +36
    unsigned int previousGear;      // +40
    unsigned int unknownGear44;     // +44
    unsigned int unknownGear48;     // +48
    bool clutchTriggered;           // +52
    bool filterRpm;                 // +53
    unsigned char unknown54[2];
    float filterFrequency;          // +56
    float filteredRpm;              // +60
    float rpmInputCoefficient;      // +64
    float rpmFeedbackCoefficient;   // +68

    int onEngineCount;              // +72
    int onEngineIds[8];
    int onEngineChannels[8];
    float onEngineGain;
    int onEngineReferenceRpm[8];
    int onEngineLowerRpm[8];
    int onEngineUpperRpm[8];
    SoundFade* onFade;              // +240
    int onEngineActive;

    int offEngineCount;             // +248
    int offEngineIds[8];
    int offEngineChannels[8];
    float offEngineGain;
    int offEngineReferenceRpm[8];
    int offEngineLowerRpm[8];
    int offEngineUpperRpm[8];
    SoundFade* offFade;             // +416
    int offEngineActive;            // +420

    bool rumbleEnabled;             // +424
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

    bool startupEnabled;            // +456
    bool startupTriggered;          // +457
    unsigned char unobserved458[2];
    int startupSound;               // +460
    int startupChannel;             // +464
    float startupGain;              // +468

    bool clutchEnabled;             // +472
    unsigned char unobserved473[3];
    int clutchSoundId;              // +476
    int clutchChannel;              // +480
    float clutchVolume;             // +484

    bool turboEnabled;              // +488
    bool useRpmCopyB;               // +489
    unsigned char unobserved490[2];
    int turboRpm;                   // +492
    bool useRpmCopyA;               // +496
    unsigned char unobserved497[3];
    int secondaryTurboRpm;          // +500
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
    int auxiliaryTurboCount;        // +552
    int* auxiliaryTurboIds;         // +556
    int* auxiliaryTurboChannels;    // +560
    int* auxiliaryTurboThresholds;  // +564
    float auxiliaryTurboGain;
};

typedef char CarSoundsLayout[__builtin_offsetof(CarSounds, auxiliaryTurboThresholds) == 564 ? 1 : -1];
typedef char CarSoundSettingsLayout[__builtin_offsetof(CarSoundSettings, filterFrequency) == 748 ? 1 : -1];

// --- Definitions, in retail address order -------------------------------------------

CarSoundParameters::CarSoundParameters()
{
}

CarSoundParameters::~CarSoundParameters()
{
}

CarSoundSettings::CarSoundSettings()
{
    auxiliaryTurboIds = 0;
    auxiliaryTurboThresholds = 0;
    pointer24 = 0;
}

TurboSoundSettings::TurboSoundSettings()
{
    auxiliaryTurboIds = 0;
    auxiliaryTurboThresholds = 0;
}

bool IsSoundPlayingStub(int, int)
{
    return false;
}

int PlayStub(int, bool, float, float)
{
    return -1;
}

void StopStub(int, int)
{
}

void SetPitchStub(int, int, float)
{
}

void SetVolumeStub(int, int, float)
{
}

CarSoundCallbacks::CarSoundCallbacks()
    : isSoundPlaying(IsSoundPlayingStub), play(PlayStub), stop(StopStub),
      setPitch(SetPitchStub), setVolume(SetVolumeStub)
{
}

CarSoundCallbacks::~CarSoundCallbacks()
{
}

CarSoundCallbacks& CarSoundCallbacks::operator=(const CarSoundCallbacks& other)
{
    isSoundPlaying = other.isSoundPlaying;
    play = other.play;
    stop = other.stop;
    setPitch = other.setPitch;
    setVolume = other.setVolume;
    return *this;
}

SoundFade::SoundFade()
{
    state = 0;
    counter = 0;
}

SoundFade::~SoundFade()
{
}

int SoundFade::GetNbRemainingFades()
{
    return counter;
}

int SoundFade::GetState()
{
    return state;
}

float SoundFade::GetVolume()
{
    return gain;
}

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

CarSounds::CarSounds()
{
    auxiliaryTurboIds = 0;
    auxiliaryTurboChannels = 0;
    engineSoundsEnabled = false;
    soundMode = 0;
    auxiliaryTurboThresholds = 0;
}

int CarSounds::FilterRPMValues(int value)
{
    filteredRpm = static_cast<float>(value) * rpmInputCoefficient
        - rpmFeedbackCoefficient * filteredRpm;
    return static_cast<int>(filteredRpm);
}

void CarSounds::RegisterCallbacks(const CarSoundCallbacks& callbacks)
{
    s_SoundCallbacks = callbacks;
}

void CarSounds::UnregisterCallbacks()
{
    CarSoundCallbacks callbacks;
    s_SoundCallbacks = callbacks;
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

void CarSounds::StopAllSounds()
{
    if (engineSoundsEnabled) {
        for (int i = 0; i < onEngineCount; ++i) {
            if (onEngineChannels[i] >= 0) {
                s_SoundCallbacks.stop(onEngineIds[i], onEngineChannels[i]);
                onEngineChannels[i] = -1;
            }
        }
        for (int i = 0; i < offEngineCount; ++i) {
            if (offEngineChannels[i] >= 0) {
                s_SoundCallbacks.stop(offEngineIds[i], offEngineChannels[i]);
                offEngineChannels[i] = -1;
            }
        }
    }
    if (startupEnabled && startupChannel >= 0) {
        s_SoundCallbacks.stop(startupSound, startupChannel);
        startupChannel = -1;
    }
    if (rumbleEnabled && rumbleChannel >= 0) {
        s_SoundCallbacks.stop(rumbleSoundId, rumbleChannel);
        rumbleChannel = -1;
    }
    if (clutchEnabled && clutchChannel >= 0) {
        s_SoundCallbacks.stop(clutchSoundId, clutchChannel);
        clutchChannel = -1;
    }
    if (turboEnabled) {
        if (turboChannel >= 0) {
            s_SoundCallbacks.stop(turboSoundId, turboChannel);
            turboChannel = -1;
        }
        if (secondaryTurboChannel >= 0) {
            s_SoundCallbacks.stop(secondaryTurboSoundId, secondaryTurboChannel);
            secondaryTurboChannel = -1;
        }
        for (int i = 0; i < auxiliaryTurboCount; ++i) {
            if (auxiliaryTurboChannels[i] >= 0) {
                s_SoundCallbacks.stop(auxiliaryTurboIds[i], auxiliaryTurboChannels[i]);
                auxiliaryTurboChannels[i] = -1;
            }
        }
    }
}

void CarSounds::UpdateClutchSound()
{
    if (clutchTriggered)
        clutchChannel = s_SoundCallbacks.play(clutchSoundId, false, masterVolume * clutchVolume, 1.0f);
}

void CarSounds::UpdateOffEngineSounds()
{
    int i;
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
    int engineRpm;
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
        id = offEngineIds[i];
        channel = offEngineChannels[i];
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
            engineRpm = rpm;
        }
        if (!playing) {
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
            offEngineChannels[i] = s_SoundCallbacks.play(id, true, volume, pitch);
        } else {
            s_SoundCallbacks.setVolume(id, channel, volume);
            s_SoundCallbacks.setPitch(id, channel, pitch);
        }
        previousUpper = upper;
    }
}

void CarSounds::UpdateOnEngineSounds()
{
    int i;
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
        id = onEngineIds[i];
        channel = onEngineChannels[i];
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
        }
        if (!playing) {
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
        } else {
            s_SoundCallbacks.setVolume(id, channel, volume);
            s_SoundCallbacks.setPitch(id, channel, pitch);
        }
        previousUpper = upper;
    }
}

void CarSounds::UpdateRumbleSound()
{
    if ((!rumbleOffThrottleOnly || load <= 0) && rpm > rumbleMinimumRpm && rpm < rumbleMaximumRpm) {
        const float fullVolume = masterVolume * rumbleVolume;
        const float volume = rpm <= rumbleRampEndRpm
            ? InterpolateLinear(rumbleMinimumRpm, rumbleRampEndRpm, rpm, 0.0f, fullVolume)
            : fullVolume;

        float pitch = 1.0f;
        if (rumbleVariablePitch)
            pitch = static_cast<float>(rpm) / static_cast<float>(rumbleReferenceRpm);
        if (!s_SoundCallbacks.isSoundPlaying(rumbleSoundId, rumbleChannel)) {
            rumbleChannel = s_SoundCallbacks.play(rumbleSoundId, true, volume, pitch);
        } else {
            s_SoundCallbacks.setVolume(rumbleSoundId, rumbleChannel, volume);
            s_SoundCallbacks.setPitch(rumbleSoundId, rumbleChannel, pitch);
        }
    } else {
        s_SoundCallbacks.stop(rumbleSoundId, rumbleChannel);
        rumbleChannel = -1;
    }
}

void CarSounds::UpdateStartupSound()
{
    float gain = masterVolume * startupGain;
    if (!s_SoundCallbacks.isSoundPlaying(startupSound, startupChannel))
        startupChannel = s_SoundCallbacks.play(startupSound, false, gain, 1.0f);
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

void CarSounds::UpdateTurboSounds()
{
    const float primaryGain = masterVolume * turboGain;
    float volume;
    if (turboRpm > turboMaximumRpm)
        volume = primaryGain;
    else if (turboRpm > turboMinimumRpm)
        volume = InterpolateFlatEnded(turboMinimumRpm, turboMaximumRpm, turboRpm, 0.0f, primaryGain);
    else
        volume = 0.0f;
    const float ratio = static_cast<float>(turboRpm) / static_cast<float>(turboReferenceRpm);
    const float pitchOffset = (1.0f - ratio) * turboPitchMix;
    const float pitch = ratio + pitchOffset;
    if (!s_SoundCallbacks.isSoundPlaying(turboSoundId, turboChannel)) {
        turboChannel = s_SoundCallbacks.play(turboSoundId, true, volume, pitch);
    } else {
        s_SoundCallbacks.setVolume(turboSoundId, turboChannel, volume);
        s_SoundCallbacks.setPitch(turboSoundId, turboChannel, pitch);
    }

    const float secondaryGain = masterVolume * secondaryTurboGain;
    if (turboRpm > secondaryTurboMaximumRpm)
        volume = secondaryGain;
    else if (turboRpm > secondaryTurboMinimumRpm)
        volume = InterpolateFlatEnded(secondaryTurboMinimumRpm, secondaryTurboMaximumRpm, turboRpm, 0.0f, secondaryGain);
    else
        volume = 0.0f;
    if (!s_SoundCallbacks.isSoundPlaying(secondaryTurboSoundId, secondaryTurboChannel))
        secondaryTurboChannel = s_SoundCallbacks.play(secondaryTurboSoundId, true, volume, 1.0f);
    else
        s_SoundCallbacks.setVolume(secondaryTurboSoundId, secondaryTurboChannel, volume);

    if (clutchTriggered || (load == 0 && previousLoad != 0)) {
        int index = 1;
        int threshold = auxiliaryTurboThresholds[index];
        while (threshold < secondaryTurboRpm && index <= auxiliaryTurboCount) {
            ++index;
            threshold = auxiliaryTurboThresholds[index];
        }
        if (secondaryTurboRpm > auxiliaryTurboThresholds[0]
            && secondaryTurboRpm < auxiliaryTurboThresholds[auxiliaryTurboCount]) {
            const int id = auxiliaryTurboIds[index - 1];
            const float volumeScale = masterVolume;
            const float gain = auxiliaryTurboGain;
            if (!s_SoundCallbacks.isSoundPlaying(id, auxiliaryTurboChannels[index - 1]))
                auxiliaryTurboChannels[index - 1] = s_SoundCallbacks.play(id, false, volumeScale * gain, 1.0f);
        }
    }
}

void CarSounds::Update(CarSoundParameters* parameters)
{
    soundMode = parameters->mode;
    if (soundMode == 1) {
        masterVolume = parameters->scale;
        startupTriggered = parameters->trigger;
        if (startupEnabled && startupTriggered)
            UpdateStartupSound();
        const unsigned int gear = parameters->gear;
        clutchTriggered = false;
        soundGear = gear;
        if (soundGear != previousGear && soundGear != unknownGear44 && soundGear != unknownGear48 &&
            previousGear != unknownGear44 && previousGear != unknownGear48)
            clutchTriggered = true;
        rpm = parameters->rpm;
        if (rpm < 0)
            rpm = 0;
        else if (rpm > maximumRpm)
            rpm = maximumRpm;
        if (filterRpm)
            rpm = FilterRPMValues(rpm);
        if (useRpmCopyB)
            turboRpm = parameters->rpmCopyB;
        else
            turboRpm = rpm;
        if (useRpmCopyA)
            secondaryTurboRpm = parameters->rpmCopyA;
        else
            secondaryTurboRpm = rpm;
        load = parameters->load;
        const int offFadeState = offFade->GetState();
        const int onFadeState = onFade->GetState();
        if (previousLoad == 0 && load > 0) {
            if (offFadeState == 0)
                offFade->StartFade(2);
            if (onFadeState == 0)
                onFade->StartFade(1);
        } else if (previousLoad > 0 && load == 0) {
            if (offFadeState == 0)
                offFade->StartFade(1);
            if (onFadeState == 0)
                onFade->StartFade(2);
        } else {
            offFade->Update();
            onFade->Update();
        }
        UpdateOffEngineSounds();
        UpdateOnEngineSounds();
        if (rumbleEnabled)
            UpdateRumbleSound();
        if (clutchEnabled)
            UpdateClutchSound();
        turboRpm = parameters->rpmCopyB;
        if (turboEnabled)
            UpdateTurboSounds();
        previousLoad = load;
        previousGear = parameters->gear;
    } else if (soundMode == 2) {
        StopAllSounds();
        soundMode = 0;
    }
}

void CarSounds::SetRPMFilterCoefficients(float frequency)
{
    const float factor = 2.0f - cosf(frequency * 3.14159265358979323846f);
    rpmFeedbackCoefficient = sqrtf(factor * factor - 1.0f) - factor;
    rpmInputCoefficient = rpmFeedbackCoefficient + 1.0f;
    filteredRpm = 0.0f;
}

void CarSounds::AddTurboSounds(TurboSoundSettings* settings)
{
    const char* const source =
        "..\\..\\..\\project_vs2008/..\\sources\\IO\\Audio\\CarSounds.cpp";

    if (!engineSoundsEnabled)
        return;

    turboEnabled = true;
    useRpmCopyB = settings->customPrimaryRpm;
    if (useRpmCopyB) {
        turboRpm = settings->primaryRpm;
        turboMaximumRpm = settings->primaryRpm244;
        turboMinimumRpm = settings->primaryRpm248;
        turboReferenceRpm = settings->primaryRpm236;
        secondaryTurboMaximumRpm = settings->primaryRpm264;
        secondaryTurboMinimumRpm = settings->primaryRpm268;
    } else {
        turboRpm = rpm;
        turboReferenceRpm = static_cast<int>(static_cast<float>(maximumRpm) * 0.3f);
        turboMaximumRpm = static_cast<int>(static_cast<float>(maximumRpm) * 0.6f);
        turboMinimumRpm = static_cast<int>(static_cast<float>(maximumRpm) * 0.08f);
        secondaryTurboMaximumRpm = maximumRpm;
        secondaryTurboMinimumRpm = 0;
    }
    turboSoundId = settings->primarySoundId;
    turboChannel = -1;
    turboPitchMix = 1.0f - settings->blend;
    turboGain = settings->primaryGain;
    secondaryTurboSoundId = settings->secondarySoundId;
    secondaryTurboChannel = -1;
    secondaryTurboGain = settings->secondaryGain;

    auxiliaryTurboCount = settings->auxiliaryCount;
    auxiliaryTurboIds = new (source, 436, 2) int[auxiliaryTurboCount];
    auxiliaryTurboChannels = new (source, 437, 2) int[auxiliaryTurboCount];
    for (int i = 0; i < auxiliaryTurboCount; ++i) {
        auxiliaryTurboIds[i] = settings->auxiliaryTurboIds[i];
        auxiliaryTurboChannels[i] = -1;
    }

    const int rpmCount = auxiliaryTurboCount + 1;
    auxiliaryTurboThresholds = new (source, 445, 2) int[rpmCount];
    useRpmCopyA = settings->customSecondaryRpm;
    if (useRpmCopyA) {
        secondaryTurboRpm = settings->secondaryRpm;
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

void SoundFade::Clean()
{
    delete[] s_fadeGains;
    s_fadeGains = 0;
}

void CarSounds::Clean()
{
    s_onOffFadingInitialized = false;
    SoundFade::Clean();
    UnregisterCallbacks();
}

// Builds the sine fade-in curve shared by all fades.
void SoundFade::InitFadeGains(int frames)
{
    s_nbFadeFrames = frames;
    int count = frames + 2;
    float step = 3.14159274f / (float)(frames + 1);
    s_fadeGains = new ("..\\..\\..\\project_vs2008/..\\sources\\IO\\Audio\\CarSounds.cpp", 263, 2) float[count];

    float angle = -1.57079637f;
    for (int i = 0; i < count; ++i) {
        s_fadeGains[i] = (sinf(angle) + 1.0f) * 0.5f;
        angle += step;
    }
}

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
        SafeDeleteArray(auxiliaryTurboThresholds);
    }
}

CarSoundCallbacks CarSounds::s_SoundCallbacks;

float* SoundFade::s_fadeGains = 0;
int SoundFade::s_nbFadeFrames = 0;
bool CarSounds::s_onOffFadingInitialized = false;
int CarSounds::s_onOffCrossFadeDuration = 4;
