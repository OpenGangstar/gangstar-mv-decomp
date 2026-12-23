// Inactive research source; see README.md. Written against the class views of
// src/game/world/PhysicAttributes.cpp plus the inline STLport members of PodVector:
//   T* begin() { return start; }   T* end() { return finish; }
//   T& operator[](unsigned int index) { return *(begin() + index); }
//   T* erase(T* first, T* last) { if (first != last) finish = first; return first; }
//   void clear() { erase(begin(), end()); }
// and Box2DUserInfo (~Box2DUserInfo(), static void Free(void*)), b2Body::SetUserData and
// b2World::DestroyBody.

void PhysicAttributes::UpdateDynamicCollisions()
{
    for (int i = 0; i < m_dynamicBodies.size(); ++i) {
        b2Body* body = m_dynamicBodies[i];
        Box2DUserInfo* info = static_cast<Box2DUserInfo*>(body->GetUserData());
        if (info) {
            info->~Box2DUserInfo();
            Box2DUserInfo::Free(info);
            body->SetUserData(0);
        }
        s_world->DestroyBody(body);
    }
    m_dynamicBodies.clear();

    PhysicInfo* info = m_infos;
    AddDynamicCollisionShapes(s_heightmapIndex[info->region][info->surface]);
    AddDynamicCollisionShapes(s_heightmapIndex[info->region][info->surface + 1]);
    AddDynamicCollisionShapes(s_heightmapIndex[info->region][info->surface + 2]);
    for (int side = 0; side < 3; ++side) {
        const unsigned short region = info->region;
        const unsigned short surface = info->surface;
        const unsigned int neighbor = s_neighbors[region][side][(unsigned short)(surface / 3)];
        const int neighborSurface = (neighbor & 0x1fff) * 3;
        const unsigned int neighborRegion = neighbor >> 13;
        if (neighborSurface == 0x1fff * 3)
            continue;
        const unsigned short* mine = s_heightmapIndex[region];
        const unsigned short* other = &s_heightmapIndex[neighborRegion][neighborSurface];
        int k;
        for (k = 0; k < 3; ++k) {
            const unsigned short vertex = other[k];
            if (vertex != mine[surface] && vertex != mine[surface + 1] && vertex != mine[surface + 2])
                break;
        }
        if (k != 3)
            AddDynamicCollisionShapes(other[k]);
    }
}
