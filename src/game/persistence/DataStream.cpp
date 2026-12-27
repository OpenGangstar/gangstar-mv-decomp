// DataStream.cpp: one source for the retail translation unit DataStream.cpp
// (STT_FILE #16436), verified in miami_tu_v1. It merges the bodies of the former
// per-function units (DataStreamBytes.cpp ... DataStreamWriteUTF.cpp) on one class
// view. Functions appear in retail address order. DataStream::Read is the key
// function, so the DataStream vtable and its inline (retail WEAK) destructors are
// emitted here, as in retail; the Stream vtable stays external (Stream::Close is its
// key function).
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/DataStream.cpp, DataStream.h and Stream.h. MIT notice
// retained in src/game/rendering/WCH-LICENSE.txt. See
// docs/STREAM-DATASTREAM-ABI.md for the class layout. Miami differences are
// reconstructed from Miami retail assembly: the constructor copies the wrapped
// stream's open flag and swaps bytes when the requested endianness (1 = big)
// differs from the host's, and ReadAndAllocateString returns the shared gEmptyChar
// buffer for an empty string.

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

extern "C" unsigned int strlen(const char* text);

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

// Shared buffer for empty strings. memory.cpp uses it too.
char gEmptyChar[4];

class Stream {
public:
    Stream();
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void* destination, int size) = 0;
    virtual int Write(const void* source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream& source, int size);
    virtual int Peek(void* destination, int size);

    signed char Read();
    void Write(char value);

protected:
    bool isOpen;    // +4
    friend class DataStream;
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian = 0, BigEndian = 1 };

    DataStream(Stream& stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;

    void Skip(int size);
    int ReadUnsignedShort();
    short ReadShort();
    int ReadInt();
    float ReadFloat();
    char* ReadUTF(char* text, int capacity);
    char* ReadString(char* text, int capacity);
    void WriteShort(int value);
    void WriteInt(int value);
    void WriteFloat(float value);
    unsigned char Peek1();
    int Peek2();
    int Peek4();
    void WriteUTF(const char* text);
    void WriteByte(int value);
    void WriteBoolean(bool value);
    char* ReadAndAllocateString();
    unsigned char ReadUnsignedByte();
    signed char ReadByte();
    bool ReadBoolean();

private:
    Stream* stream;   // +8
    bool swapBytes;   // +12
};

#define Reverse32(value) (((value & 255) << 24) | ((value >> 24) & 255) \
                         | ((value & 0x00ff0000) >> 8) | ((value & 0x0000ff00) << 8))

int DataStream::Read(void* destination, int size)
{
    return stream->Read(destination, size);
}

int DataStream::Write(const void* source, int size)
{
    return stream->Write(source, size);
}

void DataStream::Seek(int offset, int origin)
{
    stream->Seek(offset, origin);
}

int DataStream::Tell() const
{
    return stream->Tell();
}

void DataStream::Skip(int size)
{
    Seek(size, 1);
}

int DataStream::ReadUnsignedShort()
{
    unsigned short value = 0;
    Read(&value, 2);
    return swapBytes ? static_cast<unsigned short>(
        (static_cast<unsigned int>(value) >> 8) |
        (static_cast<unsigned int>(value) << 8)) : value;
}

short DataStream::ReadShort()
{
    return static_cast<short>(ReadUnsignedShort());
}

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

char* DataStream::ReadUTF(char* text, int)
{
    int length = ReadShort();
    Read(text, length);
    text[length] = 0;
    return text;
}

char* DataStream::ReadString(char* text, int)
{
    int length = ReadInt();
    Read(text, length);
    text[length] = 0;
    return text;
}

void DataStream::WriteShort(int value)
{
    unsigned short word = swapBytes ?
        (static_cast<unsigned int>(static_cast<unsigned short>(value)) >> 8) |
        (static_cast<unsigned int>(static_cast<unsigned short>(value)) << 8) : value;
    Write(&word, 2);
}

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

unsigned char DataStream::Peek1()
{
    unsigned char value;
    stream->Peek(&value, 1);
    return value;
}

int DataStream::Peek2()
{
    unsigned short value;
    stream->Peek(&value, 2);
    return swapBytes ? static_cast<unsigned short>(
        (static_cast<unsigned int>(value) >> 8) |
        (static_cast<unsigned int>(value) << 8)) : value;
}

int DataStream::Peek4()
{
    int value;
    stream->Peek(&value, 4);
    return swapBytes ? ((value & 255) << 24) | ((value >> 24) & 255) |
        ((value & 0x00ff0000) >> 8) | ((value & 0x0000ff00) << 8) : value;
}

#undef Reverse32

void DataStream::WriteUTF(const char* text)
{
    int length = strlen(text);
    WriteShort(length);
    Write(text, length);
}

void DataStream::WriteByte(int value)
{
    stream->Write(static_cast<char>(value));
}

void DataStream::WriteBoolean(bool value)
{
    stream->Write(static_cast<char>(value));
}

// Reads a length and that many bytes into a new terminated buffer. Allocations are
// tagged with the function name, line 183 and memory hint 2.
char* DataStream::ReadAndAllocateString()
{
    int length = ReadInt();
    char* text;
    if (length == 0)
        text = gEmptyChar;
    else
        text = static_cast<char*>(CustomAlloc(length + 1, "ReadAndAllocateString", 183, 2));
    Read(text, length);
    text[length] = 0;
    return text;
}

unsigned char DataStream::ReadUnsignedByte()
{
    return stream->Read();
}

signed char DataStream::ReadByte()
{
    return stream->Read();
}

bool DataStream::ReadBoolean()
{
    int value = stream->Read();
    return value == 0 ? 0 : 1;
}

DataStream::DataStream(Stream& source, endian order)
    : stream(&source)
{
    isOpen = source.isOpen;
    int one = 1;
    swapBytes = (order == BigEndian) ^ (*reinterpret_cast<unsigned char*>(&one) == 0);
}
