// Adapted from gangstar-wch-decomp commit
// 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/DataStream.cpp, DataStream.h and Stream.h.
// License retained in ../rendering/WCH-LICENSE.txt.
// Partial storage/dispatch views: read slot 12, stream pointer +8,
// swapBytes +12. No vtable or complete class interface is emitted.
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

int DataStream::ReadUnsignedShort()
{
    unsigned short value = 0;
    Read(&value, 2);
    return swapBytes ? static_cast<unsigned short>(
        (static_cast<unsigned int>(value) << 8) |
        (static_cast<unsigned int>(value) >> 8)) : value;
}
