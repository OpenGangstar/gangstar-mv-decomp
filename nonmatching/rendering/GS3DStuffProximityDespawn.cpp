// Inactive bodies of GS3DStuff::checkVehicleProximity and GS3DStuff::checkForDespawn.
// The class view they need is in GS3DStuffOpenBodiesView.cpp.

// Tells the HUD whether the player can enter the vehicle it already wants.
static inline Vehicle* refreshNearCar(Player* const& player)
{
    Vehicle* car;
    if ((car = player->m_stealVehicle) != 0 || (car = player->m_moveTarget) != 0) {
        if (car->canBeEntered(player) && player->isFree()
            && !ScriptManager::getInstance()->isInCinematic()) {
            CHudManager::s_hudManager->nearCar();
            return car;
        }
    }
    CHudManager::s_hudManager->notNearCar();
    return car;
}

static inline bool isWithinRange(const glitch::core::vector3d<float>& offset, float range)
{
    return range > __builtin_fabsf(offset.X) && range > __builtin_fabsf(offset.Y)
        && range > __builtin_fabsf(offset.Z);
}

bool GS3DStuff::checkVehicleProximity(std::vector<Vehicle*, GameAllocator<Vehicle*> >& vehicles)
{
    if (Player::s_player->inCoverRange() && !Player::s_player->m_inCover
        && Player::s_player->isFree())
        CHudManager::s_hudManager->nearCover();
    else
        CHudManager::s_hudManager->notNearCover();

    glitch::core::vector3d<float> playerPosition = Player::s_player->getPosition();
    glitch::core::vector3d<float> nearestOffset;
    Vehicle* nearest = 0;
    for (int i = 0; static_cast<unsigned int>(i) < vehicles.size(); ++i) {
        glitch::core::vector3d<float> offset = vehicles[i]->getPosition() - playerPosition;
        Vehicle* vehicle = vehicles[i];
        const float range = vehicle->m_enterDistance;
        if (!isWithinRange(offset, range))
            continue;
        if (nearest && !(offset.getLengthSQ() < nearestOffset.getLengthSQ()))
            continue;
        if (!vehicle->isDoorClear(true, Player::s_player->getBody())
            && !vehicles[i]->isDoorClear(false, Player::s_player->getBody()))
            continue;
        if (!(vehicles[i]->getSpeed() < 30.0f))
            continue;
        nearest = vehicles[i];
        nearestOffset = offset;
    }

    if (nearest && nearest->canBeEntered(Player::s_player) && Player::s_player->isFree()) {
        CHudManager* hud = CHudManager::s_hudManager;
        if (!hud->isNearShop()) {
            hud->nearCar();
            Player::s_player->m_stealVehicle = nearest;
            return true;
        }
    }

    Player::s_player->m_stealVehicle = 0;
    refreshNearCar(Player::s_player);
    return false;
}

// Despawns a spawned object that has left its spawn circle, unless the player
// still needs it. Returns the object that follows a despawned one.
LevelObject* GS3DStuff::checkForDespawn(LevelObject* object)
{
    const bool marked = object->hasFlag(0x80);
    if (marked || (object->m_flags & 0x810)) {
        Player* player = Player::s_player;
        const bool cop = GameObjectManager::isCop(object);
        if (object->getType() == 8 && !object->isDead()) {
            const Character* character = static_cast<const Character*>(object);
            if (character->isInAVehicle())
                return object;
            if (cop && WantedLevelManager::getInstance()->m_level > 0 && character->m_flag4a1) {
                const glitch::core::vector3d<float> offset = player->getPosition() - object->getPosition();
                if (offset.getLength() < 15000.0f)
                    return object;
            }
        } else if (GameObjectManager::isVehicle(object)
                   && !static_cast<Vehicle*>(object)->m_explosionFlag) {
            const Vehicle* vehicle = static_cast<const Vehicle*>(object);
            const Character* driver = vehicle->m_driver;
            if (driver) {
                if (driver->m_mayhemDisabled && !driver->hasFlag(0x800))
                    return object;
                if (driver->hasMovementFlag(0x10000) && driver->m_sceneNode
                    && (driver->m_sceneNode->flags11c & 1))
                    return object;
            }
            const int distance = static_cast<int>(
                object->getPosition().getDistanceFromSQ(Player::s_player->getPosition()));
            if (vehicle->m_flag140 && distance > 0 && distance < 100000000)
                return object;

            const glitch::core::vector3d<float> offset = player->getPosition() - object->getPosition();
            if (cop && vehicle->m_driver && offset.getLength() < 15000.0f)
                return object;
            if (object == player->m_moveTarget || object == player->m_stealVehicle
                || object == player->m_lastUsedVehicle)
                return object;
            if (vehicle->m_attached && vehicle->m_attached->isEnabled()) {
                const glitch::core::vector3d<float> attachedOffset =
                    vehicle->m_attached->getPosition() - object->getPosition();
                if (attachedOffset.getLength() < 15000.0f)
                    return object;
            }
        }

        const glitch::core::vector3d<float>& center = GameObjectManager::isVehicle(object)
            ? SpawnPoint::s_outterCenterCar : SpawnPoint::s_outterCenterCiv;
        const int distanceSquared = GameObjectManager::isVehicle(object) ? 32397042 : 9000000;
        if ((object->m_flags & 0x1000)
            || object->getPosition().getDistanceFromSQ(center) >= static_cast<float>(distanceSquared)
            || object->getType() == 18 || object->getType() == 19 || object->getType() == 20)
            return gom->despawn(object);
    }
    return object;
}
