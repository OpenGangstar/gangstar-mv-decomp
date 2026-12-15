// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp (Vehicle::UpdateCarSounds), following the
// Miami Vehicle::UpdateCarSounds field view. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view of Moto. Moto uses an idle rpm while flag +0x450 is
// set and treats gear -1 as a held-rpm state.

struct CarSoundParameters {
    int mode;           // +0x00
    bool trigger;       // +0x04
    unsigned char unknown5[3];
    int rpm;            // +0x08
    int load;           // +0x0c
    unsigned int gear;  // +0x10
    float scale;        // +0x14
    int rpmCopyA;       // +0x18
    int rpmCopyB;       // +0x1c
};

class CarSounds {
public:
    void Update(CarSoundParameters* parameters);
};

class Moto {
public:
    void UpdateCarSounds();

private:
    unsigned char unknown0[0x180];
    unsigned int flags180;                   // +0x180
    unsigned char unknown184[0x194 - 0x184];
    int gear;                                // +0x194
    unsigned char unknown198[0x1d0 - 0x198];
    CarSounds* carSounds;                    // +0x1d0
    CarSoundParameters* carSoundParameters;  // +0x1d4
    int idleSoundRpm;                        // +0x1d8
    unsigned char unknown1dc[0x1e0 - 0x1dc];
    int previousSoundRpm;                    // +0x1e0
    int carSoundMode;                        // +0x1e4
    bool carSoundTrigger;                    // +0x1e8
    unsigned char unknown1e9[0x1ec - 0x1e9];
    int soundMinimumRpm;                     // +0x1ec
    int soundRpmRange;                       // +0x1f0
    unsigned char unknown1f4[0x1f8 - 0x1f4];
    float enginePitchSpeed;                  // +0x1f8
    float soundMaximumSpeed;                 // +0x1fc
    int previousSoundLoad;                   // +0x200
    int soundLoadDuration;                   // +0x204
    int soundLoadCountdown;                  // +0x208
    float previousSoundGear;                 // +0x20c
    unsigned char unknown210[0x450 - 0x210];
    bool idleSound;                          // +0x450
};

void Moto::UpdateCarSounds()
{
    carSoundParameters->mode = carSoundMode;
    const int mode = carSoundMode;

    if (mode == 1) {
        if (idleSound) {
            carSoundParameters->rpm = idleSoundRpm;
            previousSoundLoad = 1;
        } else {
            carSoundParameters->rpm =
                static_cast<int>((enginePitchSpeed / soundMaximumSpeed) * soundRpmRange) + soundMinimumRpm;
        }
        carSoundParameters->trigger = carSoundTrigger;
        if (gear != -1) {
            carSoundParameters->gear = gear;
        } else {
            carSoundParameters->gear = 1;
            carSoundParameters->rpm = previousSoundRpm;
        }

        if (soundLoadCountdown || idleSound) {
            carSoundParameters->load = previousSoundLoad;
        } else {
            carSoundParameters->load = 0;
            if (previousSoundGear == static_cast<float>(gear)) {
                int throttle = flags180 & 1u;
                if (throttle && carSoundParameters->rpm != 0 && !carSoundTrigger) {
                    if (throttle)
                        carSoundParameters->load = mode;
                    else
                        carSoundParameters->load = previousSoundLoad;
                }
            }
            if (previousSoundLoad != carSoundParameters->load)
                soundLoadCountdown = soundLoadDuration;
        }
        if (gear == -1)
            carSoundParameters->load = 0;
        if (--soundLoadCountdown < 0)
            soundLoadCountdown = 0;

        carSoundParameters->scale = 1.0f;
        carSoundParameters->rpmCopyB = carSoundParameters->rpm;
        carSoundParameters->rpmCopyA = carSoundParameters->rpm;
        carSounds->Update(carSoundParameters);
        previousSoundGear = static_cast<float>(gear);
        previousSoundRpm = carSoundParameters->rpm;
        previousSoundLoad = carSoundParameters->load;
        if (carSoundTrigger)
            carSoundTrigger = false;
    } else if (mode == 2) {
        carSounds->Update(carSoundParameters);
        carSoundMode = 0;
    }
}
