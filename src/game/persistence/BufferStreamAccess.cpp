// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/BufferStream.cpp:20. See src/game/world/WCH-LICENSE.txt.
// Miami Close additionally clears the released pointer before restoring
// the local buffer.

extern "C" void* memcpy(void*, const void*, __SIZE_TYPE__);

class Stream {
public:
    virtual ~Stream();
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
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream& source, int size);
    char* GetPtr() const;
    char* GetBytes(int count);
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

void BufferStream::Open(int flags, int length, void* buffer, bool ownBuffer)
{
    Open(flags, length, buffer);
    ownsBuffer = ownBuffer;
}
