// Inactive research source; see SpawnPointHasCloseNeighbors.md. Uses the class views of src/game/world/SpawnPoint.cpp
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

// Reports whether an active object other than type 9, the given object and the ignored
// driver is within 500 units. As in retail, the driver is read from the first listed
// object, not from the given vehicle.
bool SpawnPoint::hasCloseNeighbors(const LevelObject* object) const
{
    LevelObject* other = GameObjectManager::s_gom->GetFirst(0);
    LevelObject* ignored = 0;
    if (object && GameObjectManager::isVehicle(object))
        ignored = other->driver;
    for (; other; other = other->next) {
        if (LevelObject::s_type[other->objectType] == 9)
            continue;
        if (!other->hasFlag(1))
            continue;
        if (other == ignored)
            continue;
        if (other == object)
            continue;
        vector3df otherPosition = other->getPosition();
        vector3df center = position;
        otherPosition.Z = 0.0f;
        center.Z = 0.0f;
        if (isWithin(otherPosition, center, 250000))
            return true;
    }
    return false;
}
