// Miami CarSounds::Update adaptation of pinned WCH game source.
// MIT reference notice retained at src/game/world/WCH-LICENSE.txt.
// Partial consumed storage views only; complete object sizes remain unknown.
class SoundFade {
public:
    int GetState();
    void StartFade(int);
    void Update();
};
struct CarSoundParameters {
    int mode;
    bool trigger;
    unsigned char unobserved5[3];
    int rpm;
    int load;
    unsigned int gear;
    float scale;
    int rpmCopyA;
    int rpmCopyB;
};
class CarSounds {
public:
    void Update(CarSoundParameters*);
private:
    void UpdateStartupSound();
    void UpdateClutchSound();
    int FilterRPMValues(int);
    void StopAllSounds();
    void UpdateOffEngineSounds();
    void UpdateOnEngineSounds();
    void UpdateRumbleSound();
    void UpdateTurboSounds();
    int soundMode;
    bool engineSoundsEnabled;
    unsigned char unobserved5[3];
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
    unsigned char unobserved54[2];
    float filterFrequency;
    float filteredRpm;
    float rpmInputCoefficient;
    float rpmFeedbackCoefficient;
    // Native Init writes channel-array storage across these observed intervals.
    // Their internal decomposition is not reconstructed here.
    unsigned char unobserved72[168];
    SoundFade* onFade; // 240
    unsigned char unobserved244[172];
    SoundFade* offFade; // 416
    int offEngineActive;
    bool rumbleEnabled; // 424
    unsigned char unobserved425[31];
    bool startupEnabled; // 456
    bool startupTriggered; // 457
    unsigned char unobserved458[14];
    bool clutchEnabled; // 472
    unsigned char unobserved473[15];
    bool turboEnabled; // 488
    bool useRpmCopyB; // 489
    unsigned char unobserved490[2];
    int turboRpm; // 492
    bool useRpmCopyA; // 496
    unsigned char unobserved497[3];
    int secondaryTurboRpm; // 500
};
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
