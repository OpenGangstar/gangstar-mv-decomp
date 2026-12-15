// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp (Vehicle::UpdateCarSounds) and
// src/game/vehicles/CarSoundCallbacks.h (CarSoundParameters).
// See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Miami derives engine load from the drive state at
// +0x64 and the accelerate/brake flag bits instead of the previous rpm.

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

class Vehicle {
public:
    void UpdateCarSounds();

private:
    unsigned char unknown0[0x64];
    int driveState;                          // +0x64
    unsigned char unknown68[0xe4 - 0x68];
    bool unknownE4;                          // +0xe4
    unsigned char unknownE5[0x180 - 0xe5];
    unsigned int flags180;                   // +0x180
    unsigned char unknown184[0x194 - 0x184];
    int gear;                                // +0x194
    unsigned char unknown198[0x1d0 - 0x198];
    CarSounds* carSounds;                    // +0x1d0
    CarSoundParameters* carSoundParameters;  // +0x1d4
    unsigned char unknown1d8[0x1e0 - 0x1d8];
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
};

void Vehicle::UpdateCarSounds()
{
    carSoundParameters->mode = carSoundMode;
    const int mode = carSoundMode;

    if (mode == 1) {
        carSoundParameters->rpm =
            static_cast<int>((enginePitchSpeed / soundMaximumSpeed) * soundRpmRange) + soundMinimumRpm;
        carSoundParameters->trigger = carSoundTrigger;
        carSoundParameters->gear = gear;

        if (soundLoadCountdown) {
            carSoundParameters->load = previousSoundLoad;
        } else {
            bool throttle;
            switch (driveState) {
            case 1:
                throttle = flags180 & 1u;
                break;
            case 3:
                throttle = (flags180 >> 1) & 1u;
                break;
            default:
                throttle = false;
                break;
            }

            if (previousSoundGear == static_cast<float>(gear) && throttle &&
                carSoundParameters->rpm != 0 && !carSoundTrigger)
                carSoundParameters->load = 1;
            else
                carSoundParameters->load = 0;
            if (previousSoundLoad != carSoundParameters->load)
                soundLoadCountdown = soundLoadDuration;
        }
        if (--soundLoadCountdown < 0)
            soundLoadCountdown = 0;

        if (!carSoundTrigger && !unknownE4)
            carSoundParameters->load = 1;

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
