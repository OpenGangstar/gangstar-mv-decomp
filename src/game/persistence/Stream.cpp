// Stream.cpp: one source for the retail translation unit Stream.cpp (STT_FILE #16542),
// verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the former Stream.cpp
// (Close), StreamPeekRead.cpp, StreamWrite.cpp and StreamWriteStream.cpp units and the
// constructors reconstructed by the legacy-a worker. Functions appear in retail address order.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/Stream.cpp and Stream.h. License in ../rendering/WCH-LICENSE.txt.
// Close is the class's key function, so this TU emits the Stream vtable. The destructor is
// inline: retail binds its complete-object copy D1 WEAK (named by the vtable) and the deleting
// copy D0 GLOBAL. Read, Write, Seek and Tell are pure. Miami sign-extends Read() (ldrb +
// lsl/asr #24); it is modelled as a signed char return so plain-char flags still match.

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

class Stream {
public:
    Stream();
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void* destination, int size) = 0;  // +12
    virtual int Write(const void* source, int size) = 0; // +16
    virtual void Seek(int offset, int origin) = 0;       // +20
    virtual int Tell() const = 0;                        // +24
    virtual void Write(Stream& source, int size);
    virtual int Peek(void* destination, int size);

    signed char Read();
    void Write(char value);

protected:
    bool isOpen; // +4
};

Stream::Stream()
    : isOpen(false)
{
}

void Stream::Close()
{
    isOpen = false;
}

signed char Stream::Read()
{
    signed char value;
    Read(&value, 1);
    return value;
}

void Stream::Write(char value)
{
    Write(&value, 1);
}

void Stream::Write(Stream& source, int size)
{
    char buffer[1024];
    while (size != 0) {
        int count = size > 1024 ? 1024 : size;
        source.Read(buffer, count);
        Write(buffer, count);
        size -= count;
    }
}

int Stream::Peek(void* destination, int size)
{
    int position = Tell();
    int count = Read(destination, size);
    Seek(position, 0);
    return count;
}
