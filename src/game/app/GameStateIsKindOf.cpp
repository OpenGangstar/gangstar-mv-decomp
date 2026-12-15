// Reconstructed from Miami retail assembly.
// Game state kind checks; kind ids are observed in Miami.
class GSMoviePlayer { public: bool IsKindOf(int kind); };
bool GSMoviePlayer::IsKindOf(int kind) { return kind == 0; }

class GSLoading { public: bool IsKindOf(int kind); };
bool GSLoading::IsKindOf(int kind) { return kind == 1; }

class GSSplash { public: bool IsKindOf(int kind); };
bool GSSplash::IsKindOf(int kind) { return kind == 2; }

class GSInterruptLoading { public: bool IsKindOf(int kind); };
bool GSInterruptLoading::IsKindOf(int kind) { return kind == 5; }
