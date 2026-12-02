// Adapted from gangstar-wch-decomp commit
// 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/DataStream.cpp, DataStream.h and Stream.h.
// License retained in ../rendering/WCH-LICENSE.txt.
// Partial storage/interface view. The independently read Stream vtable
// establishes Peek at slot32. No destructor or vtable body is emitted.
class Stream {
public:
    virtual ~Stream();
    virtual void Close();
    virtual int Read(void*, int) = 0;
    virtual int Write(const void*, int) = 0;
    virtual void Seek(int, int) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream&, int);
    virtual int Peek(void*, int);
protected:
    bool isOpen;
};

class DataStream : public Stream {
    Stream* stream;
    bool swapBytes;
public:
    int Peek2();
    int Peek4();
};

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
