// BufferStream.cpp translation unit (retail sources/IO/DataStream/BufferStream.cpp),
// merged from the per-function units. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/persistence/BufferStream.cpp,
// BufferStream.h and Stream.h. MIT notice retained in src/game/world/WCH-LICENSE.txt.
// Miami Close additionally clears the released pointer before restoring the
// local buffer. Tell is header-inline (weak in retail); the BufferStream vtable,
// emitted here with the destructor, references it. ReadString, ReserveBuffer and
// the (int, int, void*, bool) constructors were retired into this unit from their
// profiled units (buffer-stream-read-string, -reserve-buffer, -constructors).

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

extern "C" void* memcpy(void*, const void*, __SIZE_TYPE__);
void* CustomAlloc(unsigned int size, const char* source, int line, int category);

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

protected:
    bool isOpen; // +4
};

class BufferStream : public Stream {
public:
    BufferStream();
    BufferStream(int mode, int size, void* buffer);
    BufferStream(int mode, int size, void* buffer, bool ownBuffer);
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const { return position; }
    virtual void Write(Stream& source, int size);
    char* GetPtr() const;
    char* GetBytes(int count);
    int ReadString(char** out);
    void ReserveBuffer(int size);
    void Open(int mode, int size, void* buffer);
    void Open(int mode, int size, void* buffer, bool ownBuffer);

private:
    char localBuffer[1024]; // +5
    int mode;               // +0x408
    char* data;             // +0x40c
    int size;               // +0x410
    int capacity;           // +0x414
    int position;           // +0x418
    bool ownsBuffer;        // +0x41c
};

char* BufferStream::GetPtr() const
{
    return data + position;
}

char* BufferStream::GetBytes(int count)
{
    Seek(count, 1);
    return data + position - count;
}

int BufferStream::Read(void* destination, int count)
{
    if (position + count > size) count = size - position;
    memcpy(destination, data + position, count);
    position += count;
    return count;
}

int BufferStream::ReadString(char** destination)
{
    const int length = reinterpret_cast<const signed char*>(data)[position];
    const int count = length + 1;
    *destination = static_cast<char*>(CustomAlloc(
        count, "..\\..\\..\\project_vs2008/..\\sources\\IO\\DataStream\\BufferStream.cpp", 158, 2));
    memcpy(*destination, data + position + 1, length);
    (*destination)[length] = '\0';
    position += count;
    return count;
}

void BufferStream::Close()
{
    if (ownsBuffer) {
        if (data && data != localBuffer) {
            delete[] data;
            data = 0;
        }
        data = localBuffer;
        size = 0;
        capacity = 1024;
    }
    isOpen = false;
}

BufferStream::~BufferStream()
{
    Close();
}

void BufferStream::ReserveBuffer(int requested)
{
    if (capacity < requested) {
        int allocation = requested * 2;
        if (allocation < 1024)
            allocation = 1024;
        char* replacement = static_cast<char*>(CustomAlloc(
            allocation, "..\\..\\..\\project_vs2008/..\\sources\\IO\\DataStream\\BufferStream.cpp", 28, 2));
        if (size > 0)
            memcpy(replacement, data, size);
        if (data != localBuffer) {
            delete[] data;
            data = 0;
        }
        data = replacement;
        capacity = allocation;
    }
}

void BufferStream::Write(Stream& source, int count)
{
    if (position + count > size) {
        if (position + count <= capacity) size = position + count;
        else if (ownsBuffer) ReserveBuffer(position + count);
    }
    source.Read(data, count);
    position += count;
}

void BufferStream::Seek(int offset, int origin)
{
    int destination = position;
    if (origin == 0)
        destination = offset;
    else if (origin == 1)
        destination += offset;
    else if (origin == 2)
        destination = size + offset;

    if (destination < 0) {
        position = 0;
    } else if (destination > size) {
        if (ownsBuffer && (mode & 2)) {
            if (destination > capacity)
                ReserveBuffer(destination);
            position = size;
        }
    } else {
        position = destination;
    }
}

int BufferStream::Write(const void* source, int count)
{
    int endPosition = position + count;
    if (endPosition > size) {
        if (endPosition <= capacity) {
            size = endPosition;
        } else {
            if (ownsBuffer) {
                ReserveBuffer(endPosition);
                endPosition = position + count;
            }
            size = endPosition;
        }
    }
    memcpy(data + position, source, count);
    position += count;
    return count;
}

void BufferStream::Open(int flags, int length, void* buffer)
{
    Close();
    mode = flags;
    position = 0;
    size = 0;

    if (buffer) {
        size = length;
        data = static_cast<char*>(buffer);
        capacity = length;
        ownsBuffer = false;
    } else {
        ownsBuffer = true;
        data = localBuffer;
        capacity = 1024;
        ReserveBuffer(length);
        size = length;
    }

    isOpen = true;
}

void BufferStream::Open(int flags, int length, void* buffer, bool ownBuffer)
{
    Open(flags, length, buffer);
    ownsBuffer = ownBuffer;
}

BufferStream::BufferStream(int flags, int length, void* buffer)
    : data(0), capacity(0), position(0), ownsBuffer(true)
{
    Open(flags, length, buffer);
}

BufferStream::BufferStream(int flags, int length, void* buffer, bool ownBuffer)
    : data(0), capacity(0), position(0), ownsBuffer(true)
{
    Open(flags, length, buffer, ownBuffer);
}

BufferStream::BufferStream()
    : mode(0), data(0), size(0), capacity(0), position(0), ownsBuffer(false)
{
}
