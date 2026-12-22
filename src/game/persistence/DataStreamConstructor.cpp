// Reconstructed from Miami retail assembly.
// DataStream wraps another Stream. It copies the wrapped stream's open flag
// and swaps bytes when the requested endianness (1 = big) differs from the
// host's, tested by the first byte of an int holding 1.
// See docs/STREAM-DATASTREAM-ABI.md for the class layout.

class Stream {
public:
    Stream();
    virtual ~Stream();
    virtual void Close();
    virtual int Read(void* destination, int size) = 0;
protected:
    bool isOpen;   // +4
    friend class DataStream;
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian = 0, BigEndian = 1 };
    DataStream(Stream& stream, endian order);
    virtual ~DataStream();
    virtual int Read(void* destination, int size);
private:
    Stream* stream;   // +8
    bool swapBytes;   // +12
};

DataStream::DataStream(Stream& source, endian order)
    : stream(&source)
{
    isOpen = source.isOpen;
    int one = 1;
    swapBytes = (order == BigEndian) ^ (*reinterpret_cast<char*>(&one) == 0);
}
