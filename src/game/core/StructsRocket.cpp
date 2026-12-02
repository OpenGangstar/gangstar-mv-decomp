// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/GameObjectManager.cpp and ObjectData.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
class DataStream { public: int ReadInt(); };
namespace Structs {
struct GameObjectBasic {
    unsigned int unobserved0[16];
    void Read(DataStream&);
};
struct Rocket : GameObjectBasic {
    int unknown64, unknown68, unknown72, unknown76, unknown80, unknown84, unknown88;
    void Read(DataStream&) __attribute__((weak));
};
void Rocket::Read(DataStream& stream)
{
    GameObjectBasic::Read(stream);
    unknown64 = stream.ReadInt();
    unknown68 = stream.ReadInt();
    unknown72 = stream.ReadInt();
    unknown76 = stream.ReadInt();
    unknown80 = stream.ReadInt();
    unknown84 = stream.ReadInt();
    unknown88 = stream.ReadInt();
}
}
