// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/CarSounds.cpp. License in ../rendering/WCH-LICENSE.txt.

// Isolated storage view. Miami getters establish word accesses at 0/4/8;
// scalar types follow the reference and remain provisional.
class SoundFade {
    float gain;
    int remainingFrames;
    int fadeState;
public:
    int GetNbRemainingFades();
    int GetState();
    float GetVolume();
};

int SoundFade::GetNbRemainingFades()
{
    return remainingFrames;
}

int SoundFade::GetState()
{
    return fadeState;
}

float SoundFade::GetVolume()
{
    return gain;
}
