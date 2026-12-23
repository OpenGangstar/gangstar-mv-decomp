// WantedLevelManager.cpp: one source for the retail translation unit WantedLevelManager.cpp
// (STT_FILE #4649), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the former
// wanted-level-manager unit (this file) and WantedLevelManagerCtor.cpp. Reconstructed from
// Miami retail assembly; functions appear in retail address order. Unmatched functions of the
// TU (CleanInstance, resetWantedLevel, restoreWantedLevel, incrementMayhemPoints, update,
// the destructors and the inline Structs::MayhemAction::Read) are only declared.
//
// Partial Miami ABI views only; field names are provisional. Retail builds
// WantedLevelManager.cpp with -fstack-protector (the unit flags add it). Each class declares
// an undefined virtual first, so no vtable is emitted; the inline destructors reproduce the
// retail Stream vtable store.

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

inline void* operator new[](unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

class Stream {
public:
    virtual void streamKeyFunction();
    virtual ~Stream() {}
    void Close();
};

class BufferStream : public Stream {
public:
    virtual void bufferStreamKeyFunction();
    void Close();
};

class ResStream : public BufferStream {
public:
    ResStream(const char* file, int mode);
    virtual void resStreamKeyFunction();
    virtual ~ResStream();

private:
    unsigned char unknown4[0x41c];
};

class DataStream : public Stream {
public:
    enum endian {};
    DataStream(Stream& stream, endian order);
    virtual void dataStreamKeyFunction();
    virtual ~DataStream() {}
    int ReadInt();

private:
    Stream* stream;
    int order;
    int unknown12;
};

namespace Structs {
struct MayhemAction {
    MayhemAction() : value0(0), pointsPerLevel(0) {}
    void Read(DataStream& data);

    int value0;
    int* pointsPerLevel;
};
}

class WantedLevelManager {
public:
    WantedLevelManager();
    virtual void wantedLevelManagerKeyFunction();
    virtual ~WantedLevelManager();

    static void CleanInstance();
    void clean();
    void setWantedLevel(int level);
    void storeWantedLevel();
    void forceWantedLevel(int level);
    void resetWantedLevel();
    void restoreWantedLevel();
    void lock(int level);
    void unlock();
    void setWantedLevelMin(int level);
    void incrementMayhemPoints(int points);
    void update(double elapsed);

private:
    int wantedLevel;                 // +4
    int lockedLevel;                 // +8
    int wantedPoints;                // +12
    int actionCount;                 // +16
    Structs::MayhemAction** actions; // +20
    int storedPoints;                // +24
    int minimumLevel;                // +28
    double value32;                  // +32
    double levelDurations[5];        // +40
    double decayTimer;               // +80
    double value88;                  // +88
    bool value96;                    // +96
    bool value97;                    // +97
    bool locked;                     // +98
};

void WantedLevelManager::clean()
{
}

void WantedLevelManager::setWantedLevel(int level)
{
    if (wantedLevel < level) {
        wantedLevel = level;
        wantedPoints = level * 100;
    }
}

void WantedLevelManager::storeWantedLevel()
{
    storedPoints = wantedPoints;
}

void WantedLevelManager::forceWantedLevel(int level)
{
    wantedPoints = level * 100;
    wantedLevel = level;
}

void WantedLevelManager::lock(int level)
{
    if (level != -1)
        lockedLevel = level;
    locked = true;
}

void WantedLevelManager::unlock()
{
    locked = false;
}

void WantedLevelManager::setWantedLevelMin(int level)
{
    minimumLevel = level;
}

WantedLevelManager::WantedLevelManager()
    : wantedLevel(0), lockedLevel(0), wantedPoints(0), storedPoints(0), minimumLevel(0),
      value32(15000.0), decayTimer(0.0), value88(0.0), value96(false), value97(false),
      locked(false)
{
    for (int i = 0; i < 5; i++)
        levelDurations[i] = (double)(i * 9 + 14) * 1000.0;

    ResStream stream("./Mayhem.gmap", 1);
    DataStream data(stream, (DataStream::endian)0);
    actionCount = data.ReadInt();
    actions = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\AI\\WantedLevelManager.cpp", 83, 2)
        Structs::MayhemAction*[actionCount];
    for (int i = 0; i < actionCount; i++) {
        Structs::MayhemAction* action =
            new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\AI\\WantedLevelManager.cpp", 88, 1)
                Structs::MayhemAction;
        action->Read(data);
        actions[i] = action;
    }
    data.Close();
    stream.Close();
}
