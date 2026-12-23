// Inactive research source; see CappingArrange.md. Uses the class views of
// src/game/world/PhysicAttributes.cpp plus the members listed in the note.

// Orders a shape pair as (moving shape, capping shape). The capping shape is the one with a
// batch segment of type 6; without one, or without a moving owner, both are null.
std::pair<b2Shape*, b2Shape*> CappingCollisionManager::arrange(b2Shape* first, b2Shape* second)
{
    const PhysicsBodyData* data1 = static_cast<const PhysicsBodyData*>(first->GetBody()->GetUserData());
    const PhysicsBodyData* data2 = static_cast<const PhysicsBodyData*>(second->GetBody()->GetUserData());
    if (!data1 || !data2)
        return ShapePair(0, 0);
    intrusive_ptr<BatchMesh> mesh = GS3DStuff::s_batchMesh;
    b2Shape* capping = 0;
    if (data1->segmentIndex != -1) {
        if (mesh->getSegmentExt(data1->segmentIndex)->isCapping())
            capping = first;
    } else if (data2->segmentIndex != -1) {
        if (mesh->getSegmentExt(data2->segmentIndex)->isCapping())
            capping = second;
    }
    if (!capping)
        return ShapePair(0, 0);
    if (!data1->owner) {
        if (!data2->owner || !GameObjectManager::isCharacter(data2->owner))
            return ShapePair(0, 0);
        first = second;
        if (!data2->owner)
            return ShapePair(0, 0);
    }
    return ShapePair(first, capping);
}
