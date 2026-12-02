// Adapted from gangstar-wch-decomp commit
// 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/DataStream.cpp, DataStream.h and Stream.h.
// License retained in ../rendering/WCH-LICENSE.txt.
// Partial dispatch/storage views: stream pointer +8, Seek slot20,
// Tell slot24. Complete class definitions require further reconciliation.
class Stream {
public:
    virtual ~Stream() = 0;
    virtual void Close() = 0;
    virtual int Read(void*, int) = 0;
    virtual int Write(const void*, int) = 0;
    virtual void Seek(int, int) = 0;
    virtual int Tell() const = 0;
protected:
    bool isOpen;
};

class DataStream : public Stream {
    Stream* stream;
    bool swapBytes;
public:
    virtual int Read(void*, int);
    virtual int Write(const void*, int);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
};

void DataStream::Seek(int offset, int origin)
{
    stream->Seek(offset, origin);
}

int DataStream::Tell() const
{
    return stream->Tell();
}
