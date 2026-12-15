// Reconstructed from Miami retail assembly.
// Small world accessors and empty debug hooks. Partial Miami ABI views only.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X, Y, Z;
};
template <class T> struct aabbox3d {
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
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
class IDataReloader;

class SceneNodeManager {
public:
    void setup();
};

class DataReloaderManager {
public:
    void _trace(const char* text) const;
    void monitorFiles(const char* path, const char* pattern, IDataReloader* reloader);
};

class CollisionMesh {
public:
    const glitch::core::aabbox3d<float>& getAABB() const;

private:
    unsigned char unknown0[36];
    glitch::core::aabbox3d<float> aabb; // +36
};

class Metro {
public:
    b2Body* getBody() const;

private:
    unsigned char unknown0[44];
    b2Body* body; // +44
};

struct SpawnPointInfo {
    unsigned char unknown0[8];
    glitch::core::vector3d<float> position; // +8
};

class SpawnZone {
public:
    glitch::core::vector3d<float> GetMovingCarPos(const SpawnPointInfo& info, float time, int lane);
};

class SSegmentExt {
public:
    void AddTarget(glitch::scene::CBatchMesh::SSegment* segment);

private:
    unsigned char unknown0[20];
    glitch::scene::CBatchMesh::SSegment* target; // +20
};

void PrintSpawnInfo();

void SceneNodeManager::setup() {}

void DataReloaderManager::_trace(const char*) const {}

void DataReloaderManager::monitorFiles(const char*, const char*, IDataReloader*) {}

const glitch::core::aabbox3d<float>& CollisionMesh::getAABB() const
{
    return aabb;
}

b2Body* Metro::getBody() const
{
    return body;
}

glitch::core::vector3d<float> SpawnZone::GetMovingCarPos(const SpawnPointInfo& info, float, int)
{
    return info.position;
}

void SSegmentExt::AddTarget(glitch::scene::CBatchMesh::SSegment* segment)
{
    target = segment;
}

void PrintSpawnInfo() {}
