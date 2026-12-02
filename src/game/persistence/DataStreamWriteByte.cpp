// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/DataStream.cpp, DataStream.h and Stream.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
// Partial storage view consistent with the independently inspected constructor.
class Stream {
public:
    virtual ~Stream() = 0;
    virtual void Close() = 0;
    virtual int Read(void*, int) = 0;
    virtual int Write(const void*, int) = 0;
    void Write(char value);
protected:
    bool isOpen;
};

class DataStream : public Stream {
    Stream* stream;
    bool swapBytes;
public:
    void WriteByte(int value);
    void WriteBoolean(bool value);
};

void DataStream::WriteByte(int value)
{
    stream->Write(static_cast<char>(value));
}

void DataStream::WriteBoolean(bool value)
{
    stream->Write(static_cast<char>(value));
}
