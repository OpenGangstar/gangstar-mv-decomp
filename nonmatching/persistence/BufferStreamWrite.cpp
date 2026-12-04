// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/BufferStream.cpp, BufferStream.h and Stream.h.
// MIT notice retained in src/game/rendering/WCH-LICENSE.txt.

extern "C" void* memcpy(void*, const void*, __SIZE_TYPE__);

// Isolated inheritance and storage declarations for the Write body.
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
    bool isOpen;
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
    void ReserveBuffer(int requested);

private:
    char localBuffer[1024];
    int mode;
    char* data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
};


int BufferStream::Write(const void* source, int count)
{
    if (position + count > size) {
        if (position + count > capacity) {
            int endPosition = position + count;
            if (ownsBuffer) {
                ReserveBuffer(endPosition);
                endPosition = position + count;
            }
            size = endPosition;
        } else {
            size = position + count;
        }
    }
    memcpy(data + position, source, count);
    position += count;
    return count;
}
