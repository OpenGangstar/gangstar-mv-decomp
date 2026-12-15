// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/Persistence.cpp:80. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI views. Virtual slot order follows WCH Stream.h and
// Persistence.h and agrees with the Miami call offsets used below.

// Stream/DataStream vtable: +8 Read, +16 Write, +20 Seek, +24 Tell.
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
        virtual ~Block();
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        virtual int Size() const;
        int id;          // +4
        int payloadSize; // +8
    };

    struct BlockInt : public Block {
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        int value; // +12
    };

    struct BlockIntPair : public Block {
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        int first;  // +12
        int second; // +16
    };

    struct BlockString : public Block {
        virtual void Write(DataStream* stream) const;
        int length; // +12
        char* text; // +16
    };

    virtual ~Persistence();
    bool PeekBlock(Block& block);
    bool WriteBlock(const Block& block);
    bool Reset();
    bool ReadBlock(Block& block);

private:
    DataStream* stream; // +4
};

bool Persistence::PeekBlock(Block& block)
{
    if (!stream || !stream->IsOpen()) return false;
    int start = stream->Tell();
    block.Read(stream);
    int end = stream->Tell();
    stream->Seek(start - end, 1);
    return block.Size() == end - start;
}

void Persistence::Block::Write(DataStream* stream) const
{
    stream->WriteInt(id);
    stream->WriteInt(Size() - Block::Size());
}

void Persistence::Block::Read(DataStream* stream)
{
    id = stream->ReadInt();
    payloadSize = stream->ReadInt();
}

bool Persistence::WriteBlock(const Block& block)
{
    if (!stream || !stream->IsOpen()) return false;
    int start = stream->Tell();
    block.Write(stream);
    int end = stream->Tell();
    return end - start == block.Size();
}

bool Persistence::Reset()
{
    if (!stream || !stream->IsOpen()) return false;
    stream->Seek(0, 0);
    return true;
}

bool Persistence::ReadBlock(Block& block)
{
    if (!stream || !stream->IsOpen()) return false;
    int start = stream->Tell();
    block.Read(stream);
    int end = stream->Tell();
    return end - start == block.Size();
}
