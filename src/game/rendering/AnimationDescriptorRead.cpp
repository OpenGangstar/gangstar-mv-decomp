// Reconstructed from Miami retail assembly. Data::AnimationDescriptor::read
// reads two integers, one raw byte through IStreamBase's virtual read, and
// three more integers. Each integer goes through the inline little-endian
// conversion that the Data::*::read family shares.

class IStreamBase;

struct IStreamBaseMethods {
    void (*unknown0[5])();
    void (*read)(IStreamBase*, void*, unsigned long long); // +20
};

class IStreamBase {
public:
    void read(void* buffer, unsigned long long size) { methods->read(this, buffer, size); }

    const IStreamBaseMethods* methods;
};

class StreamReader {
public:
    template<class T> static void readAs(IStreamBase* stream, T* value);
};

template<class T> inline void FromLittleEndian(T& value)
{
    int probe = 1;
    if (*reinterpret_cast<unsigned char*>(&probe) == 0) {
        unsigned char* first = reinterpret_cast<unsigned char*>(&value);
        unsigned char* last = first + sizeof(T) - 1;
        while (first < last) {
            *first ^= *last;
            *last ^= *first;
            *first ^= *last;
            ++first;
            --last;
        }
    }
}

template<class T> inline void ReadField(IStreamBase* stream, T& value)
{
    StreamReader::readAs(stream, &value);
    FromLittleEndian(value);
}

namespace Data {

class AnimationDescriptor {
public:
    void read(IStreamBase* stream);

private:
    const void* dispatch;
    int first;   // +4
    int second;  // +8
    char flag;   // +12
    int third;   // +16
    int fourth;  // +20
    int fifth;   // +24
};

void AnimationDescriptor::read(IStreamBase* stream)
{
    ReadField(stream, first);
    ReadField(stream, second);
    stream->read(&flag, 1);
    ReadField(stream, third);
    ReadField(stream, fourth);
    ReadField(stream, fifth);
}

} // namespace Data
