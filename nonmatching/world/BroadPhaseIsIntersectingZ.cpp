// Inactive research source (attempt 17); see BroadPhaseIsIntersectingZ.md. Uses the class views of
// src/game/world/PhysicAttributes.cpp plus the members listed in the note.

// Inferred only from the branch estimates that retail's block order needs; retail holds no
// trace of these names. GCC inlines the empty function after it has estimated the branches,
// so a call leaves no code but makes its branch less likely.
template <typename T>
struct PhysicTrace {
    static void event() {}
};
extern template struct PhysicTrace<int>;

static inline void trace(void (*event)())
{
    event();
}

// Height test of a pair. A pair with flagB, or whose first shape belongs to a batch segment
// of type 10, compares the two boxes; the others also test the owner's position, moved by
// the margin, against the first shape's surface.
bool ManagedBroadPhasePair::isIntersectingZ()
{
    const PhysicsBodyData* data1 = static_cast<const PhysicsBodyData*>(shapeA->GetBody()->GetUserData());
    const PhysicsBodyData* data2 = static_cast<const PhysicsBodyData*>(shapeB->GetBody()->GetUserData());
    float margin = GameObjectManager::isVehicle(data2->owner) ? 30.0f : 40.0f;
    SSegmentExt* segment = 0;
    if (data1->segmentIndex != -1)
        segment = GS3DStuff::s_batchSceneNode->getBatchMesh()->getSegmentExt(data1->segmentIndex);
    if (!flagB && (!segment || segment->type != 10)) {
        const vector3df position = data2->owner->getPosition();
        const float minHeight = data2->owner->physics->m_minHeight;
        const float maxHeight = data2->owner->physics->m_maxHeight;
        if (!flagC) {
            if (boxA.MinEdge.Z < minHeight + 30.0f || boxA.MinEdge.Z + margin > boxB.MaxEdge.Z)
                return false;
            trace(PhysicTrace<int>::event);
            const float height = boxB.MaxEdge.Z - boxB.MinEdge.Z - margin;
            return !(PointCollisionDistance(position + vector3df(0.0f, 0.0f, height)) <= 0.0f);
        }
        if (boxA.MaxEdge.Z > maxHeight || boxA.MaxEdge.Z - margin < boxB.MinEdge.Z)
            return false;
        trace(PhysicTrace<int>::event);
        return !(PointCollisionDistance(position + vector3df(0.0f, 0.0f, margin)) >= 0.0f);
    }
    if (!(boxA.MinEdge.Z <= boxB.MaxEdge.Z))
        return false;
    const vector3df top = boxA.MaxEdge;
    if (GameObjectManager::isVehicle(data2->owner))
        margin = boxB.MinEdge.Z < 1500.0f ? 0.0f : margin + 20.0f;
    return boxB.MinEdge.Z <= top.Z - margin;
}
