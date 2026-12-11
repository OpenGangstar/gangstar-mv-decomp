// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/CarSounds.cpp. WCH MIT notice retained in
// src/game/rendering/WCH-LICENSE.txt.
#include "CarSoundCallbacks.h"

class CarSounds {
public:
    static void UnregisterCallbacks();

private:
    static CarSoundCallbacks s_SoundCallbacks;
};

void CarSounds::UnregisterCallbacks()
{
    CarSoundCallbacks callbacks;
    s_SoundCallbacks = callbacks;
}
