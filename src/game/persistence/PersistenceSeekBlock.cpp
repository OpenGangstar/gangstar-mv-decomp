// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/Persistence.cpp Persistence::SeekBlock. See
// src/game/world/WCH-LICENSE.txt. ABI views follow PersistenceBlocks.cpp.
// Persistence::SeekBlock skips blocks until one with the requested id is
// next in the stream. The local Block has an inline constructor and an
// empty inline destructor; its Size() call is devirtualized.

class DataStream {
public:
    virtual ~DataStream();
    virtual void Close();
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    bool IsOpen() const { return isOpen; }
private:
    bool isOpen; // +4
};

class Persistence {
public:
    struct Block {
        virtual ~Block() {}
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        virtual int Size() const;
        int id;          // +4
        int payloadSize; // +8
    };

    virtual ~Persistence();
    bool PeekBlock(Block& block);
    bool SeekBlock(int id);

private:
    DataStream* stream; // +4
};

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
