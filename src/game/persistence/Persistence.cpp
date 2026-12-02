// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/Persistence.cpp and Persistence.h.
// License retained in ../rendering/WCH-LICENSE.txt.
class DataStream;

// Partial storage view. Constructor stores establish a vtable pointer at
// offset zero followed by the stream pointer at offset four.
class Persistence {
    const void* vtable;
    DataStream* stream;
public:
    // Layout-independent body; original block layout and virtual slots
    // remain outside this isolated verification.
    class Block {
    public:
        int Size() const;
    };

    void SetDataStream(DataStream*);
};

int Persistence::Block::Size() const
{
    return 8;
}

void Persistence::SetDataStream(DataStream* value)
{
    stream = value;
}
