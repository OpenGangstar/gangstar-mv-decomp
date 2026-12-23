// Inactive research source; no credit. See DestructibleInfoUpdate.md.
// Uses the class views of src/game/world/PhysicAttributes.cpp with these replacements and
// additions. Also needed: intrusive_ptr(T*), vector3d operator+= and operator-=,
// aabbox3d::getCenter, quaternion::fromAngleAxis and operator*(vector3d), b2World::Refilter,
// b2Body linear velocity at +0x40, and b2Shape::SetFilter(category, mask, group) storing
// groupIndex (+0x26), categoryBits (+0x22) and maskBits (+0x24) in that order.

namespace glitch {
namespace video {
enum E_BUFFER_MAP_ACCESS { EBMA_WRITE = 5 };
enum E_BUFFER_READ_MAP_ACCESS { EBRMA_READ = 1 };

// Only the map state and the slot that commits a written mapping are used.
class IBuffer {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void commitMapped(); // slot 9
    const void* map(E_BUFFER_READ_MAP_ACCESS access) const;
    void* map(E_BUFFER_MAP_ACCESS access);
    void unmap()
    {
        unsigned int count = mapState & 0x1f;
        if (count > 1) {
            mapState = (mapState & ~0x1f) | (count - 1);
            return;
        }
        if (flags22 & 0x20)
            commitMapped();
        mapState = 0;
    }
    unsigned char unknown4[18];
    unsigned char flags22;  // +22
    unsigned char mapState; // +23: the low five bits count the mappings
};

struct SVertexStream {
    IBuffer* buffer;       // +0
    unsigned int offset;   // +4
    unsigned char unknown8[6];
    unsigned short stride; // +14
};

// The streams follow the header; the first one holds the positions.
struct CVertexStreams {
    SVertexStream* begin() { return reinterpret_cast<SVertexStream*>(this + 1); }
    unsigned char unknown0[20];
};
} // namespace video
} // namespace glitch

class MeshBuffer : public glitch::IReferenceCounted {
public:
    glitch::video::CVertexStreams* streams; // +8
    glitch::video::IBuffer* indexBuffer;    // +12
    unsigned int indexOffset;               // +16
};

// One merged piece of a batch buffer.
struct BatchSegmentRef {
    int buffer;
    int index;
};

struct BatchSegment {
    BatchSegmentRef** refs;     // +0
    int refIndex;               // +4
    int unknown8;
    aabbox3df* box;             // +12
    unsigned char unknown16[16];
    bool visible;               // +32
    unsigned char unknown33[3];
    unsigned short firstVertex; // +36
    unsigned short endVertex;   // +38
};

struct BatchBuffer {
    MeshBuffer* buffer;          // +0
    unsigned char unknown4[8];
    unsigned short firstSegment; // +12
    unsigned char unknown14[6];
};

class BatchMesh : public glitch::IReferenceCounted {
public:
    char* segments; // +8
    char unknown12[8];
    BatchSegmentRef* refs; // +20
    char unknown24[8];
    BatchBuffer* buffers; // +32
    char unknown36[76];
    int segmentStride; // +112
    BatchSegment* getSegment(int index) const
    {
        const BatchSegmentRef& ref = refs[index];
        return reinterpret_cast<BatchSegment*>(
            segments + (buffers[ref.buffer].firstSegment + ref.index) * segmentStride);
    }
    MeshBuffer* getMeshBuffer(const BatchSegment* segment) const
    {
        return buffers[(*segment->refs)[segment->refIndex].buffer].buffer;
    }
    SSegmentExt* getExt(int index) const
    {
        return *reinterpret_cast<SSegmentExt**>(segments + segmentStride * index + 44);
    }
};

namespace glitch {
namespace scene {
class CSceneManager {
public:
    void notifyVisibilityChanged();
};
} // namespace scene
} // namespace glitch

struct Device {
    unsigned char unknown0[28];
    glitch::scene::CSceneManager* sceneManager; // +28
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    Device* device; // +0x179bc
};

// A batch mesh segment that is knocked over: the shapes to switch off and to push, the push
// velocity, the accumulated movement, the segment index, the saved vertices and the time left.
class DestructibleInfo {
public:
    DestructibleInfo();
    ~DestructibleInfo();
    void Init();
    void Deinit();
    void Hit();
    void update(unsigned int elapsed);
private:
    b2Shape* staticShape;         // +0
    b2Shape* hitShape;            // +4
    float velocityX;              // +8
    float velocityY;              // +12
    vector3df push;               // +16
    vector3df movement;           // +28
    int segmentIndex;             // +40
    vector3df points[200];        // +44
    int count;                    // +0x98c: time left
};

static inline vector3df& streamVertex(char* vertices, const glitch::video::SVertexStream& stream,
                                      unsigned int index)
{
    return *reinterpret_cast<vector3df*>(vertices + stream.stride * index);
}

// Starts the fall of a hit segment (its shapes stop colliding and its vertices are saved),
// then moves and turns the vertices until the time is over and restores them hidden.
void DestructibleInfo::update(unsigned int elapsed)
{
    if (hitShape) {
        staticShape->SetFilter(0, 0, 0);
        PhysicAttributes::s_world->Refilter(staticShape);
        b2Body* body = hitShape->GetBody();
        body->linearVelocityX = velocityX;
        body->linearVelocityY = velocityY;
        hitShape = 0;
        Application::GetInstance();
        intrusive_ptr<BatchMesh> mesh = GS3DStuff::s_batchMesh;
        const BatchSegment* segment = mesh->getSegment(segmentIndex);
        intrusive_ptr<MeshBuffer> buffer = mesh->getMeshBuffer(segment);
        const int first = segment->firstVertex;
        const int end = segment->endVertex;
        const char* indices = static_cast<const char*>(buffer->indexBuffer->map(glitch::video::EBRMA_READ))
            + buffer->indexOffset;
        glitch::video::CVertexStreams* streams = buffer->streams;
        glitch::video::SVertexStream& stream = *streams->begin();
        char* vertices = static_cast<char*>(stream.buffer->map(glitch::video::EBMA_WRITE)) + stream.offset;
        int saved = 0;
        for (int i = first; i < end; ++i)
            points[saved++] = streamVertex(vertices, stream, i);
        if (vertices)
            streams->begin()->buffer->unmap();
        if (indices)
            buffer->indexBuffer->unmap();
    }
    if (segmentIndex == -1)
        return;
    Application::GetInstance();
    intrusive_ptr<BatchMesh> mesh = GS3DStuff::s_batchMesh;
    const SSegmentExt* ext = mesh->getExt(segmentIndex);
    BatchSegment* segment = mesh->getSegment(segmentIndex);
    intrusive_ptr<MeshBuffer> buffer = mesh->getMeshBuffer(segment);
    const int first = segment->firstVertex;
    const int end = segment->endVertex;
    const char* indices = static_cast<const char*>(buffer->indexBuffer->map(glitch::video::EBRMA_READ))
        + buffer->indexOffset;
    glitch::video::CVertexStreams* streams = buffer->streams;
    glitch::video::SVertexStream& stream = *streams->begin();
    char* vertices = static_cast<char*>(stream.buffer->map(glitch::video::EBMA_WRITE)) + stream.offset;
    if (count > 0) {
        aabbox3df* box = segment->box;
        vector3df offset;
        float rise = 0.04f;
        if (ext->type == 2) {
            offset.X = push.X * 3.0f;
            offset.Y = push.Y * 3.0f;
            rise = 0.08f;
        } else {
            offset.X = push.X;
            offset.Y = push.Y;
        }
        offset.Z = (float)elapsed * rise * (absoluteValue(velocityY) + absoluteValue(velocityX));
        box->MinEdge += offset;
        box->MaxEdge += offset;
        movement += offset;
        vector3df axis(-velocityY, velocityX, 0.0f);
        axis.normalize();
        glitch::core::quaternion rotation;
        rotation.fromAngleAxis((ext->type == 2 ? 0.0043633231f : 0.0087266462f) * (float)elapsed, axis);
        int i = first;
        for (int turned = 0; first + turned < end; ++turned, ++i) {
            streamVertex(vertices, stream, i) += offset - box->getCenter();
            streamVertex(vertices, stream, i) = rotation * streamVertex(vertices, stream, i);
            streamVertex(vertices, stream, i) += box->getCenter();
        }
        count -= elapsed;
    } else {
        int saved = 0;
        for (int i = first; i < end; ++i)
            streamVertex(vertices, stream, i) = points[saved++];
        aabbox3df* box = segment->box;
        box->MinEdge -= movement;
        box->MaxEdge -= movement;
        segment->visible = false;
        Application::GetInstance()->device->sceneManager->notifyVisibilityChanged();
        count = 0;
        segmentIndex = -1;
        movement = vector3df(0.0f, 0.0f, 0.0f);
    }
    if (vertices)
        streams->begin()->buffer->unmap();
    if (indices)
        buffer->indexBuffer->unmap();
}
