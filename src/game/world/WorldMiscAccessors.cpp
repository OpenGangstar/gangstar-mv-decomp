// Reconstructed from Miami retail assembly.
// Small world accessors and empty debug hooks. Partial Miami ABI views only.
// SpawnZone::GetMovingCarPos and PrintSpawnInfo moved to the SpawnPoint.cpp
// translation unit.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X, Y, Z;
};
} // namespace core
namespace scene {
class CBatchMesh {
public:
    struct SSegment;
};
} // namespace scene
} // namespace glitch

struct b2Body;

class SceneNodeManager {
public:
    void setup();
};

};

class SSegmentExt {
public:
    void AddTarget(glitch::scene::CBatchMesh::SSegment* segment);

private:
    unsigned char unknown0[20];
    glitch::scene::CBatchMesh::SSegment* target; // +20
};

void SceneNodeManager::setup() {}

}

void SSegmentExt::AddTarget(glitch::scene::CBatchMesh::SSegment* segment)
{
    target = segment;
}
