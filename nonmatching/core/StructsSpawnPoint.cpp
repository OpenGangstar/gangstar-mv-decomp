// Related source from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/GameObjectManager.cpp and ObjectData.h.
// License retained in ../rendering/WCH-LICENSE.txt.
// Research candidate: its PIC filename context needs separate verification.
class DataStream {
public:
    int ReadInt();
};

void* CustomAlloc(unsigned int, const char*, int, int);

namespace Structs {
struct SVector3 {
    int X, Y, Z;
};
struct GameObjectHeader {
    int type;
    char* name;
};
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
    void Read(DataStream&);
};
struct SpawnPoint : GameObjectBasic {
    int unknown64;
    int count;
    int* values;
    int unknown76;
    int unknown80;
    void Read(DataStream&) __attribute__((weak));
};
}

void Structs::SpawnPoint::Read(DataStream& stream)
{
    GameObjectBasic::Read(stream);
    unknown64 = stream.ReadInt();
    count = stream.ReadInt();
    // The retail allocation records this original generated-header site.
    values = static_cast<int*>(CustomAlloc(static_cast<unsigned int>(count) * sizeof(int),
        "..\\..\\..\\project_vs2008/..\\sources/Generated/readstrct_GameplayPrimitives.h",
        310, 2));
    for (int i = 0; i < count; ++i)
        values[i] = stream.ReadInt();
    unknown76 = stream.ReadInt();
    unknown80 = stream.ReadInt();
}
