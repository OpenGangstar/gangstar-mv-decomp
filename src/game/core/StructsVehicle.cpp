// This isolated candidate requires its registered object, literal and full linked-context proofs.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/GameObjectManager.cpp and ObjectData.h.
// MIT notice for this adapted source is retained in ../rendering/WCH-LICENSE.txt.
class DataStream {
public:
    int ReadInt();
    float ReadFloat();
    char* ReadAndAllocateString();
    bool ReadBoolean();
};
void* CustomAlloc(unsigned int, const char*, int, int);
namespace Structs {
struct GameObjectBasic { unsigned int unobserved0[16]; void Read(DataStream&); };
struct Vehicle : GameObjectBasic {
    int unknown64, unknown68, unknown72;
    float unknown76;
    int unknown80, unknown84, unknown88, unknown92, unknown96;
    int count100;
    int* values104;
    int unknown108, unknown112;
    float unknown116, unknown120;
    int unknown124;
    float unknown128;
    int unknown132, unknown136;
    char* unknown140;
    int unknown144, unknown148;
    bool unknown152;
    unsigned char unobserved153[3];
    int unknown156, unknown160, unknown164, unknown168, unknown172, unknown176, unknown180;
    char* unknown184;
    int unknown188;
    float unknown192, unknown196, unknown200, unknown204, unknown208, unknown212, unknown216, unknown220;
    int unknown224, unknown228, unknown232;
    void Read(DataStream&) __attribute__((weak));
};
void Vehicle::Read(DataStream& stream)
{
    GameObjectBasic::Read(stream);
    unknown64 = stream.ReadInt();
    unknown68 = stream.ReadInt();
    unknown72 = stream.ReadInt();
    unknown76 = stream.ReadFloat();
    unknown80 = stream.ReadInt();
    unknown84 = stream.ReadInt();
    unknown88 = stream.ReadInt();
    unknown92 = stream.ReadInt();
    unknown96 = stream.ReadInt();
    count100 = stream.ReadInt();
    values104 = static_cast<int*>(CustomAlloc(static_cast<unsigned int>(count100) * sizeof(int),
        "..\\..\\..\\project_vs2008/..\\sources/Generated/readstrct_Vehicles.h", 194, 2));
    for (int i = 0; i < count100; ++i)
        values104[i] = stream.ReadInt();
    unknown108 = stream.ReadInt();
    unknown112 = stream.ReadInt();
    unknown116 = stream.ReadFloat();
    unknown120 = stream.ReadFloat();
    unknown124 = stream.ReadInt();
    unknown128 = stream.ReadFloat();
    unknown132 = stream.ReadInt();
    unknown136 = stream.ReadInt();
    unknown140 = stream.ReadAndAllocateString();
    unknown144 = stream.ReadInt();
    unknown148 = stream.ReadInt();
    unknown152 = stream.ReadBoolean();
    unknown156 = stream.ReadInt();
    unknown160 = stream.ReadInt();
    unknown164 = stream.ReadInt();
    unknown168 = stream.ReadInt();
    unknown172 = stream.ReadInt();
    unknown176 = stream.ReadInt();
    unknown180 = stream.ReadInt();
    unknown184 = stream.ReadAndAllocateString();
    unknown188 = stream.ReadInt();
    unknown192 = stream.ReadFloat();
    unknown196 = stream.ReadFloat();
    unknown200 = stream.ReadFloat();
    unknown204 = stream.ReadFloat();
    unknown208 = stream.ReadFloat();
    unknown212 = stream.ReadFloat();
    unknown216 = stream.ReadFloat();
    unknown220 = stream.ReadFloat();
    unknown224 = stream.ReadInt();
    unknown228 = stream.ReadInt();
    unknown232 = stream.ReadInt();
}
}
