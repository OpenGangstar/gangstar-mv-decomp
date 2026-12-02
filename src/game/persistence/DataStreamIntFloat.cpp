// Adapted from gangstar-wch-decomp commit
// 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/DataStream.cpp, DataStream.h and Stream.h.
// License retained in ../rendering/WCH-LICENSE.txt.
// Partial storage/dispatch view, shared with the independently verified shorts:
// Read slot 12, stream pointer +8, swapBytes +12. No vtable is emitted.
class Stream {
public:
    virtual ~Stream() = 0;
    virtual void Close() = 0;
    virtual int Read(void*, int) = 0;
protected:
    bool isOpen;
};

class DataStream : public Stream {
    Stream* stream;
    bool swapBytes;
public:
    virtual int Read(void*, int);
    int ReadInt();
    float ReadFloat();
};

#define Reverse32(value) (((value & 255) << 24) | ((value >> 24) & 255) \
                         | ((value & 0x00ff0000) >> 8) | ((value & 0x0000ff00) << 8))

int DataStream::ReadInt()
{
    int value = 0;
    Read(&value, 4);
    return swapBytes ? Reverse32(value) : value;
}

float DataStream::ReadFloat()
{
    union { float f; int i; } value;
    Read(&value.f, 4);
    value.i = swapBytes ? Reverse32(value.i) : value.i;
    return value.f;
}

#undef Reverse32
