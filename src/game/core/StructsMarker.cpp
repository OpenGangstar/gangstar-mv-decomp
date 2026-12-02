// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/GameObjectManager.cpp and ObjectData.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
class DataStream { public: int ReadInt(); };
namespace Structs {
// Observed Miami base extent; does not reconstruct the complete declaration.
struct GameObjectBasic {
    unsigned int unobserved0[16];
    void Read(DataStream&);
};
struct Marker : GameObjectBasic {
    int unknown64, unknown68;
    void Read(DataStream&) __attribute__((weak));
};
void Marker::Read(DataStream& stream)
{
    GameObjectBasic::Read(stream);
    unknown64 = stream.ReadInt();
    unknown68 = stream.ReadInt();
}
}
