// Adapted from gangstar-wch-decomp commit
// 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/DataStream.cpp, DataStream.h and Stream.h.
// License retained in ../rendering/WCH-LICENSE.txt.
// Partial storage/dispatch views: Write slot16, swapBytes at this+12.
// The ordinary virtual destructor is declared, not defined or emitted here.
class Stream {
public:
    virtual ~Stream();
    virtual void Close();
    virtual int Read(void*, int) = 0;
    virtual int Write(const void*, int) = 0;
protected:
    bool isOpen;
};

class DataStream : public Stream {
    Stream* stream;
    bool swapBytes;
public:
    virtual int Read(void*, int);
    virtual int Write(const void*, int);
    void WriteInt(int value);
    void WriteFloat(float value);
};

#define Reverse32(value) (((value & 255) << 24) | ((value >> 24) & 255) \
                         | ((value & 0x00ff0000) >> 8) | ((value & 0x0000ff00) << 8))

void DataStream::WriteInt(int value)
{
    value = swapBytes ? Reverse32(value) : value;
    Write(&value, 4);
}

void DataStream::WriteFloat(float value)
{
    union { float f; int i; } word;
    const int& bits = reinterpret_cast<const int&>(value);
    word.i = swapBytes ? Reverse32(bits) : bits;
    value = word.f;
    Write(&value, 4);
}

#undef Reverse32
