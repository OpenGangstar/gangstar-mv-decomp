// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/CarSounds.cpp. License in ../rendering/WCH-LICENSE.txt.

// Isolated static declaration. The element type follows the reference.
class SoundFade {
    static float* s_fadeGains;

public:
    static void Clean();
};

void SoundFade::Clean()
{
    delete[] s_fadeGains;
    s_fadeGains = 0;
}
