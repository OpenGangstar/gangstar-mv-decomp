// Inactive research source; see SpawnZoneHasCloseNeighbors.md. Uses the class views of src/game/world/SpawnPoint.cpp
// plus: LevelObject::s_type (signed char table), `next` (+12), `objectType` (+36, byte),
// `driver` (+640), `virtual vector3df getPosition() const` (+92), `virtual float getSpeed()`
// (+140) and `bool hasFlag(int flag) const { return (flags & flag) == flag; }`;
// Player::s_player with `virtual LevelObject* getVehicle()` (+68);
// GameObjectManager::GetFirst(int) and `static bool isVehicle(const LevelObject*)`.

static inline bool isWithin(const vector3df& a, const vector3df& b, int radiusSQ)
{
    const vector3df delta = a - b;
    return radiusSQ > delta.getLengthSQ();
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
        if (__builtin_expect(!(object->flags & 1), 0))
            continue;
        vector3df objectPosition = object->getPosition();
        vector3df center = info.position;
        objectPosition.Z = 0.0f;
        center.Z = 0.0f;
        if (isWithin(objectPosition, center, radiusSQ))
            return true;
    }
    return false;
}
