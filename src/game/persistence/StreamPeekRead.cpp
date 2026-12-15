// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/Stream.cpp:23. See src/game/world/WCH-LICENSE.txt.
// Miami sign-extends Read() (ldrb + lsl/asr #24); modelled as a signed char
// return so plain-char flags still match.

class Stream {
public:
    virtual ~Stream();
    virtual void Close();
    virtual int Read(void* destination, int size) = 0; // +12
    virtual int Write(const void* source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;     // +20
    virtual int Tell() const = 0;                      // +24
    virtual void Write(Stream& source, int size);
    virtual int Peek(void* destination, int size);

    // Miami sign-extends the byte result; the return type is inferred.
    signed char Read();

protected:
    bool isOpen; // +4
};

signed char Stream::Read()
{
    signed char value;
    Read(&value, 1);
    return value;
}

int Stream::Peek(void* destination, int size)
{
    int position = Tell();
    int count = Read(destination, size);
    Seek(position, 0);
    return count;
}
