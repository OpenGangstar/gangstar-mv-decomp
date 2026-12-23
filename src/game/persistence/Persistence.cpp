// Persistence.cpp: one source for the retail translation unit Persistence.cpp
// (STT_FILE #4695), verified in miami_tu_v1. It merges the bodies of the former
// per-function units (the earlier Persistence.cpp, PersistenceBlocks.cpp,
// PersistenceDerivedBlocks.cpp, PersistenceBlockSizes.cpp, PersistenceSeekBlock.cpp
// and PersistenceDestructors.cpp) and pool work from PersistenceBlockString.cpp,
// PersistenceBlockStringConstructors.cpp and PersistenceLifecycle.cpp on one class
// view. Functions appear in retail address order. The five vtables (Persistence and
// its Block, BlockString, BlockIntPair and BlockInt) are emitted here, as in retail.
// The Block, BlockInt and BlockIntPair destructors are inline (retail WEAK).
// Under -fPIC the global Block::Size can be interposed, so GCC calls it instead of
// inlining it, as retail does.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/Persistence.cpp and Persistence.h. MIT notice retained in
// src/game/rendering/WCH-LICENSE.txt. Miami differences are reconstructed from
// Miami retail assembly: BlockString::Read accepts an empty string and allocates
// through CustomAlloc, and Block::Write stores the payload size after the id.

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

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

#define PERSISTENCE_FILE "..\\..\\..\\project_vs2008/..\\sources\\Game\\Persistence\\Persistence.cpp"

// Stream/DataStream vtable: +12 Read, +16 Write, +20 Seek, +24 Tell.
// Byte +4 is Stream::isOpen.
class DataStream {
public:
    virtual ~DataStream();
    virtual void Close();
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    bool IsOpen() const { return isOpen; }
    int ReadInt();
    void WriteInt(int value);

private:
    bool isOpen; // +4
};

class Persistence {
public:
    // Block vtable: +8 Read, +12 Write, +16 Size.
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
        virtual ~BlockInt() {}
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        virtual int Size() const;
        int value; // +12
    };

    struct BlockIntPair : public Block {
        virtual ~BlockIntPair() {}
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        virtual int Size() const;
        int first;  // +12
        int second; // +16
    };

    struct BlockString : public Block {
        BlockString();
        virtual ~BlockString();
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        virtual int Size() const;
        int length; // +12
        char* text; // +16
    };

    Persistence();
    virtual ~Persistence();
    void SetDataStream(DataStream* stream);
    bool WriteBlock(const Block& block);
    bool PeekBlock(Block& block);
    bool ReadBlock(Block& block);
    bool SeekBlock(int id);
    bool Reset();

private:
    DataStream* stream; // +4
};

Persistence::Persistence()
    : stream(0)
{
}

Persistence::~Persistence()
{
}

int Persistence::Block::Size() const
{
    return 8;
}

int Persistence::BlockInt::Size() const { return Block::Size() + 4; }
int Persistence::BlockIntPair::Size() const { return Block::Size() + 8; }

Persistence::BlockString::BlockString()
    : length(0), text(0)
{
}

int Persistence::BlockString::Size() const { return Block::Size() + 4 + length; }

void Persistence::SetDataStream(DataStream* value)
{
    stream = value;
}

bool Persistence::WriteBlock(const Block& block)
{
    if (!stream || !stream->IsOpen()) return false;
    int start = stream->Tell();
    block.Write(stream);
    int end = stream->Tell();
    return end - start == block.Size();
}

bool Persistence::PeekBlock(Block& block)
{
    if (!stream || !stream->IsOpen()) return false;
    int start = stream->Tell();
    block.Read(stream);
    int end = stream->Tell();
    stream->Seek(start - end, 1);
    return block.Size() == end - start;
}

bool Persistence::ReadBlock(Block& block)
{
    if (!stream || !stream->IsOpen()) return false;
    int start = stream->Tell();
    block.Read(stream);
    int end = stream->Tell();
    return end - start == block.Size();
}

// Skips blocks until one with the requested id is next in the stream. The local
// Block's Size() call is devirtualized.
bool Persistence::SeekBlock(int id)
{
    if (!stream || !stream->IsOpen()) return false;
    Block block;
    while (PeekBlock(block)) {
        if (block.id == id) return true;
        stream->Seek(block.Size() + block.payloadSize, 1);
    }
    return false;
}

bool Persistence::Reset()
{
    if (!stream || !stream->IsOpen()) return false;
    stream->Seek(0, 0);
    return true;
}

// Deletes the string buffer (+16) and restores the base Block vtable.
Persistence::BlockString::~BlockString()
{
    delete text;
}

void Persistence::Block::Write(DataStream* stream) const
{
    stream->WriteInt(id);
    stream->WriteInt(Size() - Block::Size());
}

void Persistence::BlockString::Write(DataStream* stream) const
{
    Block::Write(stream);
    stream->WriteInt(length);
    if (length > 0) stream->Write(text, length);
}

void Persistence::BlockIntPair::Write(DataStream* stream) const
{
    Block::Write(stream);
    stream->WriteInt(first);
    stream->WriteInt(second);
}

void Persistence::BlockInt::Write(DataStream* stream) const
{
    Block::Write(stream);
    stream->WriteInt(value);
}

void Persistence::Block::Read(DataStream* stream)
{
    id = stream->ReadInt();
    payloadSize = stream->ReadInt();
}

void Persistence::BlockIntPair::Read(DataStream* stream)
{
    Block::Read(stream);
    first = stream->ReadInt();
    second = stream->ReadInt();
}

void Persistence::BlockInt::Read(DataStream* stream)
{
    Block::Read(stream);
    value = stream->ReadInt();
}

void Persistence::BlockString::Read(DataStream* stream)
{
    Block::Read(stream);
    length = stream->ReadInt();
    if (length >= 0) {
        text = static_cast<char*>(CustomAlloc(length + 1, PERSISTENCE_FILE, 87, 2));
        if (length > 0)
            stream->Read(text, length);
        int end = length;
        text[end] = 0;
    }
}
