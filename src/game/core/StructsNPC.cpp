// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/GameObjectManager.cpp and ObjectData.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
class DataStream {
public:
    int ReadInt();
    float ReadFloat();
    char* ReadAndAllocateString();
};
namespace Structs {
struct GameObjectBasic { unsigned int unobserved0[16]; void Read(DataStream&); };
struct NPC : GameObjectBasic {
    int unknown64, unknown68, unknown72, unknown76, unknown80, unknown84;
    char* unknown88;
    int unknown92;
    float unknown96;
    int unknown100;
    float unknown104;
    int unknown108;
    float unknown112, unknown116, unknown120, unknown124;
    int unknown128, unknown132;
    float unknown136;
    int unknown140;
    float unknown144;
    int unknown148, unknown152, unknown156, unknown160, unknown164;
    void Read(DataStream&) __attribute__((weak));
};
void NPC::Read(DataStream& stream)
{
    GameObjectBasic::Read(stream);
    unknown64 = stream.ReadInt();
    unknown68 = stream.ReadInt();
    unknown72 = stream.ReadInt();
    unknown76 = stream.ReadInt();
    unknown80 = stream.ReadInt();
    unknown84 = stream.ReadInt();
    unknown88 = stream.ReadAndAllocateString();
    unknown92 = stream.ReadInt();
    unknown96 = stream.ReadFloat();
    unknown100 = stream.ReadInt();
    unknown104 = stream.ReadFloat();
    unknown108 = stream.ReadInt();
    unknown112 = stream.ReadFloat();
    unknown116 = stream.ReadFloat();
    unknown120 = stream.ReadFloat();
    unknown124 = stream.ReadFloat();
    unknown128 = stream.ReadInt();
    unknown132 = stream.ReadInt();
    unknown136 = stream.ReadFloat();
    unknown140 = stream.ReadInt();
    unknown144 = stream.ReadFloat();
    unknown148 = stream.ReadInt();
    unknown152 = stream.ReadInt();
    unknown156 = stream.ReadInt();
    unknown160 = stream.ReadInt();
    unknown164 = stream.ReadInt();
}
}
