// Reconstructed from Miami retail assembly.
// Preferences::GetOrientation reads a saved orientation from the named
// preferences file. It opens the file for reading (FileStream flags 129)
// and wraps it in a native-endian DataStream for Persistence. Then it reads
// up to ten blocks, looking for the integer block with id 8. It returns
// that block's value, or -1 when the file is missing, empty or has no such
// block. The FileStream holds a char path buffer, so -fstack-protector
// (retail's flag for this file) guards the frame. FileStream as in
// PreferencesExist.cpp (0x574 bytes); the Block shapes are those in
// PersistenceBlocks.cpp. The Block destructors are inline here; they only
// restore vtable pointers. Undefined Read overrides keep the Stream and
// DataStream vtables out of this object.
class Stream {
public:
    virtual ~Stream() {}
    virtual int Read(void* buffer, int size);   // keeps the vtable external
};

struct NativeFileStorage {
    unsigned int streamState[0x20 / 4];
    char path[0x400];
    unsigned int pathFlags;
    unsigned int implementationState[(0x564 - 0x424) / 4];
    void* implementation;
};

class FileStream : public Stream {
public:
    FileStream(const char* name, int flags);
    virtual ~FileStream();
    bool IsValid() const;
    int Size();

private:
    bool isOpen;   // +4
    unsigned char streamPadding[3];
    NativeFileStorage file;
    void* alternateFile;
};

typedef char FileStreamSize[sizeof(FileStream) == 0x574 ? 1 : -1];

class DataStream : public Stream {
public:
    enum endian { NATIVE_ENDIAN = 0 };
    DataStream(Stream& stream, endian order);
    virtual int Read(void* buffer, int size);   // keeps the vtable external

private:
    Stream* stream;   // +4
    int order;        // +8
    int position;     // +12
};

class Persistence {
public:
    struct Block {
        Block() {}
        virtual ~Block() {}
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        virtual int Size() const;
        int id;          // +4
        int payloadSize; // +8
    };

    struct BlockInt : public Block {
        BlockInt() {}
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        int value; // +12
    };

    void SetDataStream(DataStream* stream);
    bool ReadBlock(Block& block);
};

class Preferences : public Persistence {
public:
    int GetOrientation(const char* name);
};

int Preferences::GetOrientation(const char* name)
{
    FileStream file(name, 129);
    if (!file.IsValid())
        return -1;
    DataStream stream(file, DataStream::NATIVE_ENDIAN);
    SetDataStream(&stream);
    if (file.Size() > 0) {
        BlockInt block;
        for (int i = 0; i < 10; ++i) {
            ReadBlock(block);
            if (block.id == 8)
                return block.value;
        }
    }
    return -1;
}
