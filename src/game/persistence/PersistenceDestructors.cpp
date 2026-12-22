// Reconstructed from Miami retail assembly.
// Persistence::BlockString's destructor deletes the string buffer (+16)
// and restores the base Block vtable. Block's destructor is inline (it is
// weak in retail). Persistence's destructor is empty. The selected deleting
// destructors (D0) call the complete-object destructors and free the
// object. Defining these key functions emits both classes' vtables; the
// other slots refer to retail functions.

class DataStream;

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

    struct BlockString : public Block {
        virtual ~BlockString();
        virtual void Read(DataStream* stream);
        virtual void Write(DataStream* stream) const;
        virtual int Size() const;
        int length; // +12
        char* text; // +16
    };

    virtual ~Persistence();
private:
    DataStream* stream; // +4
};

Persistence::BlockString::~BlockString()
{
    delete text;
}

Persistence::~Persistence()
{
}
