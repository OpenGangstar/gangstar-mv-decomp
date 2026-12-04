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

// This partial view covers the source song count and array.
struct RadioStation {
    unsigned int unseenJingleStorage[2];
    int songCount;
    int* songs;
};

}  // namespace Structs

class RadioStationController {
public:
    int selectRandomSong(int station);

private:
    struct StationQueue {
        int* songs;
        int songsRemaining;
    };

    unsigned int unseenControllerPrefix[5];
    StationQueue** queues;
    Structs::RadioStation** stations;
};

int RadioStationController::selectRandomSong(int station)
{
    if (queues[station]->songsRemaining == 0) {
        Structs::RadioStation* source = stations[station];
        int count = source->songCount;
        for (int i = 0; i < count; ++i) {
            queues[station]->songs[i] = source->songs[i];
            source = stations[station];
            count = source->songCount;
        }
        queues[station]->songsRemaining = count;
    }

    const int random = glitch::os::Randomizer::rand();
    StationQueue* queue = queues[station];
    const int remaining = queue->songsRemaining;
    const int index = random % remaining;
    const int song = queue->songs[index];
    queue->songsRemaining = remaining - 1;
    for (int i = index; i < queues[station]->songsRemaining; ++i)
        queues[station]->songs[i] = queues[station]->songs[i + 1];
    return song;
}
