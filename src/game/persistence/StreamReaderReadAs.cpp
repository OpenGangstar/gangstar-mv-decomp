// Reconstructed from Miami retail assembly; IStreamBase follows
// gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/IStreamBase.h. See src/game/world/WCH-LICENSE.txt.

class IStreamBase {
public:
    virtual ~IStreamBase() {}
    virtual unsigned long long size() const = 0;
    virtual bool canRead() const = 0;
    virtual bool canWrite() const = 0;
    virtual unsigned long long read(unsigned char* destination, unsigned long long size) = 0; // +20
    virtual unsigned long long write(const unsigned char* source, unsigned long long size) = 0;
};

class StreamReader {
public:
    template <typename T>
    static void readAs(IStreamBase* stream, T* value)
    {
        stream->read(reinterpret_cast<unsigned char*>(value), sizeof(T));
    }
};

template void StreamReader::readAs<int>(IStreamBase*, int*);
template void StreamReader::readAs<unsigned int>(IStreamBase*, unsigned int*);
template void StreamReader::readAs<bool>(IStreamBase*, bool*);
