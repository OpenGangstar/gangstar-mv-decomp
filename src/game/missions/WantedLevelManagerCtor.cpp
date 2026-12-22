// WantedLevelManager constructors.
// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; field names are provisional. Retail builds
// WantedLevelManager.cpp with -fstack-protector (the unit flags add it). Each
// class declares an undefined virtual first, so no vtable is emitted; the
// inline destructors reproduce the retail Stream vtable store.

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

private:
    int level;                      // +4
    int value8;                     // +8
    int mayhemPoints;               // +12
    int actionCount;                // +16
    Structs::MayhemAction** actions; // +20
    int value24;                    // +24
    int value28;                    // +28
    double value32;                 // +32
    double levelDurations[5];       // +40
    double decayTimer;              // +80
    double value88;                 // +88
    bool value96;                   // +96
    bool value97;                   // +97
    bool disabled;                  // +98
};

WantedLevelManager::WantedLevelManager()
    : level(0), value8(0), mayhemPoints(0), value24(0), value28(0), value32(15000.0),
      decayTimer(0.0), value88(0.0), value96(false), value97(false), disabled(false)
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
