// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/Persistence.cpp:74. See src/game/world/WCH-LICENSE.txt.
// Persistence::Block::Size is a retail external.

class Persistence {
public:
    struct Block {
        virtual ~Block();
        virtual int Size() const;
        int id;          // +4
        int payloadSize; // +8
    };
    struct BlockInt : public Block {
        virtual int Size() const;
        int value; // +12
    };
    struct BlockIntPair : public Block {
        virtual int Size() const;
        int first;  // +12
        int second; // +16
    };
    struct BlockString : public Block {
        virtual int Size() const;
        int length; // +12
        char* text; // +16
    };
};

int Persistence::BlockString::Size() const { return Block::Size() + 4 + length; }
int Persistence::BlockInt::Size() const { return Block::Size() + 4; }
int Persistence::BlockIntPair::Size() const { return Block::Size() + 8; }
