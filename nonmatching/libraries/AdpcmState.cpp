// AdpcmState.cpp: one source for the retail translation unit AdpcmState.cpp
// (STT_FILE #42756), verified in per-TU mode (miami_tu_v1). It merges this file's
// functions from AudioTrivialMembers and SoundManagerLifetime. Functions appear in
// retail address order.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/audio/AdpcmState.cpp:13. See src/game/world/WCH-LICENSE.txt. Miami
// initializes AdpcmState::index to 0 where WCH uses 255.

class AdpcmState {
public:
    AdpcmState();
    ~AdpcmState();

    short sample;           // +0
    unsigned char index;    // +2
};

AdpcmState::AdpcmState() : sample(-1), index(0)
{
}

AdpcmState::~AdpcmState()
{
}
