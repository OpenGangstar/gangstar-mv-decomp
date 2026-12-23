// Inactive research source; no credit. See PhysicAttributesDestructor.md.
// Changes to the class views of src/game/world/PhysicAttributes.cpp, in file order.

// b2World:
    void DestroyBody(b2Body* body);

// Box2DUserInfo:
    ~Box2DUserInfo();
    static void Free(void* pointer);
    static void operator delete(void* pointer) { Free(pointer); }

// Before PhysicAttributes. PodVector is no longer needed.
// A path entry. Its empty destructor keeps the element loop of the path vector's destructor.
struct PathNode : AStarNode {
    ~PathNode() {}
};

// PhysicAttributes:
    ~PhysicAttributes();
    GameVectorBase<b2Body*> m_dynamicBodies; // +0x20
    GameVector<PathNode> m_path;             // +0x3c

// Before SetPhysicInfo.
// A pooled instance returns its pool id, destroys the twelve bodies of every info with their
// user data and frees the info array.
PhysicAttributes::~PhysicAttributes()
{
    if (m_poolId >= 0 && m_poolId < 50) {
        s_PoolID[m_poolId] = 0;
        for (int i = 0; i < m_infoCount; ++i) {
            for (int j = 0; j < 12; ++j) {
                if (m_infos[i].bodies[j]) {
                    Box2DUserInfo* info = static_cast<Box2DUserInfo*>(m_infos[i].bodies[j]->userData);
                    if (info) {
                        delete info;
                        m_infos[i].bodies[j]->userData = 0;
                    }
                    s_world->DestroyBody(m_infos[i].bodies[j]);
                    m_infos[i].bodies[j] = 0;
                }
            }
        }
        cleanPhysicArray(m_infos);
    }
}
