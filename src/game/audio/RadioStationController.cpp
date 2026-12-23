// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ai/RadioStationController.cpp:16. See src/game/world/WCH-LICENSE.txt.
// Translation unit IO/Audio/RadioStationController.cpp
// (RadioStationController.cpp#16732). The constructors call the generated,
// retail-WEAK Structs::RadioStation::Read (readstrct_RadioStation.h).
// Miami keeps the WCH field layout. Its destructor clears each released
// array pointer through a reference helper, and GCC 4.4 needs the refill
// loops in guarded do-while form to reproduce the retail compare order.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

namespace glitch { namespace os {
class Randomizer {
public:
    static int rand();
};
} }

class Stream {
public:
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void* destination, int size) = 0;
    virtual int Write(const void* source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream& source, int size);
    virtual int Peek(void* destination, int size);

protected:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream& source, int size);

private:
    char localBuffer[1024];
    int mode;
    char* data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
};

class ResStream : public BufferStream {
public:
    ResStream(const char* filename, int mode);
    virtual ~ResStream();

private:
    bool unknown1053;
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream& stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    int ReadInt();

private:
    Stream* stream;
    bool swapBytes;
};

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

inline void* operator new[](unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace Structs {
struct RadioStation {
    RadioStation() : jingleCount(0), jingles(0), songCount(0), songs(0), unknown16(0) {}

    // Two counted int arrays followed by one int.
    void Read(DataStream& stream)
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

    int getJingleCount() const { return jingleCount; }
    int getSongCount() const { return songCount; }

    int jingleCount; // 0
    int* jingles; // 4
    int songCount; // 8
    int* songs; // 12
    int unknown16;
};
}

class RadioStationController {
public:
    RadioStationController();
    ~RadioStationController();
    int selectRandomAd();
    int selectRandomSong(int station);
    int selectRandomJingle(int station);

private:
    struct StationQueue {
        StationQueue() : songs(0), songsRemaining(0), jingles(0), jinglesRemaining(0) {}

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

#define RADIO_STATION_CONTROLLER_FILE \
    "..\\..\\..\\project_vs2008/..\\sources\\IO\\Audio\\RadioStationController.cpp"

// Both file/stream pairs live until the end of the constructor, as in retail.
RadioStationController::RadioStationController()
    : unknown0(0)
{
    ResStream stationFile("./RadioStation.gmap", 1);
    DataStream stationStream(stationFile, DataStream::LittleEndian);
    stationCount = stationStream.ReadInt();
    stations = new (RADIO_STATION_CONTROLLER_FILE, 16, 2) Structs::RadioStation*[stationCount];
    queues = new (RADIO_STATION_CONTROLLER_FILE, 17, 2) StationQueue*[stationCount];
    for (int i = 0; i < stationCount; ++i) {
        Structs::RadioStation* station = new (RADIO_STATION_CONTROLLER_FILE, 22, 1) Structs::RadioStation();
        station->Read(stationStream);
        stations[i] = station;

        queues[i] = new (RADIO_STATION_CONTROLLER_FILE, 28, 1) StationQueue();
        queues[i]->songs = new (RADIO_STATION_CONTROLLER_FILE, 29, 2) int[stations[i]->songCount];
        queues[i]->jingles = new (RADIO_STATION_CONTROLLER_FILE, 30, 2) int[stations[i]->jingleCount];
        for (int j = 0; j < stations[i]->getSongCount(); ++j)
            queues[i]->songs[j] = stations[i]->songs[j];
        queues[i]->songsRemaining = stations[i]->songCount;
        for (int j = 0; j < stations[i]->getJingleCount(); ++j)
            queues[i]->jingles[j] = stations[i]->jingles[j];
        queues[i]->jinglesRemaining = stations[i]->jingleCount;
    }
    stationStream.Close();
    stationFile.Close();

    ResStream adFile("./RadioAds.array", 1);
    DataStream adStream(adFile, DataStream::LittleEndian);
    adsRemaining = adCount = adStream.ReadInt();
    ads = new (RADIO_STATION_CONTROLLER_FILE, 45, 2) int[adCount];
    availableAds = new (RADIO_STATION_CONTROLLER_FILE, 46, 2) int[adCount];
    for (int i = 0; i < adCount; ++i)
        availableAds[i] = ads[i] = adStream.ReadInt();
    adStream.Close();
    adFile.Close();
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
