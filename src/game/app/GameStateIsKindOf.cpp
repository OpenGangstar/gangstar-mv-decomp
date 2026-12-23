// Reconstructed from Miami retail assembly.
// Game state kind checks; kind ids are observed in Miami.
// GSMoviePlayer::IsKindOf is defined in GSMoviePlayer.cpp (its retail TU).

class GSLoading { public: bool IsKindOf(int kind); };
bool GSLoading::IsKindOf(int kind) { return kind == 1; }

class GSSplash { public: bool IsKindOf(int kind); };
bool GSSplash::IsKindOf(int kind) { return kind == 2; }

class GSInterruptLoading { public: bool IsKindOf(int kind); };
bool GSInterruptLoading::IsKindOf(int kind) { return kind == 5; }
