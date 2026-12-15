// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/Persistence.cpp:98. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI views. Virtual slot order follows WCH Stream.h and
// Persistence.h and agrees with the Miami call offsets used below.
// Block::Write and Block::Read are retail externals for these overrides.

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
