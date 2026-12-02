// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/GameObjectManager.cpp and ObjectData.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
class DataStream {
public:
    int ReadInt();
    char* ReadAndAllocateString();
    bool ReadBoolean();
};
namespace Structs {
struct GameObjectBasic { unsigned int unobserved0[16]; void Read(DataStream&); };
struct Weapon : GameObjectBasic {
    int unknown64, unknown68, unknown72, unknown76, unknown80;
    int unknown84, unknown88, unknown92, unknown96;
    char* unknown100;
    bool unknown104, unknown105, unknown106, unknown107;
    int unknown108, unknown112, unknown116, unknown120, unknown124, unknown128;
    void Read(DataStream&) __attribute__((weak));
};
void Weapon::Read(DataStream& stream)
{
    GameObjectBasic::Read(stream);
    unknown64 = stream.ReadInt();
    unknown68 = stream.ReadInt();
    unknown72 = stream.ReadInt();
    unknown76 = stream.ReadInt();
    unknown80 = stream.ReadInt();
    unknown84 = stream.ReadInt();
    unknown88 = stream.ReadInt();
    unknown92 = stream.ReadInt();
    unknown96 = stream.ReadInt();
    unknown100 = stream.ReadAndAllocateString();
    unknown104 = stream.ReadBoolean();
    unknown105 = stream.ReadBoolean();
    unknown106 = stream.ReadBoolean();
    unknown107 = stream.ReadBoolean();
    unknown108 = stream.ReadInt();
    unknown112 = stream.ReadInt();
    unknown116 = stream.ReadInt();
    unknown120 = stream.ReadInt();
    unknown124 = stream.ReadInt();
    unknown128 = stream.ReadInt();
}
}
