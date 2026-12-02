// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/GameObjectManager.cpp and ObjectData.h.
// License retained in ../rendering/WCH-LICENSE.txt.
class DataStream {
public:
    int ReadInt();
    char* ReadAndAllocateString();
};

namespace Structs {
struct SVector3 {
    int X, Y, Z;
    void Read(DataStream&);
};
struct GameObjectHeader {
    int type;
    char* name;
};
// Miami's observed serialized prefix is 64 bytes, with two vectors and
// a final integer. Field meanings inherited from WCH remain provisional.
struct GameObjectBasic : GameObjectHeader {
    int flags;
    int list;
    int unknown16;
    int highlight;
    char* sceneName;
    char* nodeName;
    int poolSize;
    SVector3 position;
    SVector3 rotation;
    int unknown60;
    void Read(DataStream&) __attribute__((weak));
};
}

void Structs::GameObjectBasic::Read(DataStream& stream)
{
    type = stream.ReadInt();
    name = stream.ReadAndAllocateString();
    flags = stream.ReadInt();
    list = stream.ReadInt();
    unknown16 = stream.ReadInt();
    highlight = stream.ReadInt();
    sceneName = stream.ReadAndAllocateString();
    nodeName = stream.ReadAndAllocateString();
    poolSize = stream.ReadInt();
    position.Read(stream);
    rotation.Read(stream);
    unknown60 = stream.ReadInt();
}
