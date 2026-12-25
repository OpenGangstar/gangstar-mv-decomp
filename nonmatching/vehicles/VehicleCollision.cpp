// NONMATCHING: Vehicle::collision 0x34cba0, see VehicleCollision.md.
// Function body for src/game/vehicles/Vehicle.cpp (unit tu-vehicle), which holds all types it uses.
// Player::GetPlayer() is an inline accessor that returns Player::s_player. Add this accessor to Vehicle:
// Vector3 getVelocity() const { return velocity; }

// Damage, bumps and sounds of one impact. Types 8 and 11 are soft surfaces: no damage.
void Vehicle::collision(Vector3 impact, int type, Vehicle* other)
{
    flags |= 0x20000;
    impactFlags = 0;
    if (type == -1) {
        if (flags & 0x80000) {
            flags &= ~0x80000;
        } else {
            const Vector3 front = GetFront();
            impactFront.X = front.X;
            impactFront.Y = front.Y;
            impactFront.Z = front.Z;
            flags |= 0x80000;
        }
    }

    const float force = impact.getLength() / 1000.0f * 3600.0f;
    impactForce = force;
    if (!(force > 10.0f))
        return;
    float amount = damageFactor * (force / 100.0f);
    const Vector3 front = GetFront();
    const float frontDot = (impact / force).dotProduct(front);
    const bool slide = type == 11;
    const bool soft = type == 11 || type == 8;
    int damage;
    if (soft) {
        damage = static_cast<int>(amount * 0.0f);
    } else {
        if (morphingMesh) {
            if (morphingMesh->getWeightCount() == 2)
                morphingMesh->addFrontWeight(amount * 0.5f);
            else if (frontDot >= 0.0f)
                morphingMesh->addFrontWeight(amount);
            else
                morphingMesh->addBackWeight(amount);
        }
        damage = static_cast<int>(amount * 80.0f);
    }
    health -= damage;

    bool invulnerable;
    Character* occupant = driver;
    if (occupant) {
        if (other) {
            if (other->getDriver() == Player::GetPlayer()
                && getVelocity().getLengthSQ() < other->getVelocity().getLengthSQ()
                && GameObjectManager::isCop(this))
                WantedLevelManager::getInstance()->incrementMayhemPoints(5);
            if (damage <= 15) {
                occupant->onVehicleBumped();
            } else {
                // The second null check of other is inferred: it leaves no instruction but gives retail's block order.
                if (!occupant->attachedBody || (other && other->getDriver() == Player::GetPlayer())) {
                    if (getSpeed() < other->getSpeed())
                        occupant->applyDamage(0, 8, other->driver);
                }
            }
        }
        invulnerable = (occupant->stateFlags >> 2) & 1;
    } else {
        invulnerable = false;
    }

    if (Player::s_player->getVehicle() == this || (flags & 0x1000) || controlType == 6 || invulnerable) {
        CHudManager::s_hudManager->pokeCarBar(false);
        AchievementManager::s_achievementManager->recordDamage(damage);
    } else if (soft) {
        impactFlags |= 2;
    } else {
        impactFlags |= 1;
    }

    if (type != 8 && type != 11) {
        if (isCompletelyGrounded())
            respondToCollision(impact, force);
    }
    if (!(getSpeed() > 10.0f))
        return;
    if (soft)
        impactFlags |= 2;
    const int impactSound = getImpactSound(force, type, other);
    if (impactSound < 0 || (Player::s_player->stateFlags & 0x20))
        return;
    if (Player::s_player->getVehicle() == this || slide)
        SoundManager::getInstance()->fireAndForget(impactSound, GetPosition());
}
