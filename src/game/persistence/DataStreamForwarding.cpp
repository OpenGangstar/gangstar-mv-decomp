// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/DataStream.cpp. See src/game/world/WCH-LICENSE.txt.
// Stream slots follow WCH Stream.h (Read +12, Write +16, Seek +20);
// DataStream stores its wrapped stream at +8.

class Stream {
public:
    virtual ~Stream();
    virtual void Close();
    virtual int Read(void* destination, int size) = 0;
    virtual int Write(const void* source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;

protected:
    bool isOpen; // +4
};

class DataStream : public Stream {
public:
    // Out-of-line destructor keeps the vtable (key function) out of this unit.
    virtual ~DataStream();
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    void Skip(int size);

private:
    Stream* stream; // +8
    bool swapBytes; // +12
};

int DataStream::Read(void* destination, int size)
{
    return stream->Read(destination, size);
}

int DataStream::Write(const void* source, int size)
{
    return stream->Write(source, size);
}

void DataStream::Skip(int size)
{
    Seek(size, 1);
}
