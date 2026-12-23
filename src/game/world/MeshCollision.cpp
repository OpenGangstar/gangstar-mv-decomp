// Reconstructed from Miami retail assembly.
// MeshCollision.cpp translation unit (retail file symbol index 2349).
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/MeshCollision.cpp. See src/game/world/WCH-LICENSE.txt.
// The unit also carries glitch::ps::vHalf from the particle headers.
// Partial Miami ABI view: scene node +0, mesh +4, three cleared words at +36.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
} // namespace core
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
} // namespace ps
namespace scene {
class IMesh;
class ISceneNode;
} // namespace scene
} // namespace glitch

class MeshCollision {
public:
    MeshCollision(const glitch::scene::IMesh* mesh, const glitch::scene::ISceneNode* node);

private:
    const glitch::scene::ISceneNode* node; // +0
    const glitch::scene::IMesh* mesh;      // +4
    unsigned char unknown8[28];
    int unknown36;                         // +36
    int unknown40;                         // +40
    int unknown44;                         // +44
};

MeshCollision::MeshCollision(const glitch::scene::IMesh* mesh, const glitch::scene::ISceneNode* node)
    : node(node), mesh(mesh), unknown36(0), unknown40(0), unknown44(0)
{
}
