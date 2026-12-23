// Reconstructed from Miami retail assembly.
// WorldDescriptor.cpp translation unit (retail file symbol index 2773).
// The default constructor, destructor and Structs::WorldDescriptor::Read are
// adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/WorldDescriptor.cpp and WorldDescriptor.h. See
// src/game/world/WCH-LICENSE.txt. The resource constructors are from
// misc-2's unit.
// A world descriptor is loaded from a resource id or a resource file name
// through a big-endian data stream. Miami's default constructor leaves
// every member uninitialised. The destructor releases the four owned
// character arrays in retail order and clears them. Read is the struct's
// inline (weak) reader, kept out of line as in retail. Retail builds this
// file with -fstack-protector (the resource constructors). The unit also
// carries glitch::ps::vHalf from the particle headers.
// Partial Miami ABI views; field names are placeholders.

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

template <class T> inline void SafeDeleteArray(T*& pointer)
{
    delete[] pointer;
    pointer = 0;
}

class Stream {
public:
    virtual ~Stream() {}
    virtual int Read(void* buffer, int size);
};

class ResStream : public Stream {
public:
    ResStream(int resourceId);
    ResStream(const char* fileName, int flags = 1);
    ~ResStream();

    unsigned char unknown4[4];
    char buffer[1048];
};

class DataStream : public Stream {
public:
    enum endian {
        LITTLE_ENDIAN_STREAM,
        BIG_ENDIAN_STREAM
    };

    DataStream(Stream& stream, endian order);
    virtual int Read(void* buffer, int size);
    int ReadInt();
    char* ReadAndAllocateString();

    Stream* stream;
    int order;
    int unknownc;
};

namespace Structs {
struct WorldDescriptor {
    int flags;
    char* objectsPath;  // +4
    char* scenePath;    // +8
    char* unknown12;    // +12
    int unknown16;
    char* unknown20;    // +20

    __attribute__((noinline)) void Read(DataStream& stream)
    {
        flags = stream.ReadInt();
        objectsPath = stream.ReadAndAllocateString();
        scenePath = stream.ReadAndAllocateString();
        unknown12 = stream.ReadAndAllocateString();
        unknown16 = stream.ReadInt();
        unknown20 = stream.ReadAndAllocateString();
    }
};
}

class WorldDescriptor : public Structs::WorldDescriptor {
public:
    WorldDescriptor();
    WorldDescriptor(const char* fileName);
    WorldDescriptor(int resourceId);
    ~WorldDescriptor();
};

WorldDescriptor::WorldDescriptor() {}

WorldDescriptor::WorldDescriptor(const char* fileName)
{
    ResStream resStream(fileName);
    DataStream dataStream(resStream, DataStream::BIG_ENDIAN_STREAM);
    Read(dataStream);
}

WorldDescriptor::WorldDescriptor(int resourceId)
{
    ResStream resStream(resourceId);
    DataStream dataStream(resStream, DataStream::BIG_ENDIAN_STREAM);
    Read(dataStream);
}

WorldDescriptor::~WorldDescriptor()
{
    SafeDeleteArray(scenePath);
    SafeDeleteArray(objectsPath);
    SafeDeleteArray(unknown12);
    SafeDeleteArray(unknown20);
}
