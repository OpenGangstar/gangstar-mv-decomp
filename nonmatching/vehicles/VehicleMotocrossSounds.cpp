// Reconstructed from Miami retail assembly.
// NONMATCHING: Vehicle::InitMotocrossSounds 0x34a6f0; see VehicleMotocrossSounds.md. CarSoundSettings layout follows
// src/game/audio/CarSoundsInit.cpp; the filter fields sit at +0x2e8/+0x2ec.

void* CustomAlloc(unsigned int size, const char* file, int line, int category);
void operator delete(void* p);
inline void* operator new(unsigned int, void* where) { return where; }

struct CarSoundSettings
{
    CarSoundSettings();
    ~CarSoundSettings();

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

class CarSounds
{
public:
    void Init(CarSoundSettings* settings);
};

class Vehicle
{
public:
    void InitHeliSounds();
    void InitSpeedBoatSounds();
    void InitMotocrossSounds();
    void InitSwampBoatSounds();
    void InitBoatSounds();
    void InitMotocrossSounds();

    char m_pad0[0x194];
    int gear;                           // 0x194
    char m_pad198[0x1d0 - 0x198];
    CarSounds* m_carSounds;             // 0x1d0
    char m_pad1d4[0x1d8 - 0x1d4];
    int m_maxRpm;                       // 0x1d8
    char m_pad1dc[0x1e0 - 0x1dc];
    int m_rpm;                          // 0x1e0
    char m_pad1e4[0x1ec - 0x1e4];
    int m_idleRpm;                      // 0x1ec
    int m_x1f0;                         // 0x1f0
    char m_pad1f4[0x200 - 0x1f4];
    int m_load;                         // 0x200
    char m_pad204[0x20c - 0x204];
    float m_gearFloat;                  // 0x20c
};

void Vehicle::InitMotocrossSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 5355, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    m_load = 1;
    m_maxRpm = 13500;
    m_x1f0 = 10500;
    m_idleRpm = 3000;
    settings->maximumRpm = m_maxRpm;
    m_rpm = settings->initialRpm = m_idleRpm;
    settings->unknownGear16 = -1;
    settings->unknownGear20 = 1;
    settings->initialGear = gear;
    m_gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 2;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1614;
    settings->onEngineIds[1] = 1615;
    settings->onEngineReferenceRpm[0] = 3000;
    settings->onEngineReferenceRpm[1] = 8000;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 3300;
    settings->onEngineUpperRpm[0] = 12000;
    settings->onEngineUpperRpm[1] = 13500;

    settings->offEngineCount = 2;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1614;
    settings->offEngineIds[1] = 1615;
    settings->offEngineReferenceRpm[0] = 3000;
    settings->offEngineReferenceRpm[1] = 8000;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 3300;
    settings->offEngineUpperRpm[0] = 12000;
    settings->offEngineUpperRpm[1] = 13500;

    settings->rumbleEnabled = false;
    settings->startupEnabled = true;
    settings->startupSound = 1616;
    settings->startupGain = 100.0f;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    m_carSounds->Init(settings);
    delete settings;
}
