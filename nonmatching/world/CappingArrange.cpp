// Inactive research source (attempt 14); see CappingArrange.md. Uses the class views of
// src/game/world/PhysicAttributes.cpp.

// Orders a shape pair as (moving shape, capping shape). The capping shape is the first one with
// a batch segment, if that segment has type 6; without one, or without a moving owner, both are
// null.
std::pair<b2Shape*, b2Shape*> CappingCollisionManager::arrange(b2Shape* first, b2Shape* second)
{
    const PhysicsBodyData* data1 = static_cast<const PhysicsBodyData*>(first->GetBody()->GetUserData());
    const PhysicsBodyData* data2 = static_cast<const PhysicsBodyData*>(second->GetBody()->GetUserData());
    if (!data1 || !data2)
        return ShapePair(0, 0);
    intrusive_ptr<BatchMesh> mesh = GS3DStuff::s_batchMesh;
    b2Shape* capping;
    const SSegmentExt* segment;
    if (data1->segmentIndex != -1) {
        capping = first;
        segment = mesh->getExt(data1->segmentIndex);
    } else {
        if (data2->segmentIndex == -1)
            return ShapePair(0, 0);
        capping = second;
        segment = mesh->getExt(data2->segmentIndex);
    }
    if (segment->type != 6)
        return ShapePair(0, 0);
    LevelObject* owner = data1->owner;
    if (!owner) {
        if (!data2->owner || !GameObjectManager::isCharacter(data2->owner))
            return ShapePair(0, 0);
        owner = data2->owner;
        first = second;
    }
    if (!owner)
        return ShapePair(0, 0);
    return ShapePair(first, capping);
}
