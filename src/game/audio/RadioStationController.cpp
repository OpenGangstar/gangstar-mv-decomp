// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ai/RadioStationController.cpp:16. See src/game/world/WCH-LICENSE.txt.
// Translation unit IO/Audio/RadioStationController.cpp
// (RadioStationController.cpp#16732). The constructors are not matched here yet;
// they are the callers of the generated, retail-WEAK Structs::RadioStation::Read
// (readstrct_RadioStation.h), which `used` emits (kept_weak).
// Miami keeps the WCH field layout. Its destructor clears each released
// array pointer through a reference helper, and GCC 4.4 needs the refill
// loops in guarded do-while form to reproduce the retail compare order.

namespace glitch { namespace os {
class Randomizer {
public:
    static int rand();
};
} }

class DataStream {
public:
    int ReadInt();
};

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

namespace Structs {
struct RadioStation {
    // Two counted int arrays followed by one int.
    __attribute__((used)) void Read(DataStream& stream)
    {
        jingleCount = stream.ReadInt();
        jingles = static_cast<int*>(CustomAlloc(static_cast<unsigned int>(jingleCount) * sizeof(int),
            "..\\..\\..\\project_vs2008/..\\sources/Generated/readstrct_RadioStation.h", 11, 2));
        for (int i = 0; i < jingleCount; ++i)
            jingles[i] = stream.ReadInt();
        songCount = stream.ReadInt();
        songs = static_cast<int*>(CustomAlloc(static_cast<unsigned int>(songCount) * sizeof(int),
            "..\\..\\..\\project_vs2008/..\\sources/Generated/readstrct_RadioStation.h", 17, 2));
        for (int i = 0; i < songCount; ++i)
            songs[i] = stream.ReadInt();
        unknown16 = stream.ReadInt();
    }

    int jingleCount; // 0
    int* jingles; // 4
    int songCount; // 8
    int* songs; // 12
    int unknown16;
};
}

class RadioStationController {
public:
    ~RadioStationController();
    int selectRandomAd();
    int selectRandomSong(int station);
    int selectRandomJingle(int station);

private:
    struct StationQueue {
        int* songs; // 0
        int songsRemaining; // 4
        int* jingles; // 8
        int jinglesRemaining; // 12
    };
    int unknown0;
    int* availableAds; // 4
    int* ads; // 8
    int adsRemaining; // 12
    int adCount; // 16
    StationQueue** queues; // 20
    Structs::RadioStation** stations; // 24

public:
    int stationCount; // 28
};

template<class T>
inline void SAFE_DELETE_ARRAY(T*& pointer)
{
    if (pointer)
        delete[] pointer;
    pointer = 0;
}

int RadioStationController::selectRandomAd()
{
    if (!adsRemaining) {
        int i = 0;
        if (adCount > 0) {
            do {
                availableAds[i] = ads[i];
                ++i;
            } while (i < adCount);
        }
        adsRemaining = adCount;
    }
    int index = glitch::os::Randomizer::rand() % adsRemaining;
    int ad = availableAds[index];
    --adsRemaining;
    for (int i = index; i < adsRemaining; ++i)
        availableAds[i] = availableAds[i + 1];
    return ad;
}

int RadioStationController::selectRandomJingle(int station)
{
    if (!queues[station]->jinglesRemaining) {
        Structs::RadioStation* source = stations[station];
        int count = source->jingleCount;
        int i = 0;
        if (count > 0) {
            do {
                queues[station]->jingles[i] = source->jingles[i];
                ++i;
                source = *(station + stations);
                count = source->jingleCount;
            } while (i < count);
        }
        queues[station]->jinglesRemaining = count;
    }
    int index = glitch::os::Randomizer::rand() % queues[station]->jinglesRemaining;
    int jingle = queues[station]->jingles[index];
    --queues[station]->jinglesRemaining;
    for (int i = index; i < queues[station]->jinglesRemaining; ++i)
        queues[station]->jingles[i] = queues[station]->jingles[i + 1];
    return jingle;
}

int RadioStationController::selectRandomSong(int station)
{
    if (!queues[station]->songsRemaining) {
        Structs::RadioStation* source = stations[station];
        int count = source->songCount;
        int i = 0;
        if (count > 0) {
            do {
                queues[station]->songs[i] = source->songs[i];
                ++i;
                source = *(station + stations);
                count = source->songCount;
            } while (i < count);
        }
        queues[station]->songsRemaining = count;
    }
    int index = glitch::os::Randomizer::rand() % queues[station]->songsRemaining;
    int song = queues[station]->songs[index];
    --queues[station]->songsRemaining;
    for (int i = index; i < queues[station]->songsRemaining; ++i)
        queues[station]->songs[i] = queues[station]->songs[i + 1];
    return song;
}

RadioStationController::~RadioStationController()
{
    for (int i = 0; i < stationCount; ++i) {
        SAFE_DELETE_ARRAY(stations[i]->songs);
        SAFE_DELETE_ARRAY(stations[i]->jingles);
        delete stations[i];
        SAFE_DELETE_ARRAY(queues[i]->songs);
        SAFE_DELETE_ARRAY(queues[i]->jingles);
        delete queues[i];
    }
    SAFE_DELETE_ARRAY(stations);
    SAFE_DELETE_ARRAY(queues);
    SAFE_DELETE_ARRAY(availableAds);
    SAFE_DELETE_ARRAY(ads);
}
