// Reconstructed from Miami retail assembly. CarSoundSettings layout follows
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
    void InitV12LamborghiniSounds();
    void InitRUFSounds();
    void InitF450Sounds();
    void InitV8Z06Sounds();
    void InitSuperbikeSounds();
    void InitV6TurboSounds();
    void Init4CylNaSounds();
    void InitV6naSounds();
    void InitSwampBoatSounds();
    void InitBoatSounds();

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

void Vehicle::InitHeliSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 5120, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    m_load = 0;
    m_idleRpm = 2500;
    m_maxRpm = 6000;
    m_x1f0 = 3500;
    settings->maximumRpm = m_maxRpm;
    m_rpm = settings->initialRpm = m_idleRpm;
    settings->unknownGear16 = -1;
    settings->unknownGear20 = 1;
    settings->initialGear = gear;
    m_gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 1;
    settings->onEngineGain = 0.0f;
    settings->onEngineIds[0] = 1734;
    settings->onEngineReferenceRpm[0] = 3000;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineUpperRpm[0] = m_maxRpm;

    settings->offEngineCount = 1;
    settings->offEngineGain = 0.0f;
    settings->offEngineIds[0] = 1734;
    settings->offEngineReferenceRpm[0] = 3000;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineUpperRpm[0] = m_maxRpm;

    settings->rumbleEnabled = false;
    settings->startupEnabled = false;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    m_carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitSpeedBoatSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 4914, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    m_load = 0;
    m_idleRpm = 400;
    m_maxRpm = 2000;
    m_x1f0 = 1600;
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
    settings->onEngineIds[0] = 1635;
    settings->onEngineIds[1] = 1640;
    settings->onEngineReferenceRpm[0] = 700;
    settings->onEngineReferenceRpm[1] = 1200;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 400;
    settings->onEngineUpperRpm[0] = 1000;
    settings->onEngineUpperRpm[1] = m_maxRpm;

    settings->offEngineCount = 2;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1635;
    settings->offEngineIds[1] = 1640;
    settings->offEngineReferenceRpm[0] = 700;
    settings->offEngineReferenceRpm[1] = 1200;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 400;
    settings->offEngineUpperRpm[0] = 1000;
    settings->offEngineUpperRpm[1] = m_maxRpm;

    settings->rumbleEnabled = false;
    settings->startupEnabled = false;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    m_carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitBoatSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 4808, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    m_load = 0;
    m_idleRpm = 400;
    m_maxRpm = 2000;
    m_x1f0 = 1600;
    settings->maximumRpm = m_maxRpm;
    m_rpm = settings->initialRpm = m_idleRpm;
    settings->unknownGear16 = -1;
    settings->unknownGear20 = 1;
    settings->initialGear = gear;
    m_gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 3;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1635;
    settings->onEngineIds[1] = 1636;
    settings->onEngineIds[2] = 1637;
    settings->onEngineReferenceRpm[0] = 700;
    settings->onEngineReferenceRpm[1] = 1500;
    settings->onEngineReferenceRpm[2] = 1650;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 400;
    settings->onEngineLowerRpm[2] = 1600;
    settings->onEngineUpperRpm[0] = 1000;
    settings->onEngineUpperRpm[1] = 1980;
    settings->onEngineUpperRpm[2] = m_maxRpm;

    settings->offEngineCount = 3;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1635;
    settings->offEngineIds[1] = 1636;
    settings->offEngineIds[2] = 1637;
    settings->offEngineReferenceRpm[0] = 700;
    settings->offEngineReferenceRpm[1] = 1500;
    settings->offEngineReferenceRpm[2] = 1650;
    settings->offEngineLowerRpm[0] = 400;
    settings->offEngineLowerRpm[1] = 400;
    settings->offEngineLowerRpm[2] = 1600;
    settings->offEngineUpperRpm[0] = 1000;
    settings->offEngineUpperRpm[1] = 1980;
    settings->offEngineUpperRpm[2] = m_maxRpm;

    settings->rumbleEnabled = false;
    settings->startupEnabled = false;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    m_carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitSwampBoatSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 5012, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    m_load = 0;
    m_idleRpm = 500;
    m_maxRpm = 3000;
    m_x1f0 = 3000;
    settings->maximumRpm = m_maxRpm;
    m_rpm = settings->initialRpm = m_idleRpm;
    settings->unknownGear16 = -1;
    settings->unknownGear20 = 1;
    settings->initialGear = gear;
    m_gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 3;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1632;
    settings->onEngineIds[1] = 1633;
    settings->onEngineIds[2] = 1631;
    settings->onEngineReferenceRpm[0] = 700;
    settings->onEngineReferenceRpm[1] = 1200;
    settings->onEngineReferenceRpm[2] = 1500;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 800;
    settings->onEngineLowerRpm[2] = 1500;
    settings->onEngineUpperRpm[0] = 1200;
    settings->onEngineUpperRpm[1] = 2200;
    settings->onEngineUpperRpm[2] = m_maxRpm;

    settings->offEngineCount = 3;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1632;
    settings->offEngineIds[1] = 1633;
    settings->offEngineIds[2] = 1631;
    settings->offEngineReferenceRpm[0] = 700;
    settings->offEngineReferenceRpm[1] = 1200;
    settings->offEngineReferenceRpm[2] = 1500;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 800;
    settings->offEngineLowerRpm[2] = 1500;
    settings->offEngineUpperRpm[0] = 1200;
    settings->offEngineUpperRpm[1] = 2200;
    settings->offEngineUpperRpm[2] = m_maxRpm;

    settings->rumbleEnabled = false;
    settings->startupEnabled = true;
    settings->startupSound = 1634;
    settings->startupGain = 100.0f;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    m_carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitV6naSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 5610, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    m_load = 0;
    m_idleRpm = 1000;
    m_maxRpm = 5000;
    m_x1f0 = 4000;
    settings->maximumRpm = m_maxRpm;
    m_rpm = settings->initialRpm = m_idleRpm;
    settings->unknownGear16 = -1;
    settings->unknownGear20 = 1;
    settings->initialGear = gear;
    m_gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 4;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1701;
    settings->onEngineIds[1] = 1704;
    settings->onEngineIds[2] = 1702;
    settings->onEngineIds[3] = 1703;
    settings->onEngineReferenceRpm[0] = 1070;
    settings->onEngineReferenceRpm[1] = 2000;
    settings->onEngineReferenceRpm[2] = 3000;
    settings->onEngineReferenceRpm[3] = 4500;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 1566;
    settings->onEngineLowerRpm[2] = 2777;
    settings->onEngineLowerRpm[3] = 4080;
    settings->onEngineUpperRpm[0] = 2226;
    settings->onEngineUpperRpm[1] = 3352;
    settings->onEngineUpperRpm[2] = 4813;
    settings->onEngineUpperRpm[3] = m_maxRpm;

    settings->offEngineCount = 4;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1693;
    settings->offEngineIds[1] = 1699;
    settings->offEngineIds[2] = 1696;
    settings->offEngineIds[3] = 1697;
    settings->offEngineReferenceRpm[0] = 900;
    settings->offEngineReferenceRpm[1] = 2400;
    settings->offEngineReferenceRpm[2] = 3000;
    settings->offEngineReferenceRpm[3] = 4500;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 1144;
    settings->offEngineLowerRpm[2] = 2385;
    settings->offEngineLowerRpm[3] = 3407;
    settings->offEngineUpperRpm[0] = 1633;
    settings->offEngineUpperRpm[1] = 2954;
    settings->offEngineUpperRpm[2] = 4116;
    settings->offEngineUpperRpm[3] = m_maxRpm;

    settings->rumbleEnabled = false;
    settings->startupEnabled = true;
    settings->startupSound = 1705;
    settings->startupGain = 100.0f;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    m_carSounds->Init(settings);
    delete settings;
}

void Vehicle::Init4CylNaSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 4536, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    m_load = 0;
    m_idleRpm = 1000;
    m_maxRpm = 4000;
    m_x1f0 = 3000;
    settings->maximumRpm = m_maxRpm;
    m_rpm = settings->initialRpm = m_idleRpm;
    settings->unknownGear20 = 1;
    settings->unknownGear16 = -1;
    settings->initialGear = gear;
    m_gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 6;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1648;
    settings->onEngineIds[1] = 1651;
    settings->onEngineIds[2] = 1649;
    settings->onEngineIds[3] = 1650;
    settings->onEngineIds[4] = 1647;
    settings->onEngineIds[5] = 1642;
    settings->onEngineReferenceRpm[0] = 2000;
    settings->onEngineReferenceRpm[1] = 3000;
    settings->onEngineReferenceRpm[2] = 4500;
    settings->onEngineReferenceRpm[3] = 6500;
    settings->onEngineReferenceRpm[4] = 8018;
    settings->onEngineReferenceRpm[5] = 8725;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 2183;
    settings->onEngineLowerRpm[2] = 3486;
    settings->onEngineLowerRpm[3] = 4960;
    settings->onEngineLowerRpm[4] = 6428;
    settings->onEngineLowerRpm[5] = 7657;
    settings->onEngineUpperRpm[0] = 2803;
    settings->onEngineUpperRpm[1] = 4135;
    settings->onEngineUpperRpm[2] = 5700;
    settings->onEngineUpperRpm[3] = 6985;
    settings->onEngineUpperRpm[4] = 7817;
    settings->onEngineUpperRpm[5] = m_maxRpm;

    settings->offEngineCount = 6;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1641;
    settings->offEngineIds[1] = 1646;
    settings->offEngineIds[2] = 1644;
    settings->offEngineIds[3] = 1645;
    settings->offEngineIds[4] = 1643;
    settings->offEngineIds[5] = 1642;
    settings->offEngineReferenceRpm[0] = 1000;
    settings->offEngineReferenceRpm[1] = 3000;
    settings->offEngineReferenceRpm[2] = 4500;
    settings->offEngineReferenceRpm[3] = 6500;
    settings->offEngineReferenceRpm[4] = 8000;
    settings->offEngineReferenceRpm[5] = 8725;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 1309;
    settings->offEngineLowerRpm[2] = 2966;
    settings->offEngineLowerRpm[3] = 3847;
    settings->offEngineLowerRpm[4] = 5119;
    settings->offEngineLowerRpm[5] = 7321;
    settings->offEngineUpperRpm[0] = 1908;
    settings->offEngineUpperRpm[1] = 3456;
    settings->offEngineUpperRpm[2] = 4269;
    settings->offEngineUpperRpm[3] = 5859;
    settings->offEngineUpperRpm[4] = 7755;
    settings->offEngineUpperRpm[5] = m_maxRpm;

    settings->rumbleEnabled = false;
    settings->startupEnabled = true;
    settings->startupSound = 1652;
    settings->startupGain = 100.0f;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    m_carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitV6TurboSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 5753, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    m_load = 0;
    m_idleRpm = 1000;
    m_maxRpm = 5000;
    m_x1f0 = 4000;
    settings->maximumRpm = m_maxRpm;
    m_rpm = settings->initialRpm = m_idleRpm;
    settings->unknownGear20 = 1;
    settings->unknownGear16 = -1;
    settings->initialGear = gear;
    m_gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 6;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1713;
    settings->onEngineIds[1] = 1716;
    settings->onEngineIds[2] = 1714;
    settings->onEngineIds[3] = 1715;
    settings->onEngineIds[4] = 1712;
    settings->onEngineIds[5] = 1707;
    settings->onEngineReferenceRpm[0] = 2000;
    settings->onEngineReferenceRpm[1] = 3000;
    settings->onEngineReferenceRpm[2] = 3944;
    settings->onEngineReferenceRpm[3] = 5000;
    settings->onEngineReferenceRpm[4] = 6500;
    settings->onEngineReferenceRpm[5] = 6580;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 2060;
    settings->onEngineLowerRpm[2] = 3132;
    settings->onEngineLowerRpm[3] = 4311;
    settings->onEngineLowerRpm[4] = 5775;
    settings->onEngineLowerRpm[5] = 7153;
    settings->onEngineUpperRpm[0] = 2662;
    settings->onEngineUpperRpm[1] = 3787;
    settings->onEngineUpperRpm[2] = 4981;
    settings->onEngineUpperRpm[3] = 6703;
    settings->onEngineUpperRpm[4] = 7343;
    settings->onEngineUpperRpm[5] = m_maxRpm;

    settings->offEngineCount = 6;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1706;
    settings->offEngineIds[1] = 1711;
    settings->offEngineIds[2] = 1709;
    settings->offEngineIds[3] = 1710;
    settings->offEngineIds[4] = 1708;
    settings->offEngineIds[5] = 1707;
    settings->offEngineReferenceRpm[0] = 800;
    settings->offEngineReferenceRpm[1] = 1455;
    settings->offEngineReferenceRpm[2] = 3000;
    settings->offEngineReferenceRpm[3] = 5000;
    settings->offEngineReferenceRpm[4] = 6500;
    settings->offEngineReferenceRpm[5] = 6580;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 852;
    settings->offEngineLowerRpm[2] = 2000;
    settings->offEngineLowerRpm[3] = 3400;
    settings->offEngineLowerRpm[4] = 5363;
    settings->offEngineLowerRpm[5] = 7026;
    settings->offEngineUpperRpm[0] = 1600;
    settings->offEngineUpperRpm[1] = 2600;
    settings->offEngineUpperRpm[2] = 4400;
    settings->offEngineUpperRpm[3] = 6172;
    settings->offEngineUpperRpm[4] = 7276;
    settings->offEngineUpperRpm[5] = m_maxRpm;

    settings->rumbleEnabled = false;
    settings->startupEnabled = true;
    settings->startupSound = 1717;
    settings->startupGain = 100.0f;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    m_carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitSuperbikeSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 5210, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    m_load = 0;
    m_idleRpm = 1000;
    m_maxRpm = 15000;
    m_x1f0 = 14000;
    settings->maximumRpm = m_maxRpm;
    m_rpm = settings->initialRpm = m_maxRpm;
    settings->unknownGear20 = 1;
    settings->unknownGear16 = -1;
    settings->initialGear = gear;
    m_gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 6;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1626;
    settings->onEngineIds[1] = 1629;
    settings->onEngineIds[2] = 1627;
    settings->onEngineIds[3] = 1628;
    settings->onEngineIds[4] = 1625;
    settings->onEngineIds[5] = 1618;
    settings->onEngineReferenceRpm[0] = 3000;
    settings->onEngineReferenceRpm[1] = 4000;
    settings->onEngineReferenceRpm[2] = 5500;
    settings->onEngineReferenceRpm[3] = 8500;
    settings->onEngineReferenceRpm[4] = 11500;
    settings->onEngineReferenceRpm[5] = 11500;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 2954;
    settings->onEngineLowerRpm[2] = 4477;
    settings->onEngineLowerRpm[3] = 6569;
    settings->onEngineLowerRpm[4] = 9073;
    settings->onEngineLowerRpm[5] = 12908;
    settings->onEngineUpperRpm[0] = 3843;
    settings->onEngineUpperRpm[1] = 5303;
    settings->onEngineUpperRpm[2] = 7789;
    settings->onEngineUpperRpm[3] = 10394;
    settings->onEngineUpperRpm[4] = 13073;
    settings->onEngineUpperRpm[5] = m_maxRpm;

    settings->offEngineCount = 7;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1617;
    settings->offEngineIds[1] = 1620;
    settings->offEngineIds[2] = 1624;
    settings->offEngineIds[3] = 1621;
    settings->offEngineIds[4] = 1622;
    settings->offEngineIds[5] = 1619;
    settings->offEngineIds[6] = 1618;
    settings->offEngineReferenceRpm[0] = 1250;
    settings->offEngineReferenceRpm[1] = 3000;
    settings->offEngineReferenceRpm[2] = 4000;
    settings->offEngineReferenceRpm[3] = 5500;
    settings->offEngineReferenceRpm[4] = 8500;
    settings->offEngineReferenceRpm[5] = 11500;
    settings->offEngineReferenceRpm[6] = 11500;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 1541;
    settings->offEngineLowerRpm[2] = 3221;
    settings->offEngineLowerRpm[3] = 4743;
    settings->offEngineLowerRpm[4] = 6674;
    settings->offEngineLowerRpm[5] = 8395;
    settings->offEngineLowerRpm[6] = 12541;
    settings->offEngineUpperRpm[0] = 2098;
    settings->offEngineUpperRpm[1] = 3936;
    settings->offEngineUpperRpm[2] = 5532;
    settings->offEngineUpperRpm[3] = 7732;
    settings->offEngineUpperRpm[4] = 9802;
    settings->offEngineUpperRpm[5] = 12844;
    settings->offEngineUpperRpm[6] = m_maxRpm;

    settings->rumbleEnabled = false;
    settings->startupEnabled = true;
    settings->startupSound = 1630;
    settings->startupGain = 100.0f;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    m_carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitV8Z06Sounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 5918, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    m_load = 0;
    m_idleRpm = 1000;
    m_maxRpm = 5000;
    m_x1f0 = 4000;
    settings->maximumRpm = m_maxRpm;
    m_rpm = settings->initialRpm = m_idleRpm;
    settings->unknownGear16 = -1;
    settings->unknownGear20 = 1;
    settings->initialGear = gear;
    m_gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 7;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1727;
    settings->onEngineIds[1] = 1732;
    settings->onEngineIds[2] = 1729;
    settings->onEngineIds[3] = 1730;
    settings->onEngineIds[4] = 1731;
    settings->onEngineIds[5] = 1726;
    settings->onEngineIds[6] = 1728;
    settings->onEngineReferenceRpm[0] = 1500;
    settings->onEngineReferenceRpm[1] = 2314;
    settings->onEngineReferenceRpm[2] = 3360;
    settings->onEngineReferenceRpm[3] = 5168;
    settings->onEngineReferenceRpm[4] = 5868;
    settings->onEngineReferenceRpm[5] = 6208;
    settings->onEngineReferenceRpm[6] = 6210;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 1686;
    settings->onEngineLowerRpm[2] = 2684;
    settings->onEngineLowerRpm[3] = 3701;
    settings->onEngineLowerRpm[4] = 4845;
    settings->onEngineLowerRpm[5] = 5770;
    settings->onEngineLowerRpm[6] = 7000;
    settings->onEngineUpperRpm[0] = 2264;
    settings->onEngineUpperRpm[1] = 3263;
    settings->onEngineUpperRpm[2] = 4321;
    settings->onEngineUpperRpm[3] = 5248;
    settings->onEngineUpperRpm[4] = 6233;
    settings->onEngineUpperRpm[5] = 7200;
    settings->onEngineUpperRpm[6] = m_maxRpm;

    settings->offEngineCount = 7;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1718;
    settings->offEngineIds[1] = 1720;
    settings->offEngineIds[2] = 1725;
    settings->offEngineIds[3] = 1721;
    settings->offEngineIds[4] = 1722;
    settings->offEngineIds[5] = 1724;
    settings->offEngineIds[6] = 1728;
    settings->offEngineReferenceRpm[0] = 780;
    settings->offEngineReferenceRpm[1] = 3000;
    settings->offEngineReferenceRpm[2] = 3876;
    settings->offEngineReferenceRpm[3] = 4644;
    settings->offEngineReferenceRpm[4] = 5376;
    settings->offEngineReferenceRpm[5] = 6024;
    settings->offEngineReferenceRpm[6] = 6210;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 1266;
    settings->offEngineLowerRpm[2] = 2471;
    settings->offEngineLowerRpm[3] = 3627;
    settings->offEngineLowerRpm[4] = 4575;
    settings->offEngineLowerRpm[5] = 5541;
    settings->offEngineLowerRpm[6] = 6795;
    settings->offEngineUpperRpm[0] = 1759;
    settings->offEngineUpperRpm[1] = 3119;
    settings->offEngineUpperRpm[2] = 4031;
    settings->offEngineUpperRpm[3] = 4991;
    settings->offEngineUpperRpm[4] = 6073;
    settings->offEngineUpperRpm[5] = 7095;
    settings->offEngineUpperRpm[6] = m_maxRpm;

    settings->rumbleEnabled = false;
    settings->startupEnabled = true;
    settings->startupSound = 1733;
    settings->startupGain = 100.0f;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    m_carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitF450Sounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 6067, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    m_load = 0;
    m_idleRpm = 1000;
    m_maxRpm = 5000;
    m_x1f0 = 4000;
    settings->maximumRpm = m_maxRpm;
    m_rpm = settings->initialRpm = m_idleRpm;
    settings->unknownGear16 = -1;
    settings->unknownGear20 = 1;
    settings->initialGear = gear;
    m_gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 4;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1661;
    settings->onEngineIds[1] = 1659;
    settings->onEngineIds[2] = 1660;
    settings->onEngineIds[3] = 1658;
    settings->onEngineReferenceRpm[0] = 1725;
    settings->onEngineReferenceRpm[1] = 2480;
    settings->onEngineReferenceRpm[2] = 4121;
    settings->onEngineReferenceRpm[3] = 7000;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 1500;
    settings->onEngineLowerRpm[2] = 2650;
    settings->onEngineLowerRpm[3] = 4250;
    settings->onEngineUpperRpm[0] = 2150;
    settings->onEngineUpperRpm[1] = 3400;
    settings->onEngineUpperRpm[2] = 5000;
    settings->onEngineUpperRpm[3] = m_maxRpm;

    settings->offEngineCount = 5;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1653;
    settings->offEngineIds[1] = 1657;
    settings->offEngineIds[2] = 1655;
    settings->offEngineIds[3] = 1656;
    settings->offEngineIds[4] = 1654;
    settings->offEngineReferenceRpm[0] = 1000;
    settings->offEngineReferenceRpm[1] = 1736;
    settings->offEngineReferenceRpm[2] = 2500;
    settings->offEngineReferenceRpm[3] = 3213;
    settings->offEngineReferenceRpm[4] = 7000;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 1000;
    settings->offEngineLowerRpm[2] = 1850;
    settings->offEngineLowerRpm[3] = 2800;
    settings->offEngineLowerRpm[4] = 4000;
    settings->offEngineUpperRpm[0] = 1500;
    settings->offEngineUpperRpm[1] = 2400;
    settings->offEngineUpperRpm[2] = 3300;
    settings->offEngineUpperRpm[3] = 4500;
    settings->offEngineUpperRpm[4] = m_maxRpm;

    settings->rumbleEnabled = true;
    settings->rumbleOffThrottleOnly = true;
    settings->rumbleVariablePitch = true;
    settings->rumbleSoundId = 1664;
    settings->rumbleVolume = 25.0f;
    settings->rumbleRampEndRpm = 2000;
    settings->rumbleReferenceRpm = 2800;
    settings->rumbleMinimumRpm = 1000;
    settings->rumbleMaximumRpm = 3800;
    settings->startupEnabled = true;
    settings->startupSound = 1662;
    settings->startupGain = 100.0f;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    m_carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitRUFSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 6204, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    m_load = 0;
    m_idleRpm = 1000;
    m_maxRpm = 10000;
    m_x1f0 = 9000;
    settings->maximumRpm = m_maxRpm;
    m_rpm = settings->initialRpm = m_idleRpm;
    settings->unknownGear20 = 1;
    settings->unknownGear16 = -1;
    settings->initialGear = gear;
    m_gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 5;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1677;
    settings->onEngineIds[1] = 1675;
    settings->onEngineIds[2] = 1676;
    settings->onEngineIds[3] = 1673;
    settings->onEngineIds[4] = 1674;
    settings->onEngineReferenceRpm[0] = 1675;
    settings->onEngineReferenceRpm[1] = 3000;
    settings->onEngineReferenceRpm[2] = 5000;
    settings->onEngineReferenceRpm[3] = 7835;
    settings->onEngineReferenceRpm[4] = 8960;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 2000;
    settings->onEngineLowerRpm[2] = 3500;
    settings->onEngineLowerRpm[3] = 5900;
    settings->onEngineLowerRpm[4] = 8700;
    settings->onEngineUpperRpm[0] = 2800;
    settings->onEngineUpperRpm[1] = 4800;
    settings->onEngineUpperRpm[2] = 7000;
    settings->onEngineUpperRpm[3] = 8750;
    settings->onEngineUpperRpm[4] = m_maxRpm;

    settings->offEngineCount = 6;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1665;
    settings->offEngineIds[1] = 1672;
    settings->offEngineIds[2] = 1670;
    settings->offEngineIds[3] = 1671;
    settings->offEngineIds[4] = 1666;
    settings->offEngineIds[5] = 1669;
    settings->offEngineReferenceRpm[0] = 1000;
    settings->offEngineReferenceRpm[1] = 1480;
    settings->offEngineReferenceRpm[2] = 2985;
    settings->offEngineReferenceRpm[3] = 5000;
    settings->offEngineReferenceRpm[4] = 7200;
    settings->offEngineReferenceRpm[5] = 8960;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 1100;
    settings->offEngineLowerRpm[2] = 2100;
    settings->offEngineLowerRpm[3] = 3600;
    settings->offEngineLowerRpm[4] = 5200;
    settings->offEngineLowerRpm[5] = 8700;
    settings->offEngineUpperRpm[0] = 1600;
    settings->offEngineUpperRpm[1] = 2600;
    settings->offEngineUpperRpm[2] = 4300;
    settings->offEngineUpperRpm[3] = 6100;
    settings->offEngineUpperRpm[4] = 8750;
    settings->offEngineUpperRpm[5] = m_maxRpm;

    settings->rumbleEnabled = true;
    settings->rumbleOffThrottleOnly = true;
    settings->rumbleVariablePitch = false;
    settings->rumbleSoundId = 1667;
    settings->rumbleVolume = 50.0f;
    settings->rumbleRampEndRpm = 7000;
    settings->rumbleMinimumRpm = 2000;
    settings->rumbleMaximumRpm = m_maxRpm;
    settings->clutchEnabled = false;
    settings->startupEnabled = true;
    settings->startupSound = 1678;
    settings->startupGain = 100.0f;
    settings->turboEnabled = false;

    m_carSounds->Init(settings);
    delete settings;
}

void Vehicle::InitV12LamborghiniSounds()
{
    CarSoundSettings* settings = new (CustomAlloc(sizeof(CarSoundSettings),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 5464, 1)) CarSoundSettings();
    settings->initialLoad = 0;
    m_load = 0;
    m_idleRpm = 1000;
    m_maxRpm = 5000;
    m_x1f0 = 4000;
    settings->maximumRpm = m_maxRpm;
    m_rpm = settings->initialRpm = m_idleRpm;
    settings->unknownGear20 = 1;
    settings->unknownGear16 = -1;
    settings->initialGear = gear;
    m_gearFloat = static_cast<float>(gear);
    settings->filterRpm = true;
    settings->filterFrequency = 0.1f;

    settings->onEngineCount = 6;
    settings->onEngineGain = 100.0f;
    settings->onEngineIds[0] = 1679;
    settings->onEngineIds[1] = 1691;
    settings->onEngineIds[2] = 1689;
    settings->onEngineIds[3] = 1690;
    settings->onEngineIds[4] = 1687;
    settings->onEngineIds[5] = 1680;
    settings->onEngineReferenceRpm[0] = 2000;
    settings->onEngineReferenceRpm[1] = 3000;
    settings->onEngineReferenceRpm[2] = 4500;
    settings->onEngineReferenceRpm[3] = 6500;
    settings->onEngineReferenceRpm[4] = 8000;
    settings->onEngineReferenceRpm[5] = 7522;
    settings->onEngineLowerRpm[0] = 0;
    settings->onEngineLowerRpm[1] = 1869;
    settings->onEngineLowerRpm[2] = 3287;
    settings->onEngineLowerRpm[3] = 4626;
    settings->onEngineLowerRpm[4] = 6165;
    settings->onEngineLowerRpm[5] = 7810;
    settings->onEngineUpperRpm[0] = 2380;
    settings->onEngineUpperRpm[1] = 3725;
    settings->onEngineUpperRpm[2] = 5326;
    settings->onEngineUpperRpm[3] = 6914;
    settings->onEngineUpperRpm[4] = 7939;
    settings->onEngineUpperRpm[5] = m_maxRpm;

    settings->offEngineCount = 7;
    settings->offEngineGain = 100.0f;
    settings->offEngineIds[0] = 1679;
    settings->offEngineIds[1] = 1682;
    settings->offEngineIds[2] = 1686;
    settings->offEngineIds[3] = 1683;
    settings->offEngineIds[4] = 1684;
    settings->offEngineIds[5] = 1681;
    settings->offEngineIds[6] = 1680;
    settings->offEngineReferenceRpm[0] = 1000;
    settings->offEngineReferenceRpm[1] = 2335;
    settings->offEngineReferenceRpm[2] = 3000;
    settings->offEngineReferenceRpm[3] = 4500;
    settings->offEngineReferenceRpm[4] = 6500;
    settings->offEngineReferenceRpm[5] = 7522;
    settings->offEngineLowerRpm[0] = 0;
    settings->offEngineLowerRpm[1] = 1260;
    settings->offEngineLowerRpm[2] = 2612;
    settings->offEngineLowerRpm[3] = 3382;
    settings->offEngineLowerRpm[4] = 4516;
    settings->offEngineLowerRpm[5] = 6049;
    settings->offEngineLowerRpm[6] = 7560;
    settings->offEngineUpperRpm[0] = 1694;
    settings->offEngineUpperRpm[1] = 2979;
    settings->offEngineUpperRpm[2] = 3768;
    settings->offEngineUpperRpm[3] = 5138;
    settings->offEngineUpperRpm[4] = 6738;
    settings->offEngineUpperRpm[5] = 7774;
    settings->offEngineUpperRpm[6] = m_maxRpm;

    settings->rumbleEnabled = true;
    settings->rumbleOffThrottleOnly = true;
    settings->rumbleVariablePitch = false;
    settings->rumbleSoundId = 1685;
    settings->rumbleVolume = 50.0f;
    settings->rumbleRampEndRpm = 4514;
    settings->rumbleMinimumRpm = 2985;
    settings->rumbleMaximumRpm = m_maxRpm;
    settings->startupEnabled = true;
    settings->startupSound = 1692;
    settings->startupGain = 100.0f;
    settings->clutchEnabled = false;
    settings->turboEnabled = false;

    m_carSounds->Init(settings);
    delete settings;
}
