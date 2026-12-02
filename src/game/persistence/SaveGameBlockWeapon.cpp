// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/SaveGame.cpp, SaveGame.h and Persistence.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
class DataStream {
public:
    void WriteInt(int);
    void WriteByte(int);
    int ReadInt();
    int ReadByte();
};
class Persistence {
public:
    struct Block {
        virtual ~Block();
        virtual void Read(DataStream*);
        virtual void Write(DataStream*) const;
        virtual int Size() const;
        int id;
        int payloadSize;
    };
};
class SaveGame {
public:
    struct BlockWeapon : Persistence::Block {
        virtual ~BlockWeapon();
        virtual void Read(DataStream*);
        virtual void Write(DataStream*) const;
        virtual int Size() const;
        int weaponId;
        int context;
        int clipSize;
        int clip;
        signed char locked;
    };
};
void SaveGame::BlockWeapon::Write(DataStream* stream) const
{
    Block::Write(stream);
    stream->WriteInt(weaponId);
    stream->WriteInt(clipSize);
    stream->WriteInt(clip);
    stream->WriteInt(context);
    stream->WriteByte(locked);
}
void SaveGame::BlockWeapon::Read(DataStream* stream)
{
    Block::Read(stream);
    weaponId = stream->ReadInt();
    clipSize = stream->ReadInt();
    clip = stream->ReadInt();
    context = stream->ReadInt();
    locked = stream->ReadByte();
}
