// Inactive research source; see SpawnZoneHasCloseNeighbors.md. Uses the class views of src/game/world/SpawnPoint.cpp
// plus: LevelObject::s_type (signed char table), `next` (+12), `objectType` (+36, byte),
// `driver` (+640), `virtual vector3df getPosition() const` (+92), `virtual float getSpeed()`
// (+140) and `bool hasFlag(int flag) const { return (flags & flag) == flag; }`;
// Player::s_player with `virtual LevelObject* getVehicle()` (+68);
// GameObjectManager::GetFirst(int) and `static bool isVehicle(const LevelObject*)`.
// `isWithin` is the helper that the unit defines before SpawnPoint::hasCloseNeighbors.

// Null-checked access to a listed object. The test is known to succeed in the loop below and
// leaves no instruction, but it keeps GCC's call heuristic off the flag test.
static inline LevelObject* checkedObject(LevelObject* object)
{
    if (!object)
        return 0;
    return object;
}

// Reports whether an active object other than type 9 is near the point: within 500 units,
// or 1000 units while the player drives at 100 or faster.
bool SpawnZone::hasCloseNeighbors(const SpawnPointInfo& info) const
{
    LevelObject* object = GameObjectManager::s_gom->GetFirst(0);
    int radiusSQ = 250000;
    LevelObject* vehicle = Player::s_player->getVehicle();
    if (vehicle && vehicle->getSpeed() >= 100.0f)
        radiusSQ = 1000000;
    for (; object; object = object->next) {
        if (LevelObject::s_type[object->objectType] == 9)
            continue;
        if (!(object->flags & 1))
            continue;
        LevelObject* neighbor = checkedObject(object);
        vector3df objectPosition = neighbor->getPosition();
        vector3df center = info.position;
        objectPosition.Z = 0.0f;
        center.Z = 0.0f;
        if (isWithin(objectPosition, center, radiusSQ))
            return true;
    }
    return false;
}
