// Reconstructed from Miami retail assembly; names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984. See src/game/world/WCH-LICENSE.txt.

class DataStream {
public:
    int ReadInt();
    float ReadFloat();
    bool ReadBoolean();
    char* ReadAndAllocateString();
};

namespace Structs {
struct SVector3 {
    int X, Y, Z;
    void Read(DataStream&);
};
struct SColor {
    int r, g, b, a;
    void Read(DataStream&);
};
// 64-byte generated base record; its reader is external.
struct GameObjectBasic {
    unsigned char unknown0[0x40];
    void Read(DataStream&);
};
struct SpawnPoint : GameObjectBasic {
    unsigned char unknown64[0x14];
    void Read(DataStream&);
};
struct Vehicle {
    unsigned char unknown0[0xec];
    void Read(DataStream&);
};
struct Character : GameObjectBasic {
    int values[8];          // +0x40
    void Read(DataStream&);
};
struct Grenade : GameObjectBasic {
    int values[7];          // +0x40
    void Read(DataStream&);
};
struct Molotov : GameObjectBasic {
    int values[7];          // +0x40
    void Read(DataStream&);
};
struct Boat : Vehicle {
    bool flag;              // +0xec
    int values[3];          // +0xf0
    void Read(DataStream&);
};
struct SpawnZone : SpawnPoint {
    int unknown84;          // +0x54
    int unknown88;          // +0x58
    SVector3 minimum;       // +0x5c
    SVector3 maximum;       // +0x68
    void Read(DataStream&);
};
struct EnvZone : GameObjectBasic {
    SColor color64;         // +0x40
    char* name80;           // +0x50
    SColor color84;         // +0x54
    SVector3 vector100;     // +0x64
    SVector3 vector112;     // +0x70
    char* name124;          // +0x7c
    char* name128;          // +0x80
    SColor color132;        // +0x84
    void Read(DataStream&);
};
struct Player : Character {
    float value96;          // +0x60
    int value100;           // +0x64
    float value104;         // +0x68
    int value108;           // +0x6c
    void Read(DataStream&);
};
}

void Structs::Grenade::Read(DataStream& stream)
{
    GameObjectBasic::Read(stream);
    values[0] = stream.ReadInt();
    values[1] = stream.ReadInt();
    values[2] = stream.ReadInt();
    values[3] = stream.ReadInt();
    values[4] = stream.ReadInt();
    values[5] = stream.ReadInt();
    values[6] = stream.ReadInt();
}

void Structs::Molotov::Read(DataStream& stream)
{
    GameObjectBasic::Read(stream);
    values[0] = stream.ReadInt();
    values[1] = stream.ReadInt();
    values[2] = stream.ReadInt();
    values[3] = stream.ReadInt();
    values[4] = stream.ReadInt();
    values[5] = stream.ReadInt();
    values[6] = stream.ReadInt();
}

void Structs::Character::Read(DataStream& stream)
{
    GameObjectBasic::Read(stream);
    values[0] = stream.ReadInt();
    values[1] = stream.ReadInt();
    values[2] = stream.ReadInt();
    values[3] = stream.ReadInt();
    values[4] = stream.ReadInt();
    values[5] = stream.ReadInt();
    values[6] = stream.ReadInt();
    values[7] = stream.ReadInt();
}

void Structs::SpawnZone::Read(DataStream& stream)
{
    SpawnPoint::Read(stream);
    unknown84 = stream.ReadInt();
    unknown88 = stream.ReadInt();
    minimum.Read(stream);
    maximum.Read(stream);
}

void Structs::EnvZone::Read(DataStream& stream)
{
    GameObjectBasic::Read(stream);
    color64.Read(stream);
    name80 = stream.ReadAndAllocateString();
    color84.Read(stream);
    vector100.Read(stream);
    vector112.Read(stream);
    name124 = stream.ReadAndAllocateString();
    name128 = stream.ReadAndAllocateString();
    color132.Read(stream);
}

void Structs::Boat::Read(DataStream& stream)
{
    Vehicle::Read(stream);
    flag = stream.ReadBoolean();
    values[0] = stream.ReadInt();
    values[1] = stream.ReadInt();
    values[2] = stream.ReadInt();
}
