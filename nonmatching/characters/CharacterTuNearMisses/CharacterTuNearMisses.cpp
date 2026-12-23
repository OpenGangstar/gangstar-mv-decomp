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

// 0x315f94, 962 bytes
void Character::collisionWithVehicle(Vehicle* other, vector3df velocity)
{
    if ((movementFlags & 0x20) || m_lastVehicle)
        return;
    if (movementFlags & 0x10000)
        return;
    if (other->getSpeed() > 18.0f) {
        const float speed = velocity.getLength() / 1000.0f * 3600.0f;
        if (speed > 18.0f) {
            int damage = 0;
            int variant = 0;
            if (speed < 50.0f) {
                damage = (int)((isPlayer() ? getMaxHealth() / 3.0f : getMaxHealth()) * 0.29999998f);
                variant = 0;
            } else if (speed >= 50.0f) {
                if (isPlayer())
                    damage = (int)(getMaxHealth() / 3.0f);
                else
                    damage = (int)(float)getMaxHealth();
                variant = 1;
            }

            float best = 0.0f;
            float dot = GetFront().dotProduct(-velocity);
            if (best < dot) {
                unknown1380 = variant + 3;
                best = dot;
            }
            dot = GetRight().dotProduct(-velocity);
            if (best < dot) {
                unknown1380 = variant + 7;
                best = dot;
            }
            dot = GetFront().dotProduct(velocity);
            if (best < dot) {
                unknown1380 = variant + 1;
                best = dot;
            }
            dot = GetRight().dotProduct(velocity);
            if (best < dot)
                unknown1380 = variant + 5;

            if (other->m_driver)
                other->m_driver->shout(4);
            applyDamage(damage, 8, other->m_driver);
            m_lastVehicle = other;
            lastCombatTime = 0;
            aiming = false;
            if (!isCurrentPlayer()) {
                AchievementManager::s_achievementManager->recordRanOverPed();
                LevelObject* driver = other->m_driver;
                if (Player::s_player == driver && getHealth() <= 0)
                    Player::s_player->onObjectKilled(this);
            } else {
                if (!isInDeepWater()) {
                    Player::s_player->stopShooting();
                    Application::GetInstance()->controls->lock();
                }
                playSFX(13);
            }
            if (isInDeepWater())
                unknown1380 = 0;
        }
    }
}

// 0x318930, 1380 bytes (retail 1384)
bool Character::onAnimationEnd(Character* character, AnimationManager::Clip clip)
{
    bool result = false;
    switch (clip.requestedAnim) {
    default:
        if (AnimationManager::getInstance()->getAnimation(character->animationSet, 0x4b) == clip.clipId) {
            character->unknown1452 = 0;
            character->unknown1449 = false;
            character->fallen = false;
            character->m_flinchVariant = -1;
            character->lastCombatTime = 0;
            character->aiming = false;
            if (character->isCurrentPlayer()) {
                if (character->movementFlags & 0x40000) {
                    character->movementFlags &= ~0x40000u;
                    CameraManager::getInstance()->enterMode(0, Player::s_player, 0.3f, 0);
                }
                Application::GetInstance()->controls->unlock();
            }
            if (!character->isInDeepWater())
                result = character->setAnimation2(83, 1.0f, false, 6, 125, 0);
            else
                result = character->setAnimation2(134, 1.0f, false, 6, 125, 0);
        }
        break;
    case 0x5e:
        character->applyDamage(character->maxHealth, 6, 0);
        character->die(false, true);
        // fall through
    case 0x5f:
    case 0x60:
        character->state__f62 = 0;
        if (character->isCurrentPlayer())
            Application::GetInstance()->controls->unlock();
        break;
    case 0x1a:
    case 0x1b:
    case 0x1c:
    case 0x1d:
    case 0x1e:
        character->unknown1380 = 0;
        character->fallDown();
        break;
    case 0x22:
    case 0x23:
    case 0x24:
        character->coverRight = false;
        character->coverPeekLeft = false;
        character->coverPeekRight = false;
        character->unknown1778 = true;
        break;
    case 0x25:
        character->unknown1447 = false;
        character->fallen = false;
        break;
    case 0x48:
        character->movementFlags &= ~0x2000u;
        character->movementFlags |= 0x4000;
        break;
    case 0x49:
        character->setAnimation2(-1, 1.0f, false, 6, 125, 0);
        break;
    case 0x4a:
    case 0x59:
        if (character->movementFlags & 0x2000) {
            character->movementFlags &= ~0x2000u;
            character->movementFlags |= 0x4000;
        }
        break;
    case 0x5c:
    case 0x5d:
        character->state__f62 = 2;
        character->unknown1117 = true;
        break;
    case 0x93:
        if (character->GetPosition().Z - character->waterLevel < 300.0f) {
            if (character->hasFlag(0x80000) || character->hasFlag(0x100000)) {
                if (character->hasFlag(0x100000))
                    character->state__f62 = 2;
                character->movementFlags &= ~0x180000u;
                result = character->setAnimation2(83, 1.0f, false, 6, 125, 0);
                character->unknown1452 = 0;
                character->unknown1449 = false;
                character->fallen = false;
                if (character->isCurrentPlayer())
                    Application::GetInstance()->controls->unlock();
            } else {
                character->fallDown();
            }
        } else {
            character->state__f62 = 2;
            character->movementFlags |= 8;
        }
        character->movementFlags &= ~0x20u;
        character->seatedInVehicle = false;
        break;
    case 0x94:
        character->seatedInVehicle = true;
        break;
    case 0x97:
    case 0x98:
        character->seatedInVehicle = false;
        break;
    case 0x9c:
    case 0x9d:
    case 0x9f:
        if (character->getVehicle() && character->getVehicle()->hasDoors()
            && character->getVehicle()->isDoorClosed(true) && !character->getVehicle()->isDoorOpening(true)
            && character->getVehicle()->isDoorClosed(false) && !character->getVehicle()->isDoorOpening(false))
            character->hide();
        break;
    case 0x85:
    case 0x86:
        if (character->hasFlag(8)) {
            if (character->isCurrentPlayer()) {
                character->resetCollisions();
                Application::GetInstance()->controls->unlock();
            }
            character->movementFlags &= ~8u;
        }
        break;
    case 0x91:
    case 0x92:
        character->finishThrownOutOfVehicle();
        break;
    case 0x79:
        if (character->getWeapon()) {
            if (!character->isCurrentPlayer() && character->getWeapon()->getClip() > 0)
                character->removeSubAnimation(125);
            character->getWeapon()->reload((WeaponInfos*)character->getWeaponInfos());
            if ((character->isCurrentPlayer() && character->getWeapon()->getWeaponType() == 14)
                || (character->isCurrentPlayer() && character->getWeapon()->getWeaponType() == 15))
                character->useWeapon(false);
            else if (character->getWeapon()->getWeaponType() == 11)
                character->getWeapon()->reloadRocket((WeaponInfos*)character->getWeaponInfos());
            else if (character->getWeapon() && character->getWeapon()->getWeaponType() == 12)
                character->getWeapon()->reloadGrenade((WeaponInfos*)character->getWeaponInfos());
            else if (character->getWeapon() && character->getWeapon()->getWeaponType() == 13)
                character->getWeapon()->reloadMolotov((WeaponInfos*)character->getWeaponInfos());
            character->aiming = false;
            character->weaponRaised = false;
            character->lastCombatTime = Application::GetInstance()->subsystem->timer->getTime();
        }
        break;
    }
    return result;
}

// 0x3192d8, 950 bytes. m_fallState is a second name of state__f62 (+0x48c)
void Character::updatePhysic(int elapsed)
{
    const vector3df position = GetPosition();
    if (hasFlag(0x10000) || isInAVehicle()) {
        field665 = false;
    } else {
        waterLevel = physics->GetHeight(position, boundingHeight(), 0, false);
        glitch::core::CMatrix4<float> transform(sceneNode->getAbsoluteTransformation());
        if (unknown1172 && !(isCurrentMainAnimation(147) && hasFlag(0x20)) && !hurdling
            && !m_climbing && !unknown1114 && !m_positionChanged) {
            if (field665) {
                transform[14] = physics->groundHeight - 140.0f;
                unknown1117 = false;
            } else {
                const float seconds = elapsed / 1000.0f;
                unknown1168 += seconds * -1961.33f;
                const float step = seconds * unknown1168;
                const float floor = isInDeepWater() ? physics->groundHeight - 140.0f : waterLevel;
                const float next = transform[14] + step;
                if (floor < next - 50.0f || (floor < next && (m_fallState == 1 || m_fallState == 2))) {
                    if (state__f62 == 0) {
                        if (isCurrentPlayer()
                            && (isCurrentMainAnimation(93) || isCurrentMainAnimation(92)
                                || isCurrentMainAnimation(123) || isCurrentMainAnimation(164)
                                || isCurrentMainAnimation(131))) {
                            state__f62 = 1;
                        } else {
                            state__f62 = 2;
                            unknown1117 = true;
                        }
                    }
                    if (isCurrentMainAnimation(3) || isCurrentMainAnimation(5))
                        state__f62 = 2;
                    if (state__f62 == 2) {
                        transform[14] += step;
                        unknown1160 -= step;
                    }
                } else {
                    transform[14] = floor;
                    unknown1168 = 0.0f;
                    if (unknown1160 > 0.0f || state__f62 == 2 || state__f62 == 1) {
                        state__f62 = unknown1160 >= 3000.0f ? 5 : unknown1160 >= 300.0f ? 4 : 3;
                        if (state__f62 == 4 && waterLevel > physics->groundHeight - 140.0f)
                            applyDamage((int)((unknown1160 - 300.0f) * 300.0f / 2700.0f), 2, 0);
                    }
                    if (isInDeepWater())
                        triggerBigWaterSplash();
                    unknown1160 = 0.0f;
                    unknown1778 = false;
                    unknown1117 = false;
                }
            }
            field665 = isInDeepWater() && state__f62 == 0;
        } else {
            field665 = false;
        }
        if (m_positionChanged)
            m_positionChanged = false;
        sceneNode->setAbsoluteTransformation(transform);
        sceneNode->updateAbsolutePosition(false);
    }

    if (m_positionCounter == 1) {
        m_positionCounter = 2;
    } else if (m_positionCounter == 2) {
        if (body) {
            for (b2Shape* shape = body->m_shapeList; shape; shape = shape->m_next)
                PhysicAttributes::s_world->Refilter(shape);
        }
        m_positionCounter = 0;
    }
    if (unknown1114) {
        m_climbing = false;
        unknown1114 = false;
    }
}

// 0x31d630, 1412 bytes (retail 1420)
void Character::setProperty(int property, int value)
{
    switch (property) {
    case 0xa0:
        unknown1445 = value;
        break;
    case 0x9f:
        unknown1444 = value;
        break;
    case 0x90:
        if (aiGetVehicle())
            aiGetVehicle()->setProperty(0x90, value);
        break;
    case 0x85:
        if (value)
            unknown1380 = 7;
        else
            unknown1380 = 0;
        break;
    case 0x7c:
        b1149 = value;
        break;
    case 0x7a:
        setTaggedVehicle(getClosestVehicleFrom(false));
        aiSetVehicle(taggedVehicle);
        if (taggedVehicle->m_driver)
            taggedVehicle->m_driver->b1105 = true;
        break;
    case 0x76:
        if (value)
            movementFlags |= 0x800000;
        else
            movementFlags &= ~0x800000u;
        break;
    case 0x75:
        if (value)
            movementFlags |= 0x200000;
        else
            movementFlags &= ~0x200000u;
        break;
    case 0x73:
        if (value)
            intentions |= 0x100;
        else
            intentions &= ~0x100;
        break;
    case 0x74:
        if (value)
            movementFlags |= 0x400000;
        else
            movementFlags &= ~0x400000u;
        break;
    case 0x72:
        unknown1152 = value ? 2 : 0;
        coverCrouched = false;
        break;
    case 0x71:
        unknown1152 = value ? 1 : 0;
        coverCrouched = true;
        break;
    case 0x70:
        if (value)
            intentions |= 0x80;
        else
            intentions &= ~0x80;
        break;
    case 0x6f:
        if (value) {
            intentions |= 0x40;
            unknown1118 = true;
        } else {
            intentions &= ~0x40;
        }
        break;
    case 0x6c:
        if (value)
            intentions |= 8;
        else
            intentions &= ~8;
        break;
    case 0x6b:
        if (value)
            intentions |= 4;
        else
            intentions &= ~4;
        break;
    case 0x67:
        if (!value) {
            target = 0;
            aiTarget = 0;
        }
        break;
    case 0x6a:
        if (value)
            intentions |= 2;
        else
            intentions &= ~2;
        break;
    case 0x63:
        unknown1195 = value;
        break;
    case 0x62:
        maneuver = value ? 6 : (maneuver == 6 ? 0 : maneuver);
        break;
    case 0x61:
        maneuver = value ? 4 : (maneuver == 4 ? 0 : maneuver);
        break;
    case 0x60:
        maneuver = value ? 1 : (maneuver == 1 ? 0 : maneuver);
        break;
    case 0x5f:
        maneuver = value ? 5 : (maneuver == 5 ? 0 : maneuver);
        break;
    case 0x5e:
        maneuver = value ? 3 - (glitch::os::Randomizer::rand() & 1)
                         : (maneuver == 2 || maneuver == 3 ? 0 : maneuver);
        break;
    case 0x5c:
        isShutDown = value;
        break;
    case 0x5b:
        setDriveRecklessly(value);
        break;
    case 0x57:
        crashSide = 2;
        break;
    case 0x55:
        if (vehicle)
            vehicle->physics->planes->unknown88 = value;
        break;
    case 0x54:
        resetProgression();
        break;
    case 0x53:
        if (value)
            unknown40 |= 0x40;
        else
            unknown40 &= ~0x40;
        break;
    case 0x50:
        destinationPending = value;
        break;
    case 0x43:
        aiming = value;
        weaponRaised = false;
        break;
    case 0x3e:
        if (value)
            movementFlags |= 1;
        else
            movementFlags &= ~1u;
        break;
    case 0x3d:
        lastCombatTime = Application::GetInstance()->subsystem->timer->getTime();
        break;
    case 0x38:
        if (value) {
            fallDown();
        } else {
            unknown1452 = 0;
            unknown1449 = false;
        }
        break;
    case 0x37:
        knockedOut = value;
        break;
    case 0x2e:
        if (value) {
            if (isSeatedInVehicle())
                movementFlags |= 0x800000;
        } else {
            movementFlags &= ~0x800000u;
        }
        break;
    case 0x4e:
        unknown1119 = value;
        break;
    case 0x4c:
        if (value)
            intentions |= 0x20;
        else
            intentions &= ~0x20;
        break;
    case 0x4b:
        if (value)
            intentions |= 0x10;
        else
            intentions &= ~0x10;
        break;
    case 0x46:
        if (vehicle)
            vehicle->setProperty(0x46, value);
        break;
    case 0x23:
        if (value)
            movementFlags |= 0x20000;
        else
            movementFlags &= ~0x20000u;
        break;
    case 0x1b:
        unknown1186 = value;
        break;
    case 0xd:
        unknown1424 = value;
        break;
    case 0xc:
        unknown1420 = value;
        break;
    case 8:
        if (value == 1) {
            Character* driver;
            if (!static_cast<const Character*>(this)->isDriving() && target && GameObjectManager::isCharacter(target)
                && static_cast<const Character*>(driver = static_cast<Character*>(target))->isDriving())
                doorIndex = driver->getVehicle()->getClosestEntryPoint(*this);
            else
                doorIndex = 1;
        } else if (!static_cast<const Character*>(this)->isDriving()) {
            if ((hasFlag(0x2000000) && getVehicle()) || value == 2)
                doorIndex = 2;
            else if (value == 3 || aiGetVehicle())
                doorIndex = static_cast<Vehicle*>(aiGetVehicle())->getClosestEntryPoint(*this);
            else
                doorIndex = 0;
        } else {
            doorIndex = 1;
        }
        break;
    case 5:
        unknown1106 = value;
        break;
    case 3:
        unknown1118 = value;
        b1105 = value;
        break;
    case 1:
        health = value;
        break;
    case 0x2d:
        if (value) {
            stoppedDriving = true;
        } else {
            stoppedDriving = false;
            resetCollisions();
        }
        break;
    case 0x33:
        fallen = value;
        break;
    }
}

// 0x313c78, 804 bytes. Declare getAttackableTarget() in Character.
extern "C" void* memmove(void* destination, const void* source, unsigned int size);
void* CustomAlloc(unsigned int size);

template<class T> class GameAllocator {};

namespace stlp_priv {
inline void* copyTrivial(const void* first, const void* last, void* result)
{
    const int size = static_cast<const char*>(last) - static_cast<const char*>(first);
    if (size == 0)
        return result;
    return static_cast<char*>(memmove(result, first, size)) + size;
}
}

// STLport vector over GameAllocator. push_back always appends one element, and retail specialised
// _M_insert_overflow into a local clone (.clone.6 at 0x313c20). insertCharacterOverflow stands in for it.
namespace std {
template<class T, class A> class vector;
}
static void insertCharacterOverflow(std::vector<Character*, GameAllocator<Character*> >& vector,
    Character** position, Character* const& value);

namespace std {
template<class T> class vector<T, GameAllocator<T> > {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }

    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }
    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            insertCharacterOverflow(*this, finish, value);
        }
    }

    T* start;
    T* finish;
    T* endOfStorage;
};
}

// _M_insert_overflow for trivially copyable elements, appending one element.
static __attribute__((noinline)) void insertCharacterOverflow(
    std::vector<Character*, GameAllocator<Character*> >& vector, Character** position, Character* const& value)
{
    const unsigned int oldSize = vector.size();
    const unsigned int length = oldSize + glitch::core::max_(oldSize, 1u);
    Character** newStart = static_cast<Character**>(CustomAlloc(length * sizeof(Character*)));
    Character** newFinish = static_cast<Character**>(stlp_priv::copyTrivial(vector.start, position, newStart));
    *newFinish = value;
    ++newFinish;
    CustomFree(vector.start, 0);
    vector.start = newStart;
    vector.finish = newFinish;
    vector.endOfStorage = newStart + length;
}

Character* Character::getAttackableTarget()
{
    std::vector<Character*, GameAllocator<Character*> > candidates;
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(0); object; object = object->next) {
        if (object == this || !GameObjectManager::isCharacter(object))
            continue;
        Character* character = static_cast<Character*>(object);
        if (static_cast<Character*>(object)->isTargetable()
            && !FactionsManager::getInstance()->isFriendly(faction, character->faction) && canDetect(character))
            candidates.push_back(character);
    }
    if (!isPlayer() && canDetect(Player::s_player))
        candidates.push_back(Player::s_player);

    float bestScore = 0.0f;
    Character* best = 0;
    for (int i = 0; i < candidates.size(); ++i) {
        float proximity = getWeapon()->getRangeSQ();
        const vector3df offset = GetPosition() - candidates[i]->GetPosition();
        const float facing
            = GetFront().dotProduct((candidates[i]->GetPosition() - GetPosition()).normalize()) + 1.0f;
        const float threat = getThreatFactor(candidates[i]);
        proximity /= offset.getLengthSQ();
        const float score = threat * ((proximity * 100.0f * 0.01f) * (facing * 100.0f * 0.01f));
        if (!best || score > bestScore) {
            best = candidates[i];
            bestScore = score;
        }
    }
    return best;
}

// 0x31783c, 1444 bytes. Uses position2d, line3d and ISceneCollisionManager from Character.cpp.
bool Character::aim(bool force)
{
    bool turning = false;
    if (isCurrentSubAnimation(121))
        return turning;

    Vector3 delta;
    glitch::core::position2d<int> center;
    if (target) {
        delta = target->GetPosition() - GetPosition();
        if (GameObjectManager::isCritter(target))
            delta.Z -= 500.0f;
    } else if (isCurrentPlayer()) {
        center = glitch::core::position2d<int>(0, 0);
        Application::GetInstance()->getScreenCenter(center);
        delta = Application::GetInstance()->sceneHolder->scene->collisionManager->getRayFromScreenCoordinates(
                    center, CameraManager::getInstance()->camera).end - GetPosition();
    }

    Vector3 direction(delta.X, delta.Y, 0.0f);
    direction.normalize();
    const glitch::core::CMatrix4<float>& transform = mountNode->getAbsoluteTransformation();
    const Vector3 forward(transform.M[4], transform.M[5], transform.M[6]);
    const float facing = (-forward).dotProduct(direction);
    const float facingAngle = acosf(glitch::core::clamp(facing, -1.0f, 1.0f)) * 57.295776f;
    float horizontal = (90.0f - facingAngle) / 90.0f;
    const float front = glitch::core::clamp(GetFront().dotProduct(direction), -1.0f, 1.0f);
    const float right = glitch::core::clamp(GetRight().dotProduct(direction), -1.0f, 1.0f);
    const float frontAngle = acosf(front);
    const float rightAngle = acosf(right);

    if (!unknown1664) {
        const float sideAngle = rightAngle * 57.295776f;
        const float side = (90.0f - sideAngle) / 90.0f;
        turning = side < -1.0f || side > 1.0f || frontAngle * 57.295776f > 95.0f;
        if (turning && force) {
            if (stateFlags & 1) {
                m_rotateDirection = !m_rotateDirection;
                rotate(180.0f, 1.0f);
                horizontal = -horizontal;
            } else {
                unknown1664 = Application::GetInstance()->subsystem->timer->getTime();
                unknown1656 = horizontal < 0.0f;
                unknown1660 = 0.0f;
            }
            turning = false;
        }
    }
    if (unknown1664) {
        const unsigned int now = Application::GetInstance()->subsystem->timer->getTime();
        const unsigned int elapsed = now - unknown1664;
        unknown1664 = now;
        float step = elapsed * 0.36f;
        unknown1660 += step;
        if (unknown1660 >= 180.0f) {
            m_rotateDirection = !m_rotateDirection;
            unknown1664 = 0;
        } else {
            if (unknown1656)
                step = -step;
            rotate(step, 1.0f);
        }
        turning = false;
    }

    delta.normalize();
    const glitch::core::CMatrix4<float>& orientation = m_node->getAbsoluteTransformation();
    const float upAngle = acosf(delta.X * orientation.M[8] + delta.Y * orientation.M[9] + delta.Z * orientation.M[10])
        * 57.295776f;
    float vertical;
    if (target)
        vertical = (90.0f - upAngle) / 45.0f;
    else if (isCurrentPlayer())
        vertical = (98.0f - upAngle) / 22.0f;

    if (!isInAVehicle()) {
        aim(horizontal, vertical);
    } else {
        const Vector3 toTarget = (target->GetPosition() - GetPosition()).normalize();
        const float angle = acosf(toTarget.dotProduct(GetFront())) * 57.295776f;
        const Vector3 heading = GetFront();
        aim(angle, -toTarget.X * heading.Y + toTarget.Y * heading.X);
    }
    turnPending = turning && !unknown1664;
    return turning;
}

// 0x317fe0, 2384 bytes. CameraController::getRight() is slot 5 of the object at CameraManager+8.
// The cross product of the reversed right vector and the Z axis.
inline Vector3 getForwardFromRight(const Vector3& right)
{
    const float y = -right.Y;
    const float z = -right.Z;
    const float x = -right.X;
    return Vector3(y + right.Z * 0.0f, z * 0.0f + right.X, x * 0.0f + right.Y * 0.0f);
}

void Character::useWeapon(bool held)
{
    if (getWeapon()->getWeaponType() == 10)
        shootingStopped = false;
    coverLocked = false;
    if (isCurrentPlayer() && !isInSnipingHUD() && !hurdling && !m_climbing && !state__f62
        && (getWeapon()->getWeaponType() == 14 || getWeapon()->getWeaponType() == 15)) {
        if (!isCurrentAnimation(121, isCovered()) || isAnimationEnded(isCovered())) {
            if (target) {
                turnToward(target->GetPosition(), false);
                aim(0.0f, 0.0f);
            } else if (isCovered()) {
                turnToward(GetPosition()
                        - getForwardFromRight(CameraManager::getInstance()->controller->getRight()),
                    false);
            }
            if (isCovered())
                coverLocked = true;
            else
                Application::GetInstance()->controls->enterSniping(true);
            lastShotTime = Application::GetInstance()->subsystem->timer->getTime() + 300;
        }
    } else if (isInSnipingHUD()) {
        shoot(false);
    } else if (isCovered()) {
        if (!isCurrentAnimation(121, true) || isAnimationEnded(true)) {
            if (target)
                turnToward(target->GetPosition(), false);
            else
                turnToward(GetPosition()
                        - getForwardFromRight(CameraManager::getInstance()->controller->getRight()),
                    false);
            coverLocked = true;
        }
    } else if (isVisible()) {
        if (!isCurrentSubAnimation(1)) {
            if (isInAVehicle() && isCurrentMainAnimation(2)) {
                if (isMainAnimationEnded())
                    coverLocked = true;
            } else if (isInAVehicle()
                && (GameObjectManager::isBoat(vehicle__f39) || GameObjectManager::isMoto(vehicle__f39))
                && (isCurrentMainAnimation(159) || isCurrentMainAnimation(156))) {
                if (isMainAnimationEnded())
                    setAnimation2(2, 1.0f, false, 6, 125, 0);
            }
        } else if (isSubAnimationEnded()) {
            coverLocked = true;
        }
    } else {
        shoot(false);
    }

    lastCombatTime = Application::GetInstance()->subsystem->timer->getTime();
    if (getWeapon() && getWeapon()->isGrenade()) {
        coverLocked = false;
        if (held) {
            setAnimation2(127, 1.0f, false, 6, 125, 0);
            if (!isCovered()) {
                if (isLocked())
                    setNextAnimation2(1, 1.0f, true, 1, 125);
                else
                    setNextAnimation2(91, 1.0f, true, 1, 125);
            }
            if (target || isCurrentPlayer()) {
                Vector3 delta;
                glitch::core::position2d<int> center;
                if (target) {
                    delta = target->GetPosition() - GetPosition();
                } else if (isCurrentPlayer()) {
                    center = glitch::core::position2d<int>(0, 0);
                    Application::GetInstance()->getScreenCenter(center);
                    delta = Application::GetInstance()->sceneHolder->scene->collisionManager->getRayFromScreenCoordinates(
                                center, CameraManager::getInstance()->camera).end - GetPosition();
                }

                Vector3 direction(delta);
                direction.Z = 0.0f;
                direction.normalize();
                const glitch::core::CMatrix4<float>& transform = mountNode->getAbsoluteTransformation();
                const Vector3 side(transform.M[0], transform.M[1], transform.M[2]);
                const Vector3 forward(transform.M[4], transform.M[5], transform.M[6]);
                const Vector3 backward = -forward;
                const float sideCosine = glitch::core::clamp(side.dotProduct(direction), -1.0f, 1.0f);
                const float forwardCosine = glitch::core::clamp(backward.dotProduct(direction), -1.0f, 1.0f);
                const float sideAngle = acosf(sideCosine) * 57.295776f;
                const float forwardAngle = acosf(forwardCosine) * 57.295776f;
                const float horizontal = (90.0f - forwardAngle) / 90.0f;
                const float front = glitch::core::clamp(GetFront().dotProduct(direction), -1.0f, 1.0f);
                const float right = glitch::core::clamp(GetRight().dotProduct(direction), -1.0f, 1.0f);
                const float frontAngle = acosf(front) * 57.295776f;
                const float rightAngle = acosf(right) * 57.295776f;

                delta.normalize();
                const glitch::core::CMatrix4<float>& orientation = m_node->getAbsoluteTransformation();
                const float upAngle = acosf(delta.X * orientation.M[8] + delta.Y * orientation.M[9]
                        + delta.Z * orientation.M[10])
                    * 57.295776f;
                treeSelector->setBlend9Weights(
                    AnimationManager::getInstance()->getAnimation(animationSetRef(), 127), horizontal,
                    (90.0f - upAngle) / 45.0f);
            }
            unknown1472 = reinterpret_cast<LevelObject*>(getWeapon())->GetPosition() - GetPosition();
            m_weaponOffsetValid = true;
        }
    }
}

// 0x31704c, 840 bytes.
void Character::meleeHit()
{
    if (isMeleeBlocked() || (isCurrentPlayer() && Application::GetInstance()->controls->isLocked())) {
        meleeHits = 0;
        meleeCombo = -1;
        meleeChained = false;
        return;
    }
    if (isCurrentMainAnimation(103) && !isMainAnimationEnded())
        return;

    if (meleeHits > 0 && meleeCombo == -1) {
        meleeCombo = 0;
        meleeHits--;
    }
    if (getWeapon()->getWeaponType() != 1)
        AnimationManager::getInstance()->switchAnimation(animationSet, 103, animationSet, meleeCombo + 13);
    else
        AnimationManager::getInstance()->switchAnimation(animationSet, 103, animationSet, meleeCombo + 110);
    if (AnimationManager::getInstance()->getAnimation(animationSet, 103) <= 0)
        return;

    m_flinchVariant = -1;
    setAnimation2(103, 1.0f, false, 1, 125, onMeleeHitAnimationEnd);
    lastCombatTime = currentTime() + 2000;
    if (!isInMeleeRange()) {
        CharacterSFXManager::getInstance()->playMeleeWooshSFX(this, meleeCombo);
        return;
    }

    CharacterSFXManager::getInstance()->playMeleeWooshSFX(this, meleeCombo);
    CharacterSFXManager::getInstance()->playMeleeAttackSFX(this, meleeCombo);
    turnToward(target->GetPosition(), false);
    if (isCurrentPlayer()) {
        const Vector3 position = GetPosition();
        const Vector3 targetPosition = target->GetPosition();
        Vector3 away = position - targetPosition;
        away.normalize();
        const Vector3 front = GetFront();
        const b2Vec2 velocity = 1000.0f * b2Vec2(front.X, front.Y);
        collisionBody->SetLinearVelocity(velocity);
    }
    if (meleeCombo == 2 && getWeapon()->getWeaponType() == 2) {
        AOEDamage(this, GetPosition(), GetFront(), getWeapon()->getRange(), getWeapon()->getAngle(),
            getWeapon()->getDamage() * 2);
        return;
    }
    if (GameObjectManager::isCharacter(target)) {
        Character* victim = static_cast<Character*>(target);
        if (!victim->meleeOpponent
            && (!victim->isCurrentPlayer() || (!(victim->stateFlags & 1) && !victim->hasAttacked(500)))) {
            victim->b1105 = true;
            victim->m_flinchVariant = meleeCombo;
            if (!victim->isCurrentPlayer())
                victim->turnToward(GetPosition(), false);
        }
    }
    const int damage = getWeapon()->getDamage() * (meleeCombo == 2 ? 2 : 1);
    target->applyDamage(damage, 1, this);
}

// 0x31ca7c, 2996 bytes. The declarations first, then the function.
template<class T> class GameAllocator {
public:
    void deallocate(T* pointer, unsigned int)
    {
        if (pointer)
            CustomFree(pointer, 0);
    }
};

namespace std {
struct __true_type {};

// The STLport vector with the game allocator.
template<class T> class vector<T, GameAllocator<T> > {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    vector(const vector& other);
    ~vector()
    {
        if (start)
            GameAllocator<T>().deallocate(start, endOfStorage - start);
    }

    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            _M_insert_overflow(finish, value, __true_type(), 1, true);
        }
    }
    void _M_insert_overflow(T* position, const T& value, const __true_type& trivial, unsigned int count, bool atEnd);

private:
    T* start;
    T* finish;
    T* endOfStorage;
};
}

namespace glitch {
namespace collada {
class ISceneNodeAnimator;
class CColladaDatabase {
public:
    ISceneNodeAnimator* constructAnimator() const;
};
}
}

class SceneAnimationSet {
public:
    static glitch::collada::CColladaDatabase* getColladaDatabase(int index, const char* file);
};

typedef std::vector<const char*, GameAllocator<const char*> > BoneNames;

class CustomSceneNodeAnimatorFilter {
public:
    static CustomSceneNodeAnimatorFilter* createFilter(glitch::collada::ISceneNodeAnimator* animator, int set,
        BoneNames bones, int mask);
};

void InitAllInOnes();

// Creates the animation filters. The masks select all bones, the upper body, the lower body and
// the two aiming sets.
void Character::loadAnimationFiles()
{
    glitch::collada::ISceneNodeAnimator* animator
        = SceneAnimationSet::getColladaDatabase(0, "./anim_ingame.bdae")->constructAnimator();

    BoneNames allBones;
    CustomSceneNodeAnimatorFilter::createFilter(animator, 0, allBones, 1);

    BoneNames upperBody;
    upperBody.push_back("Bip01_Spine");
    upperBody.push_back("Bip01_Spine1");
    upperBody.push_back("Bip01_Neck");
    upperBody.push_back("Bip01_Head");
    upperBody.push_back("Bip01_HeadNub");
    upperBody.push_back("Bip01_L_Clavicle");
    upperBody.push_back("Bip01_L_UpperArm");
    upperBody.push_back("Bip01_L_Forearm");
    upperBody.push_back("Bip01_L_Hand");
    upperBody.push_back("l_h_weapon");
    upperBody.push_back("Bip01_R_Clavicle");
    upperBody.push_back("Bip01_R_UpperArm");
    upperBody.push_back("Bip01_R_Forearm");
    upperBody.push_back("Bip01_R_Hand");
    upperBody.push_back("r_h_weapon");
    CustomSceneNodeAnimatorFilter::createFilter(animator, 0, upperBody, 2);

    BoneNames lowerBody;
    lowerBody.push_back("Bip01_Pelvis");
    lowerBody.push_back("Bip01-node");
    lowerBody.push_back("Bip01_L_Thigh-node");
    lowerBody.push_back("Bip01_L_Calf-node");
    lowerBody.push_back("Bip01_L_Foot-node");
    lowerBody.push_back("Bip01_L_Toe0-node");
    lowerBody.push_back("Bip01_R_Thigh-node");
    lowerBody.push_back("Bip01_R_Calf-node");
    lowerBody.push_back("Bip01_R_Foot-node");
    lowerBody.push_back("Bip01_R_Toe0-node");
    CustomSceneNodeAnimatorFilter::createFilter(animator, 0, lowerBody, 16);

    BoneNames rightArm;
    rightArm.push_back("Bip01_Neck");
    rightArm.push_back("Bip01_Head");
    rightArm.push_back("Bip01_HeadNub");
    rightArm.push_back("Bip01_R_Clavicle");
    rightArm.push_back("Bip01_R_UpperArm");
    rightArm.push_back("Bip01_R_Forearm");
    rightArm.push_back("Bip01_R_Hand");
    rightArm.push_back("r_h_weapon");
    rightArm.push_back("Bip01_Spine");
    rightArm.push_back("Bip01_Spine1");
    CustomSceneNodeAnimatorFilter::createFilter(animator, 0, rightArm, 4);

    BoneNames bothArms;
    bothArms.push_back("Bip01_Neck");
    bothArms.push_back("Bip01_Head");
    bothArms.push_back("Bip01_HeadNub");
    bothArms.push_back("Bip01_R_Clavicle");
    bothArms.push_back("Bip01_R_UpperArm");
    bothArms.push_back("Bip01_R_Forearm");
    bothArms.push_back("Bip01_R_Hand");
    bothArms.push_back("r_h_weapon");
    bothArms.push_back("Bip01_Spine");
    bothArms.push_back("Bip01_Spine1");
    bothArms.push_back("Bip01_L_Clavicle");
    bothArms.push_back("Bip01_L_UpperArm");
    bothArms.push_back("Bip01_L_Forearm");
    bothArms.push_back("Bip01_L_Hand");
    bothArms.push_back("l_h_weapon");
    CustomSceneNodeAnimatorFilter::createFilter(animator, 0, bothArms, 8);

    animator = SceneAnimationSet::getColladaDatabase(1, "./anim_alligator.bdae")->constructAnimator();
    CustomSceneNodeAnimatorFilter::createFilter(animator, 1, allBones, 1);
    InitAllInOnes();
}

// 0x314b58, 332 bytes. Uses the AllInOne classes of Character.cpp.
// Returns an unused scene of a definition, or creates another one.
static inline AllInOneInfo* getFreeAllInOne(int index)
{
    const unsigned int count = gAllInOnes[index].size();
    for (unsigned int i = 0; i < count; ++i) {
        AllInOneInfo* info = gAllInOnes[index][i];
        if (!info->inUse)
            return info;
    }
    gAllInOnes[index].resize(count + 1);
    AllInOneInfo* info = new (CHARACTER_FILE, 329, 1) AllInOneInfo();
    gAllInOnes[index][count] = info;
    info->Construct(gAllInOneDefinitions[index]);
    return gAllInOnes[index][count];
}

glitch::scene::ISceneNode* grabAllInOne(const char* name)
{
    if (!gUseAllInOneAnims || !strstr(name, "char_"))
        return 0;
    for (int i = 0; i < 4; ++i) {
        const int mesh = gAllInOneDefinitions[i].GetMeshIdx(name);
        if (mesh < 0)
            continue;
        AllInOneInfo* info = getFreeAllInOne(i);
        glitch::scene::ISceneNode* node = info->meshes[mesh];
        node->setUserPointer(info);
        node->setVisible(true);
        node->setRenderingLayer(150);
        info->inUse = true;
        reinterpret_cast<AnimatorTreeSelector*>(info->animation.helperB)->reset();
        info->node->grab();
        return info->node;
    }
    return 0;
}
