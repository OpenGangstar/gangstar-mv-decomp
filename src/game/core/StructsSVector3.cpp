// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/GameObjectManager.cpp and ObjectData.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
class DataStream { public: int ReadInt(); };
namespace Structs {
struct SVector3 {
    int X, Y, Z;
    void Read(DataStream&) __attribute__((weak));
};
void SVector3::Read(DataStream& stream)
{
    X = stream.ReadInt();
    Y = stream.ReadInt();
    Z = stream.ReadInt();
}
}
