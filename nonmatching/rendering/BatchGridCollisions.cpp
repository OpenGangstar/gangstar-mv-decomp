// Research candidates for removeCollisions (0x2d3a14), buildCollisions (0x2d5340) and
// createCollisions (0x2d55f4) of CCustomBatchGridSceneNode.cpp. See
// BatchGridCollisions.md. They were compiled inside that translation unit:
// removeCollisions directly before setLoaded, the other two directly before
// DestroyCollisionCallback. This file reuses that unit's declarations.
#include "../../src/game/rendering/CCustomBatchGridSceneNode.cpp"

class b2Body {
public:
    void CreateShape(struct b2ShapeDef* def);

    unsigned char unknown0[144];
    void* m_userData;                          // +144
};

class b2World {
public:
    b2Body* CreateBody(const struct b2BodyDef* def);
    void DestroyBody(b2Body* body);
};

class PhysicAttributes {
public:
    static b2World* s_world;
};

class Box2DUserInfo {
public:
    ~Box2DUserInfo();
    static void Free(void* pointer);
};

namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();
};
}

namespace std {
template <class T>
inline const T& min(const T& a, const T& b)
{
    return b < a ? b : a;
}
}

extern unsigned int g_collisionIterations;
extern glf::Mutex g_MutexRemovedCollision;
extern glf::Mutex gMutexCreateCollision;
extern std::queue<void*> g_criticalCollisions;

bool isCollisionSegment(CCustomBatchGridSceneNode* node, void* segment);

// The game's view of the segment pool: a strided array whose entries end in the
// extension pointer.
struct SSegmentPool {
    unsigned char unknown0[8];
    char* entries;                             // +8
    unsigned char unknown12[100];
    int stride;                                // +112
};

inline SSegmentExt* getSegmentExt(glitch::scene::CBatchMesh* mesh, void* handle)
{
    SSegmentPool* pool = reinterpret_cast<SSegmentPool*>(mesh);
    return reinterpret_cast<glitch::scene::CBatchMesh::SSegment*>(
               pool->entries + reinterpret_cast<int>(handle) * pool->stride)->ext;
}

// Destroys the bodies of queued released segments that no longer touch bounds.
void removeCollisions(CCustomBatchGridSceneNode* node, glitch::core::vector3d<float>& position,
                      const glitch::core::aabbox3d<float>& bounds)
{
    g_MutexRemovedCollision.Lock();
    const glitch::core::aabbox3d<float> box = bounds;
    const unsigned int count = g_removedCollisionSegmentHandles.size();
    for (int i = 0; static_cast<unsigned int>(i) < std::min(g_collisionIterations, count); ++i) {
        void* handle = g_removedCollisionSegmentHandles.front();
        g_removedCollisionSegmentHandles.pop();
        glitch::scene::CBatchMesh* mesh = node->m_segments;
        if (mesh->getSourceSegment(handle)->bounds->intersectsWithBox(box))
            continue;
        SSegmentExt* ext = getSegmentExt(mesh, handle);
        if (ext && ext->body && ext->body->bodies.size()) {
            b2World* world = PhysicAttributes::s_world;
            for (int j = 0; static_cast<unsigned int>(j) < ext->body->bodies.size(); ++j) {
                b2Body* body = ext->body->bodies[j];
                Box2DUserInfo* info = static_cast<Box2DUserInfo*>(body->m_userData);
                if (info) {
                    info->~Box2DUserInfo();
                    Box2DUserInfo::Free(info);
                }
                body->m_userData = 0;
                world->DestroyBody(body);
            }
            ext->body->bodies.resize(0, 0);
        }
    }
    g_MutexRemovedCollision.Unlock();
}

// Builds the bodies of the queued segments that lie inside box. Segments that are not
// loaded yet go back to the end of the queue; limited caps the segments per call.
void buildCollisions(CCustomBatchGridSceneNode* node, std::queue<void*>& segments,
                     const glitch::core::aabbox3d<float>& box, bool limited)
{
    unsigned int count = segments.size();
    if (limited && count > g_collisionIterations)
        count = std::min(count, g_collisionIterations);

    for (int i = 0; static_cast<unsigned int>(i) < count; ++i) {
        void* handle = segments.front();
        segments.pop();
        glitch::scene::CBatchMesh::SSegment* segment = node->m_segments->getSourceSegment(handle);
        if (!segment->bounds->intersectsWithBox(box))
            continue;
        if (isCollisionSegment(node, handle)) {
            if (isSegmentLoaded(node, handle) && segment->bounds->intersectsWithBox(box)) {
                SSegmentExt* ext = node->m_segments->getSegment(reinterpret_cast<int>(handle))->ext;
                if (ext && ext->body && ext->body->bodies.size() == 0) {
                    if (ext->getType() == 1 || ext->getType() == 3 || ext->getType() == 2
                        || ext->getType() == 5 || ext->getType() == 4 || ext->getType() == 6
                        || ext->getType() == 9 || ext->getType() == 10) {
                        if (ext->getType() == 6 || ext->getType() == 9 || ext->getType() == 10) {
                            node->CreateCollisions(reinterpret_cast<void*>(segment->index));
                        } else if (ext->body) {
                            b2Body* body = PhysicAttributes::s_world->CreateBody(&ext->body->bodyDef);
                            body->CreateShape(ext->body->shape);
                            ext->body->bodies.push_back(body);
                            if (ext->getType() == 3 || ext->getType() == 2 || ext->getType() == 5) {
                                ext->Restore();
                                segment->active = true;
                            }
                        }
                    }
                }
            } else {
                segments.push(handle);
            }
        }
    }
}

// Builds collisions around position: queued segments within half of radius are moved to
// the critical queue, which is processed without a limit.
void createCollisions(CCustomBatchGridSceneNode* node, glitch::core::vector3d<float>& position, float radius,
                      const glitch::core::aabbox3d<float>& box)
{
    if (g_createCollisions) {
        gMutexCreateCollision.Lock();
        const float half = radius * 0.5f;
        const glitch::core::vector3d<float> minEdge(position.X - half, position.Y - half, position.Z - half);
        const glitch::core::vector3d<float> maxEdge(position.X + half, position.Y + half, position.Z + half);
        const glitch::core::aabbox3d<float> area(minEdge, maxEdge);
        const unsigned int count = gCollisionSegmentHandles.size();
        for (int i = 0; static_cast<unsigned int>(i) < count; ++i) {
            void* handle = gCollisionSegmentHandles.front();
            gCollisionSegmentHandles.pop();
            glitch::scene::CBatchMesh::SSegment* segment = node->m_segments->getSourceSegment(handle);
            if (isCollisionSegment(node, handle) && isSegmentLoaded(node, handle)
                && segment->bounds->intersectsWithBox(area))
                g_criticalCollisions.push(handle);
            else
                gCollisionSegmentHandles.push(handle);
        }
        buildCollisions(node, g_criticalCollisions, area, false);
        buildCollisions(node, gCollisionSegmentHandles, box, true);
        gMutexCreateCollision.Unlock();
    }
}
