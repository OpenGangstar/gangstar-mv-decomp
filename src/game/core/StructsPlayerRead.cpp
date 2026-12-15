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

void Structs::Player::Read(DataStream& stream)
{
    Character::Read(stream);
    value96 = stream.ReadFloat();
    value100 = stream.ReadInt();
    value104 = stream.ReadFloat();
    value108 = stream.ReadInt();
}
