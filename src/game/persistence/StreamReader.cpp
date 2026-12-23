// StreamReader.cpp: Miami translation unit (retail file symbol index 188).
// Adapted from OpenGangstar West Coast Hustle, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984, StreamReader.cpp and headers.
// See src/game/rendering/WCH-LICENSE.txt for the retained MIT notice.
// This isolated model uses the observed seven-slot IStreamBase interface prefix.
// Complete class layouts and the original return-type spelling remain unverified.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

class IStreamBase {
public:
    virtual ~IStreamBase() {}
    virtual unsigned long long size() const = 0;
    virtual bool canRead() const = 0;
    virtual bool canWrite() const = 0;
    virtual unsigned long long read(unsigned char* destination, unsigned long long size) = 0;
    virtual unsigned long long write(const unsigned char* source, unsigned long long size) = 0;
};

class StreamReader {
public:
    static bool writeString(IStreamBase* stream, const char* text, unsigned long long length);
    static bool readStringEx(IStreamBase* stream, char* text, unsigned long long length);
    template<class T> static T readAs(IStreamBase* stream);
    static bool readString(IStreamBase* stream, char* text, unsigned long long capacity);
};

template<class T> T StreamReader::readAs(IStreamBase* stream)
{
    T value;
    stream->read(reinterpret_cast<unsigned char*>(&value), sizeof(value));
    return value;
}

bool StreamReader::readString(IStreamBase* stream, char* text, unsigned long long capacity)
{
    unsigned long long length = readAs<unsigned int>(stream);
    unsigned long long count = length;
    if (count > capacity - 1) count = capacity - 1;
    stream->read(reinterpret_cast<unsigned char*>(text), count);
    text[count] = 0;
    return capacity > length;
}

bool StreamReader::writeString(IStreamBase* stream, const char* text, unsigned long long length)
{
    unsigned int prefix = length;
    stream->write(reinterpret_cast<const unsigned char*>(&prefix), sizeof(prefix));
    stream->write(reinterpret_cast<const unsigned char*>(text), length);
    return true;
}

bool StreamReader::readStringEx(IStreamBase* stream, char* text, unsigned long long length)
{
    return stream->read(reinterpret_cast<unsigned char*>(text), length) == length;
}
