// Adapted from gangstar-wch-decomp commit
// 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/DataStream.cpp, DataStream.h and Stream.h.
// License retained in ../rendering/WCH-LICENSE.txt.
// Partial storage/dispatch views, identical to the unsigned-short unit.
class Stream {
public:
    virtual ~Stream() = 0;
    virtual void Close() = 0;
    virtual int Read(void*, int) = 0;
protected:
    bool isOpen;
};
class DataStream : public Stream {
    Stream* stream;
    bool swapBytes;
public:
    virtual int Read(void*, int);
    int ReadUnsignedShort();
    short ReadShort();
};

short DataStream::ReadShort()
{
    return static_cast<short>(ReadUnsignedShort());
}
