// Adapted from gangstar-wch-decomp commit
// 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/DataStream.cpp and DataStream.h.
// License retained in ../rendering/WCH-LICENSE.txt.
// Partial call/storage views. The actual byte-reader instructions establish
// signed byte results and the wrapped stream pointer at this+8.
class Stream {
public:
    signed char Read();
};

class DataStream {
    const void* vtable;
    bool isOpen;
    Stream* stream;
    bool swapBytes;
public:
    unsigned char ReadUnsignedByte();
    signed char ReadByte();
    bool ReadBoolean();
};

unsigned char DataStream::ReadUnsignedByte()
{
    return stream->Read();
}

signed char DataStream::ReadByte()
{
    return stream->Read();
}

bool DataStream::ReadBoolean()
{
    int value = stream->Read();
    return value == 0 ? 0 : 1;
}
