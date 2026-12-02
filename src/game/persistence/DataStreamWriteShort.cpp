// Adapted from gangstar-wch-decomp commit
// 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/DataStream.cpp, DataStream.h and Stream.h.
// License retained in ../rendering/WCH-LICENSE.txt.
// Partial storage/dispatch declarations; no destructor or vtable body.
class Stream {
public:
    virtual ~Stream();
    virtual void Close();
    virtual int Read(void*, int) = 0;
    virtual int Write(const void*, int) = 0;
protected:
    bool isOpen;
};
class DataStream : public Stream {
    Stream* stream;
    bool swapBytes;
public:
    virtual int Read(void*, int);
    virtual int Write(const void*, int);
    void WriteShort(int value);
    void WriteUTF(const char* text);
};

void DataStream::WriteShort(int value)
{
    unsigned short word = swapBytes ?
        (static_cast<unsigned int>(static_cast<unsigned short>(value)) >> 8) |
        (static_cast<unsigned int>(static_cast<unsigned short>(value)) << 8) : value;
    Write(&word, 2);
}
