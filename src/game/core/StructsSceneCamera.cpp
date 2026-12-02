// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/GameObjectManager.cpp and ObjectData.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
class DataStream { public: float ReadFloat(); bool ReadBoolean(); };
namespace Structs {
struct GameObjectBasic { unsigned int unobserved0[16]; void Read(DataStream&); };
struct SVector3 { int X, Y, Z; void Read(DataStream&); };
struct SceneCamera : GameObjectBasic {
    bool unknown64;
    unsigned char unobserved65[3];
    float unknown68, unknown72, unknown76;
    SVector3 unknown80;
    void Read(DataStream&) __attribute__((weak));
};
void SceneCamera::Read(DataStream& stream)
{
    GameObjectBasic::Read(stream);
    unknown64 = stream.ReadBoolean();
    unknown68 = stream.ReadFloat();
    unknown72 = stream.ReadFloat();
    unknown76 = stream.ReadFloat();
    unknown80.Read(stream);
}
}
