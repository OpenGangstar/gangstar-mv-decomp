// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/Mission.cpp and MissionData.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
class DataStream {
public:
    int ReadInt();
    char* ReadAndAllocateString();
};
namespace Structs {
struct Mission {
    int unknown0, unknown4, unknown8;
    char* unknown12;
    int unknown16, unknown20, unknown24, unknown28, unknown32, unknown36, unknown40;
    void Read(DataStream&) __attribute__((weak));
};
void Mission::Read(DataStream& stream)
{
    unknown0 = stream.ReadInt();
    unknown4 = stream.ReadInt();
    unknown8 = stream.ReadInt();
    unknown12 = stream.ReadAndAllocateString();
    unknown16 = stream.ReadInt();
    unknown20 = stream.ReadInt();
    unknown24 = stream.ReadInt();
    unknown28 = stream.ReadInt();
    unknown32 = stream.ReadInt();
    unknown36 = stream.ReadInt();
    unknown40 = stream.ReadInt();
}
}
