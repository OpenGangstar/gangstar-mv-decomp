// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/CarSounds.cpp and CarSoundCallbacks.h.
// License retained in ../rendering/WCH-LICENSE.txt.
// Return types follow the reference callback declarations and remain
// provisional for Miami; these bodies do not consume their arguments.

bool IsSoundPlayingStub(int, int)
{
    return false;
}

int PlayStub(int, bool, float, float)
{
    return -1;
}
