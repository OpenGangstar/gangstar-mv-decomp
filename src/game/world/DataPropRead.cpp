// Reconstructed from Miami retail assembly.
// Data::Prop::read is generated pydata reader code
// (strct/Prop_pystruct_read.h). It reads three length-prefixed strings.
// For each one it:
// - reads the length (byte-swapped on big-endian hosts);
// - frees the old buffer;
// - allocates length + 1 bytes;
// - reads the characters and terminates them.
// IStreamBase follows src/game/persistence/StreamReader.cpp. Field names are
// placeholders. Retail binds read WEAK (header-defined).

class IStreamBase {
public:
    virtual ~IStreamBase() {}
    virtual unsigned long long size() const = 0;
    virtual bool canRead() const = 0;
    virtual bool canWrite() const = 0;
    virtual unsigned long long read(unsigned char* destination, unsigned long long size) = 0;
};

class StreamReader {
public:
    static bool readStringEx(IStreamBase* stream, char* text, unsigned long long length);
};

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

template <class T>
inline void readPyValue(IStreamBase* stream, T& value)
{
    stream->read(reinterpret_cast<unsigned char*>(&value), sizeof(T));
    int one = 1;
    if (*reinterpret_cast<char*>(&one) == 0) {
        char* low = reinterpret_cast<char*>(&value);
        char* high = low + sizeof(T) - 1;
        while (low < high) {
            *low ^= *high;
            *high ^= *low;
            *low ^= *high;
            ++low;
            --high;
        }
    }
}

#define PY_READ_STRING(length, text, line)                                        \
    readPyValue(stream, length);                                                  \
    if (text)                                                                     \
        delete[] text;                                                            \
    text = static_cast<char*>(CustomAlloc(length + 1,                             \
        "..\\..\\..\\project_vs2008/..\\data\\build_data\\pydata/strct/Prop_pystruct_read.h", \
        line, 2));                                                                \
    StreamReader::readStringEx(stream, text, length);                             \
    text[length] = 0

namespace Data {
class Prop {
public:
    void read(IStreamBase* stream) __attribute__((weak));

    int unknown0;
    unsigned int nameLength;    // +4
    char* name;        // +8
    unsigned int modelLength;   // +12
    char* model;       // +16
    unsigned int extraLength;   // +20
    char* extra;       // +24
};
}

void Data::Prop::read(IStreamBase* stream)
{
    PY_READ_STRING(nameLength, name, 17);
    PY_READ_STRING(modelLength, model, 27);
    PY_READ_STRING(extraLength, extra, 37);
}
