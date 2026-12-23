// Near misses measured inside src/game/characters/Character.cpp.
// Not a standalone source: apply declarations.patch to Character.cpp, then append this file.
// See README.md for the comparison against retail.

extern "C" float cosf(float);

// 0x31c514, 640 bytes
LevelObject* Character::detectIntruder()
{
    const float distanceSQ = (Player::s_player->GetPosition() - GetPosition()).getLengthSQ();
    LevelObject* intruder;
    if (m_nearDetectionRadius * m_nearDetectionRadius >= distanceSQ) {
        if (Player::s_player->hasFlag(0x400) && Player::s_player->getVehicle())
            intruder = Player::s_player->playerVehicle();
        else
            intruder = Player::s_player;
    } else {
        if (!(m_farDetectionRadius * m_farDetectionRadius >= distanceSQ))
            return 0;
        const vector3df direction = (Player::s_player->GetPosition() - GetPosition()).normalize();
        const vector3df front = GetFront();
        if (!(cosf(m_detectionAngle * 0.017453292f) <= direction.dotProduct(front)))
            return 0;
        if (static_cast<const Player*>(Player::s_player)->isDriving())
            intruder = Player::s_player->playerVehicle();
        else
            intruder = Player::s_player;
    }
    if (!intruder)
        return 0;
    vector3df from = m_eyeNode->getAbsolutePosition();
    vector3df to = intruder->GetPosition();
    to.Z += 50.0f;
    b2Shape* shape = 0;
    TestRay(from, to - from, false, false, false, 0, 0, &shape, 0);
    if (shape && shape->m_body->m_userData
        && static_cast<Box2DUserInfo*>(shape->m_body->m_userData)->m_owner == intruder)
        return Player::s_player;
    return 0;
}

// 0x30cdbc, 588 bytes
Vehicle* Character::getClosestVehicleFrom(bool ignoreOwn) const
{
    Vehicle* closest = 0;
    float closestDistance;
    const vector3df position = GetPosition();
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(0); object; object = object->next) {
        if (!GameObjectManager::isVehicle(object) || object->isDead())
            continue;
        Vehicle* car = static_cast<Vehicle*>(object);
        if (!car->unknown592 || car->isDead())
            continue;
        if (car->m_body && lastVehicle != car)
            continue;
        if (s_type[car->typeIndex] == 6)
            continue;
        if (s_type[car->typeIndex] == 5)
            continue;
        if (car->m_driver || (car->tagger && GameObjectManager::isCop(car->tagger))) {
            if (GameObjectManager::isCop(this) || ignoreOwn || Player::s_player == car->m_driver)
                continue;
        }
        if (GameObjectManager::isCop(this) && !GameObjectManager::isCop(static_cast<LevelObject*>(car)))
            continue;
        const float distance = (car->GetPosition() - position).getLengthSQ();
        if (!closest || closestDistance > distance) {
            closest = car;
            closestDistance = distance;
        }
    }
    if (closest) {
        vector3df from = GetPosition();
        vector3df to = closest->GetPosition();
        from.Z += 50.0f;
        to.Z += 50.0f;
        b2Shape* shape = 0;
        const_cast<Character*>(this)->TestRay(from, to - from, false, false, false, 0, 0, &shape, 0);
        if (!shape || static_cast<Box2DUserInfo*>(shape->m_body->m_userData)->m_owner != closest)
            closest = 0;
    }
    return closest;
}

// 0x313660, 412 bytes
glitch::core::quaternion Character::calculateRotation(float angle, float)
{
    vector3df direction = GetPosition() - CameraManager::getInstance()->getPosition();
    direction = direction.normalize();
    vector3df side(-direction.Y * 1.0f - -direction.Z * 0.0f,
        -direction.Z * 0.0f - -direction.X * 1.0f,
        -direction.X * 0.0f - -direction.Y * 0.0f);
    side = side.normalize();
    const vector3df front = rotationAroundZ(angle) * GetFront();
    float turn = -side.dotProduct(front) * (m_rotateDirection ? -1.0f : 1.0f);
    if (isLocked()) {
        if (turn > 0.1f)
            turn = 0.1f;
        else if (turn < -0.1f)
            turn = -0.1f;
    }
    return attachNode->getRotation() * rotationAroundZ(turn);
}

// 0x3102e8, 760 bytes
void Character::init()
{
    EventManager* events = EventManager::s_eventManager;
    events->attach(22, this);
    events->attach(21, this);
    removeMainAnimation(0);
    unknown1452 = 0;
    health = maxHealth;
    LevelObject::m_flags &= ~0x10;
    movementFlags = 0;
    gunshotHeard = false;
    unknown1444 = false;
    unknown1445 = false;
    m_thrown = false;
    unknown1119 = true;
    unknown1449 = false;
    unknown1106 = false;
    destinationPending = false;
    destinationReached = false;
    lastCombatTime = 0;
    lastMeleeTime = 0;
    lastShotTime = 0;
    aimTime = 0;
    turnPending = false;
    m_flinching = false;
    unknown1447 = false;
    knockedOut = false;
    m_meleeActive = false;
    unknown1118 = false;
    m_meleeTarget = 0;
    m_meleeCombo = -1;
    m_flinchVariant = -1;
    m_lastFlinchVariant = -1;
    maneuver = 0;
    crashSide = 2;
    aiSetDestination(0);
    state__f62 = 0;
    unknown1160 = 0.0f;
    isShutDown = false;
    unknown1185 = false;
    unknown1188 = -5000;
    intentions = 0;
    aiController->setBehavior(BehaviorManager::getInstance()->getBehavior(behaviorId));
    aiController->reset();
    loadFireObjects("./p_fire_00.bdae");
    doorIndex = 0;
    unknown1752 = 0;
    seatedInVehicle = false;
    if (coverEntered && cover)
        cover->slot->marker->active = false;
    coverEntered = false;
    coverMoving = true;
    coverMovingLeft = false;
    coverMovingRight = false;
    coverAnimation = 4;
    coverDirection = -1;
    coverAngle = 0.0f;
    cover = 0;
    unknown1108 = true;
    unknown1380 = 0;
    for (int i = 0; i < 39; ++i)
        unknown1500[i] = -1;
    m_mainClip.reset();
    m_subClip.reset();
    if (!GameObjectManager::isCritter(this))
        AnimationManager::getInstance()->resetCombatAnimList(*this);
    setAnimation2(83, 1.0f, false, 6, 125, 0);
    setAnimation2(91, 1.0f, false, 6, 125, 0);
    fightAllowed = true;
    unknown1118 = true;
    fightPlayerAllowed = true;
    coverLocked = false;
    removeBloodPuddle();
}

// 0x3139d4, 204 bytes
static inline glitch::core::quaternion rotationOf(const glitch::core::CMatrix4<float>& source)
{
    glitch::core::CMatrix4<float> matrix(source);
    return glitch::core::quaternion(matrix);
}
static inline void readRotation(glitch::core::quaternion& out, const glitch::core::CMatrix4<float>& source)
{
    glitch::core::CMatrix4<float> matrix(source);
    out = matrix;
}

void Character::rotate(float angle, float)
{
    glitch::core::quaternion rotation = rotationOf(sceneNode->getAbsoluteTransformation());
    const float radians = angle * 0.017453292f;
    rotation = rotationAroundZ(radians) * rotation;
    sceneNode->setRotation(rotation);
    readRotation(rotation, attachNode->getRelativeTransformation());
    rotation = rotationAroundZ(radians) * rotation;
    attachNode->setRotation(rotation);
}
