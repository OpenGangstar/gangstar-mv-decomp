// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/BufferStream.cpp, BufferStream.h and Stream.h.
// MIT notice retained in src/game/rendering/WCH-LICENSE.txt.

// Isolated ARM C++ ABI declarations for the four-argument constructor.
class Stream {
public:
    Stream();
    virtual ~Stream();
    virtual void Close();
    virtual int Read(void* destination, int size) = 0;
    virtual int Write(const void* source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream& source, int size);
    virtual int Peek(void* destination, int size);

protected:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    BufferStream(int flags, int length, void* buffer, bool ownBuffer);
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream& source, int size);
    void Open(int flags, int length, void* buffer, bool ownBuffer);

private:
    char localBuffer[1024];
    int mode;
    char* data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
};

BufferStream::BufferStream(int flags, int length, void* buffer, bool ownBuffer)
    : data(0), capacity(0), position(0), ownsBuffer(true)
{
    Open(flags, length, buffer, ownBuffer);
}
