// Miami Vehicle::UpdateCarSounds adaptation of pinned WCH Vehicle.cpp.
// MIT reference notice retained at src/game/world/WCH-LICENSE.txt.
// Standalone scalar-address and consumed-record views, not complete class layouts.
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
};
// Each address is independently consumed by the selected retail function.
// This does not assert an original aggregate at any of these addresses.
template<class T> static inline T& observed(void* object, unsigned int offset)
{
    return *reinterpret_cast<T*>(reinterpret_cast<unsigned char*>(object) + offset);
}
class Vehicle {
public:
    void UpdateCarSounds();
private:
    CarSounds*& carSounds() { return observed<CarSounds*>(this,464); }
    CarSoundParameters*& parameters() { return observed<CarSoundParameters*>(this,468); }
    int& soundMode() { return observed<int>(this,484); }
    bool& trigger() { return observed<bool>(this,488); }
    int& minimumRpm() { return observed<int>(this,492); }
    int& rpmRange() { return observed<int>(this,496); }
    float& enginePitchSpeed() { return observed<float>(this,504); }
    float& maximumSpeed() { return observed<float>(this,508); }
    int& previousLoad() { return observed<int>(this,512); }
    int& loadDuration() { return observed<int>(this,516); }
    int& loadCountdown() { return observed<int>(this,520); }
    float& previousGear() { return observed<float>(this,524); }
    int& signedGear() { return observed<int>(this,404); }
};
void Vehicle::UpdateCarSounds()
{
    parameters()->mode = soundMode();
    const int mode = soundMode();
    if (mode == 1) {
        parameters()->rpm = static_cast<int>((enginePitchSpeed() / maximumSpeed()) *
                                             static_cast<float>(rpmRange())) + minimumRpm();
        parameters()->trigger = trigger();
        parameters()->gear = signedGear();
        if (loadCountdown()) {
            parameters()->load = previousLoad();
        } else {
            unsigned int control = 0;
            if (observed<int>(this,100) == 1)
                control = observed<unsigned int>(this,384) & 1;
            else if (observed<int>(this,100) == 3)
                control = (observed<unsigned int>(this,384) >> 1) & 1;
            if (previousGear() == static_cast<float>(signedGear()) && control) {
                if (parameters()->rpm != 0 && !trigger())
                    parameters()->load = 1;
                else
                    parameters()->load = 0;
            } else {
                parameters()->load = 0;
            }
            if (previousLoad() != parameters()->load)
                loadCountdown() = loadDuration();
        }
        if (--loadCountdown() < 0)
            loadCountdown() = 0;
        if (!trigger() && !observed<unsigned char>(this,228))
            parameters()->load = 1;
        parameters()->scale = 1.0f;
        parameters()->rpmCopyB = parameters()->rpm;
        parameters()->rpmCopyA = parameters()->rpm;
        carSounds()->Update(parameters());
        previousGear() = static_cast<float>(signedGear());
        observed<int>(this,480) = parameters()->rpm;
        previousLoad() = parameters()->load;
        if (trigger())
            trigger() = false;
    } else if (mode == 2) {
        carSounds()->Update(parameters());
        soundMode() = 0;
    }
}
