// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/WorldDescriptor.cpp and WorldDescriptor.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
class DataStream {
public:
    int ReadInt();
    char* ReadAndAllocateString();
};
namespace Structs {
struct WorldDescriptor {
    int flags;
    char* objectsPath;
    char* scenePath;
    char* unknown12;
    int unknown16;
    char* unknown20;
    void Read(DataStream&) __attribute__((weak));
};
void WorldDescriptor::Read(DataStream& stream)
{
    flags = stream.ReadInt();
    objectsPath = stream.ReadAndAllocateString();
    scenePath = stream.ReadAndAllocateString();
    unknown12 = stream.ReadAndAllocateString();
    unknown16 = stream.ReadInt();
    unknown20 = stream.ReadAndAllocateString();
}
}
