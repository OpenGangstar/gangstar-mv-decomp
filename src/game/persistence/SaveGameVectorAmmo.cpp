// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/SaveGame.cpp, SaveGame.h and Persistence.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
class DataStream {
public:
    void WriteInt(int);
    void WriteFloat(float);
    int ReadInt();
    float ReadFloat();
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
    struct BlockV3D : Persistence::Block {
        virtual ~BlockV3D();
        virtual void Read(DataStream*);
        virtual void Write(DataStream*) const;
        virtual int Size() const;
        float x, y, z;
    };
    struct BlockAmmo : Persistence::Block {
        virtual ~BlockAmmo();
        virtual void Read(DataStream*);
        virtual void Write(DataStream*) const;
        virtual int Size() const;
        int type, context, count;
    };
};
void SaveGame::BlockV3D::Write(DataStream* stream) const
{
    Block::Write(stream);
    stream->WriteFloat(x);
    stream->WriteFloat(y);
    stream->WriteFloat(z);
}
void SaveGame::BlockV3D::Read(DataStream* stream)
{
    Block::Read(stream);
    x = stream->ReadFloat();
    y = stream->ReadFloat();
    z = stream->ReadFloat();
}
void SaveGame::BlockAmmo::Write(DataStream* stream) const
{
    Block::Write(stream);
    stream->WriteInt(type);
    stream->WriteInt(context);
    stream->WriteInt(count);
}
void SaveGame::BlockAmmo::Read(DataStream* stream)
{
    Block::Read(stream);
    type = stream->ReadInt();
    context = stream->ReadInt();
    count = stream->ReadInt();
}
