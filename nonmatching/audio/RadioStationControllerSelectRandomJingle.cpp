// Adapted from Gangstar: West Coast Hustle, commit 69988911f45f44aa0abe5305ed57be7161e1d984.
// Copyright (c) 2026 the Gangstar: West Coast Hustle decompilation contributors.
// MIT license: see the pinned WCH LICENSE accompanying this reconstruction.

namespace glitch {
namespace os {

class Randomizer {
public:
    static int rand();
};

}  // namespace os
}  // namespace glitch

namespace Structs {

struct RadioStation {
    int jingleCount;
    int* jingles;
};

}  // namespace Structs

class RadioStationController {
public:
    int selectRandomJingle(int station);

private:
    struct StationQueue {
        unsigned int unseenSongStorage[2];
        int* jingles;
        int jinglesRemaining;
    };

    unsigned int unseenControllerPrefix[5];
    StationQueue** queues;
    Structs::RadioStation** stations;
};

int RadioStationController::selectRandomJingle(int station)
{
    if (queues[station]->jinglesRemaining == 0) {
        Structs::RadioStation* source = stations[station];
        int count = source->jingleCount;
        for (int i = 0; i < count; ++i) {
            queues[station]->jingles[i] = source->jingles[i];
            source = stations[station];
            count = source->jingleCount;
        }
        queues[station]->jinglesRemaining = count;
    }

    const int random = glitch::os::Randomizer::rand();
    StationQueue* queue = queues[station];
    const int remaining = queue->jinglesRemaining;
    const int index = random % remaining;
    const int jingle = queue->jingles[index];
    queue->jinglesRemaining = remaining - 1;
    for (int i = index; i < queues[station]->jinglesRemaining; ++i)
        queues[station]->jingles[i] = queues[station]->jingles[i + 1];
    return jingle;
}
