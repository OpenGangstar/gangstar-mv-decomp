// Research candidate for createCollisions (0x2d55f4) of CCustomBatchGridSceneNode.cpp. See
// BatchGridCollisions.md. It was compiled inside that translation unit, directly after
// buildCollisions. This file reuses that unit's declarations. removeCollisions (matched) and
// buildCollisions (unmatched, uncredited) now stand in the unit itself.
#include "../../src/game/rendering/CCustomBatchGridSceneNode.cpp"

extern glf::Mutex gMutexCreateCollision;
extern std::queue<void*> g_criticalCollisions;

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
