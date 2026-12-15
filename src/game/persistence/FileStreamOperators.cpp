// Reconstructed from Miami retail assembly (emitted from GS3DStuff.cpp).
// WriteFileStream/ReadFileStream hold an interface pointer at +0 whose
// vtable slot +12 transfers bytes, and a byte-swap flag at +4. The
// interface type name is unresolved; only the observed slot is modelled.

struct RawByteSink {
    virtual ~RawByteSink();
    virtual void slot08();
    virtual int write(const void* source, unsigned int size); // +12
};

struct RawByteSource {
    virtual ~RawByteSource();
    virtual void slot08();
    virtual int read(void* destination, unsigned int size); // +12
};

struct WriteFileStream {
    RawByteSink* file; // +0
    bool swapBytes;    // +4
};

struct ReadFileStream {
    RawByteSource* file; // +0
    bool swapBytes;      // +4
};

template <unsigned int Size>
struct ByteReverser;

template <>
struct ByteReverser<1> {
    static void Copy(unsigned char* target, const unsigned char* source)
    {
        target[0] = source[0];
    }
};

template <>
struct ByteReverser<2> {
    static void Copy(unsigned char* target, const unsigned char* source)
    {
        target[0] = source[1];
        target[1] = source[0];
    }
};

template <>
struct ByteReverser<4> {
    static void Copy(unsigned char* target, const unsigned char* source)
    {
        target[0] = source[3];
        target[1] = source[2];
        target[2] = source[1];
        target[3] = source[0];
    }
};

template <typename T>
inline void SwapBytes(T& value)
{
    unsigned char swapped[sizeof(T)];
    ByteReverser<sizeof(T)>::Copy(swapped, reinterpret_cast<const unsigned char*>(&value));
    value = *reinterpret_cast<T*>(swapped);
}

template <typename T>
WriteFileStream& operator<<(WriteFileStream& stream, const T& value)
{
    T data = value;
    if (stream.swapBytes)
        SwapBytes(data);
    stream.file->write(&data, sizeof(T));
    return stream;
}

template <typename T>
ReadFileStream& operator>>(ReadFileStream& stream, T& value)
{
    stream.file->read(&value, sizeof(T));
    if (stream.swapBytes)
        SwapBytes(value);
    return stream;
}

// Booleans are written as 0x00/0xff and read back as nonzero tests.
template <>
WriteFileStream& operator<<(WriteFileStream& stream, const bool& value)
{
    char data = value ? -1 : 0;
    stream.file->write(&data, 1);
    return stream;
}

template <>
ReadFileStream& operator>>(ReadFileStream& stream, bool& value)
{
    unsigned char data;
    stream.file->read(&data, 1);
    value = data != 0;
    return stream;
}

template WriteFileStream& operator<< <float>(WriteFileStream&, const float&);
template WriteFileStream& operator<< <unsigned int>(WriteFileStream&, const unsigned int&);
template WriteFileStream& operator<< <int>(WriteFileStream&, const int&);
template WriteFileStream& operator<< <unsigned short>(WriteFileStream&, const unsigned short&);
template WriteFileStream& operator<< <unsigned char>(WriteFileStream&, const unsigned char&);
template ReadFileStream& operator>> <float>(ReadFileStream&, float&);
template ReadFileStream& operator>> <unsigned int>(ReadFileStream&, unsigned int&);
template ReadFileStream& operator>> <unsigned short>(ReadFileStream&, unsigned short&);
