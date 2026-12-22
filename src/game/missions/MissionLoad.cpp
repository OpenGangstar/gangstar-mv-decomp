// Mission::load.
// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; field names are provisional. Retail builds
// Mission.cpp with -fstack-protector (the unit flags add it). Each class
// declares an undefined virtual first, so no vtable is emitted; the inline
// destructors reproduce the retail Stream vtable store.

extern "C" void* memset(void* destination, int value, unsigned int size);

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
};

class ResStream : public Stream {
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
struct Mission {
    Mission()
        : value0(0), value4(0), value8(0), value12(0), value16(0), value20(0), value24(0),
          value28(0), value32(0), value36(0), value40(0)
    {
    }
    void Read(DataStream& data);

    int value0, value4, value8, value12, value16, value20, value24, value28, value32,
        value36, value40;
};
}

class Mission {
public:
    void load(const char* file);

private:
    unsigned char unknown0[0x50];
    Structs::Mission** missions;    // +80
    int missionCount;               // +84
};

void Mission::load(const char* file)
{
    ResStream stream(file, 1);
    DataStream data(stream, (DataStream::endian)0);
    missionCount = data.ReadInt();
    if (missionCount > 0) {
        missions = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Scripts\\Mission.cpp", 106, 2)
            Structs::Mission*[missionCount];
        memset(missions, 0, missionCount * sizeof(Structs::Mission*));
        for (int i = 0; i < missionCount; i++) {
            Structs::Mission* mission =
                new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Scripts\\Mission.cpp", 110, 1)
                    Structs::Mission;
            mission->Read(data);
            missions[i] = mission;
        }
    }
}
