// Helicopter::stopDriving(), Miami reconstruction from retail assembly.
// Stops the rotor and engine loops when the driver leaves. If the engine had been running, the
// wind-down sound starts (with a 500 ms fade when the engine loop was cut). Then the generic vehicle stop
// runs. Partial ABI views; field and sound names are inferred from use.

class SoundManager {
public:
    static SoundManager* getInstance();
    void stop(int sound, int channel, float fadeTime);
};

// SoundManager::play(int, bool, int, bool) with its last argument fixed to true (GCC IPA clone,
// local in retail).
int SoundManager_play_restricted(SoundManager* manager, int sound, bool loop, int fadeTime)
    __asm__("_ZN12SoundManager4playEibib.clone.1");

enum {
    HELICOPTER_ROTOR_SOUND = 0x6c6,
    HELICOPTER_ENGINE_SOUND = 0x6c7,
    HELICOPTER_WIND_DOWN_SOUND = 0x6c8,
    HELICOPTER_ENGINE_STOPPED = 3,
};

class Vehicle {
public:
    void stopDriving();
};

class Helicopter : public Vehicle {
public:
    void stopDriving();

private:
    unsigned char unobserved0[996];
    float rotorPitch;    // 996
    float rotorRoll;     // 1000
    unsigned char unobserved1004[84];
    int engineState;     // 1088
    unsigned char unobserved1092[4];
    int engineChannel;   // 1096
    int windDownChannel; // 1100
    int rotorChannel;    // 1104
};

void Helicopter::stopDriving()
{
    rotorRoll = 0.0f;
    rotorPitch = 0.0f;
    if (rotorChannel != -1) {
        SoundManager::getInstance()->stop(HELICOPTER_ROTOR_SOUND, rotorChannel, 0.0f);
        rotorChannel = -1;
    }
    if (engineState) {
        if (engineChannel != -1) {
            SoundManager::getInstance()->stop(HELICOPTER_ENGINE_SOUND, engineChannel, 500.0f);
            engineChannel = -1;
            if (windDownChannel == -1)
                windDownChannel = SoundManager_play_restricted(SoundManager::getInstance(),
                                                               HELICOPTER_WIND_DOWN_SOUND, false, 500);
        } else if (windDownChannel == -1) {
            windDownChannel = SoundManager_play_restricted(SoundManager::getInstance(),
                                                           HELICOPTER_WIND_DOWN_SOUND, false, 0);
        }
    }
    engineState = HELICOPTER_ENGINE_STOPPED;
    Vehicle::stopDriving();
}
