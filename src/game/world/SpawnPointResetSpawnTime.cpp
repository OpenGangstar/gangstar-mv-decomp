// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/SpawnPoint.cpp:97. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view: the spawn time is a halfword at +36.

namespace glitch {
namespace os {
struct Randomizer {
    static int rand();
};
} // namespace os
} // namespace glitch

class SpawnPoint {
public:
    void resetSpawnTime(int minimum, int maximum);

private:
    unsigned char unknown0[36];
    short spawnTime; // +36
};

void SpawnPoint::resetSpawnTime(int minimum, int maximum)
{
    int range = maximum - minimum;
    spawnTime = minimum + glitch::os::Randomizer::rand() % range;
}
