// Adapted from WCH Stream.cpp:34–44 at 69988911f45f44aa0abe5305ed57be7161e1d984.
// The WCH MIT notice is retained in src/game/rendering/WCH-LICENSE.txt.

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

