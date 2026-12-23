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
        if (GameObjectManager::isVehicle(object) && !object->isDead()) {
            Vehicle* car = static_cast<Vehicle*>(object);
            if (car->unknown592 && !car->isDead() && (!car->m_body || lastVehicle == car)
                && car->getType() != 6 && car->getType() != 5
                && ((!car->m_driver && (!car->tagger || !GameObjectManager::isCop(car->tagger)))
                    || (!GameObjectManager::isCop(this) && !ignoreOwn && Player::s_player != car->m_driver))
                && (!GameObjectManager::isCop(this) || GameObjectManager::isCop(static_cast<LevelObject*>(car)))) {
                const float distance = (car->GetPosition() - position).getLengthSQ();
                if (!closest || closestDistance > distance) {
                    closest = car;
                    closestDistance = distance;
                }
            }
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

inline int Character::isWatchedCharacterAttackingEnemy() const
{
    if (!unknown1264 || !GameObjectManager::isCharacter(unknown1264))
        return 0;
    Character* watched = static_cast<Character*>(unknown1264);
    if (!watched->hasAttacked(500) || !watched->target)
        return 0;
    if (!GameObjectManager::isCharacter(watched->target)) {
        if (!GameObjectManager::isVehicle(watched->target))
            return 0;
        const Character* driver = static_cast<Vehicle*>(watched->target)->m_driver;
        if (!driver)
            return 0;
        return !FactionsManager::getInstance()->isFriendly(watched->faction, driver->faction);
    }
    const Character* other = static_cast<Character*>(watched->target);
    return !FactionsManager::getInstance()->isFriendly(watched->faction, other->faction);
}

// 0x31a81c, 6392 bytes
int Character::getProperty(int property) const
{
    int value;
    switch (property) {
    case 0:
        value = health > 0;
        break;
    case 1:
        value = health;
        break;
    case 3:
        value = b1105;
        break;
    case 4:
        value = unknown1208 != 0;
        break;
    case 5:
        value = unknown1106;
        break;
    case 6:
        value = !isInAVehicle();
        break;
    case 7:
        value = getVehicle() && GameObjectManager::isBoat(getVehicle());
        break;
    case 8:
        value = doorIndex;
        break;
    case 9:
        isMainAnimationEnded();
        value = isMainAnimationEnded();
        break;
    case 11:
        isThrowingDriver();
        value = isThrowingDriver();
        break;
    case 12:
        value = unknown1420;
        break;
    case 13:
        value = unknown1424;
        break;
    case 14:
        value = lrand48() % 1000 + 1;
        break;
    case 15:
        value = unknown1428;
        break;
    case 16:
        value = getWeapon() && getWeapon()->isMelee();
        break;
    case 17:
        value = hasGun();
        break;
    case 18:
        value = getWeapon() && getWeapon()->isGun() && getWeapon()->isVisible();
        break;
    case 19:
        value = getWeapon()
            && (getWeapon()->getWeaponType() == 1 || (getWeapon()->isMelee() && getWeapon()->isVisible()));
        break;
    case 20:
        value = getWeapon() && (getWeapon()->isGun() || getWeapon()->isProjectile()) && getWeapon()->getClip() == 0;
        break;
    case 21:
        value = getWeapon()->hasAmmo(static_cast<WeaponInfos*>(const_cast<void*>(getWeaponInfos())));
        break;
    case 22:
        value = getWeapon()
            && (firesInBursts()
                    ? canBurst()
                    : (getWeapon()->isProjectile() ? getWeapon()->isReady(unknown1732 * 0.25f)
                                                   : getWeapon()->isGun() && getWeapon()->isReady(unknown1732)));
        break;
    case 23:
        value = !turnPending;
        break;
    case 82:
        if (aiDestination) {
            (aiDestination->GetPosition() - GetPosition()).getLengthSQ();
            value = (int)(aiDestination->GetPosition() - GetPosition()).getLengthSQ();
        } else {
            value = 0;
        }
        break;
    case 102:
        value = aiSource ? (int)(aiSource->GetPosition() - GetPosition()).getLengthSQ() : 0;
        break;
    case 24:
        if (target) {
            const float distanceSquared = (GetPosition() - target->GetPosition()).getLengthSQ();
            if (unknown1752 > 0)
                value = unknown1752 * unknown1752 > distanceSquared;
            else
                value = (getWeapon()->getRange() * minSweetSpot) * (getWeapon()->getRange() * minSweetSpot)
                    > distanceSquared;
        } else {
            value = 0;
        }
        break;
    case 25:
        value = target
            && (GetPosition() - target->GetPosition()).getLengthSQ()
                > (getWeapon()->getRange() * maxSweetSpot) * (getWeapon()->getRange() * maxSweetSpot);
        break;
    case 26:
        value = unknown1185;
        break;
    case 27:
        value = unknown1186;
        break;
    case 28:
        value = unknown1752 > 0;
        break;
    case 29:
        value = unknown1264 != 0;
        break;
    case 30:
        value = unknown1264 && GameObjectManager::isCharacter(unknown1264)
            && static_cast<const Character*>(static_cast<Character*>(unknown1264))->isDriving()
            && !GameObjectManager::isMoto(static_cast<Character*>(unknown1264)->getVehicle());
        break;
    case 31:
        value = isWatchedCharacterAttackingEnemy();
        break;
    case 39:
        value = target
            && (GetPosition() - target->GetPosition()).getLengthSQ()
                > getWeapon()->getRange() * getWeapon()->getRange();
        break;
    case 41:
        value = (GetPosition() - target->GetPosition()).getLengthSQ() <= 2250000.0f;
        break;
    case 42:
        if (getWeapon()->isMelee())
            value = target && (GetPosition() - target->GetPosition()).getLengthSQ() > 4000000.0f;
        else
            value = target
                && (GetPosition() - target->GetPosition()).getLengthSQ()
                    > getWeapon()->getRange() * getWeapon()->getRange();
        break;
    case 40:
        value = target
            ? (GetPosition() - target->GetPosition()).dotProduct(target->getLinearVelocity()) < 0.0f
                && target->getSpeed() - getSpeed() > 5.0f
            : 0;
        break;
    case 35:
        value = (movementFlags & 0x20000) != 0;
        break;
    case 36:
        value = !(getProperty(130) || getProperty(56) || getProperty(151) || getProperty(63) || getProperty(64))
            && (!aiGetVehicle() || !hasMovementFlag(0x10000));
        break;
    case 37:
        value = isCurrentPlayer();
        break;
    case 38:
        value = static_cast<Vehicle*>(aiGetVehicle())->m_driver
            && FactionsManager::getInstance()->isFriendly(faction,
                static_cast<Vehicle*>(aiGetVehicle())->m_driver->faction);
        break;
    case 43:
        value = target->getSpeed() <= 1.0f;
        target->getSpeed();
        break;
    case 44:
        value = target && GameObjectManager::isCharacter(target) && static_cast<Character*>(target)->isInDeepWater();
        break;
    case 45:
        value = stoppedDriving;
        break;
    case 46:
        value = isDriving();
        break;
    case 47:
        value = (movementFlags & 0x2000000) && getVehicle();
        break;
    case 48:
        value = isInAVehicle();
        break;
    case 49:
        value = (movementFlags & 0x40000000) != 0;
        break;
    case 50:
        value = vehicle && vehicle->getProperty(149);
        break;
    case 51:
        value = fallen;
        break;
    case 52:
        value = m_meleeRecoverTime != 0;
        break;
    case 53:
        value = m_flinchVariant != -1;
        break;
    case 54:
        value = unknown1447;
        break;
    case 55:
        value = knockedOut;
        break;
    case 56:
        value = unknown1452 || unknown1449;
        break;
    case 57:
        value = target
            && ((GameObjectManager::isCharacter(target) && static_cast<Character*>(target)->unknown1452)
                || GameObjectManager::isCritter(target))
            && (!static_cast<Character*>(target)->isCurrentPlayer()
                || (CHudManager::s_hudManager->isInWalkHud()
                    && !Application::GetInstance()->controls->isInTransition()));
        break;
    case 58:
        value = onFire;
        break;
    case 59:
        value = isInWater();
        break;
    case 60:
        value = isInDeepWater();
        break;
    case 62:
        value = (movementFlags & 1) != 0;
        break;
    case 63:
        value = hurdling;
        break;
    case 64:
        value = coverRight || coverPeekLeft || coverPeekRight;
        break;
    case 65:
        value = WantedLevelManager::getInstance()->level > 0;
        break;
    case 66:
        value = lockOnWeapon || cameraTracksTarget;
        break;
    case 67:
        value = aiming;
        break;
    case 68:
        value = lastCombatTime != 0;
        break;
    case 69:
        value = (unsigned int)Application::GetInstance()->subsystem->timer->getTime() >= (unsigned int)(lastCombatTime + 1500);
        break;
    case 70:
        value = vehicle ? vehicle->getProperty(70) : 0;
        break;
    case 71:
        value = isInMeleeRange();
        break;
    case 72:
        value = target && (GetPosition() - target->GetPosition()).getLengthSQ() <= 108900.0f;
        break;
    case 73:
        value = target && (GetPosition() - target->GetPosition()).getLengthSQ() <= 129600.0f;
        break;
    case 74:
        value = hasMeleeToken();
        break;
    case 75:
        value = (intentions & 0x10) != 0;
        break;
    case 76:
        value = (intentions & 0x20) != 0;
        break;
    case 77:
        value = (movementFlags & 0x1000000) != 0;
        break;
    case 78:
        value = unknown1119 && (unsigned int)Application::GetInstance()->subsystem->timer->getTime() >= lastAttackedTime + 10000;
        break;
    case 80:
        value = destinationPending;
        break;
    case 81:
        value = hasReachedDestination();
        break;
    case 83:
        value = (unknown40 & 0x40) != 0;
        break;
    case 84:
        value = const_cast<Character*>(this)->isProgressingTowardDestination();
        break;
    case 85:
        value = vehicle->physics->planes->unknown88;
        break;
    case 86:
        value = (vehicle->flags & 0x80000) != 0;
        break;
    case 88:
        value = vehicle->unknown676 != 0;
        break;
    case 89:
        value = m_path != 0;
        break;
    case 90:
        value = m_path && followWaypoint == 1;
        break;
    case 91:
        value = (movementFlags & 4) != 0;
        break;
    case 92:
        value = isShutDown;
        break;
    case 93:
        value = maneuver != 0;
        break;
    case 94:
        value = maneuver == 2 || maneuver == 3;
        break;
    case 95:
        value = maneuver == 5;
        break;
    case 96:
        value = maneuver == 1;
        break;
    case 97:
        value = maneuver == 4;
        break;
    case 98:
        value = maneuver == 6;
        break;
    case 99:
        value = unknown1195;
        break;
    case 100:
        value = (movementFlags & 0x80) != 0;
        break;
    case 103:
        value = target && !target->isDead();
        break;
    case 104:
        value = target && GameObjectManager::isCharacter(target) && static_cast<Character*>(target)->isInAVehicle();
        break;
    case 106:
        value = (intentions & 2) != 0;
        break;
    case 107:
        value = (intentions & 4) != 0;
        break;
    case 108:
        value = (intentions & 8) != 0;
        break;
    case 109:
        value = wantToMeleeHit();
        break;
    case 110:
        value = !GameObjectManager::isCop(this) || unknown1216
            || (WantedLevelManager::getInstance()->level > 1 && !isInAVehicle())
            || GameObjectManager::isBoat(vehicle);
        break;
    case 111:
        value = (intentions & 0x40) != 0;
        break;
    case 112:
        value = (intentions & 0x80) != 0;
        break;
    case 113:
        value = unknown1152 == 1;
        break;
    case 114:
        value = unknown1152 == 2;
        break;
    case 115:
        value = (intentions & 0x100) != 0;
        break;
    case 116:
        value = (movementFlags & 0x400000) != 0;
        break;
    case 117:
        value = (movementFlags & 0x200000) != 0;
        break;
    case 118:
        value = (movementFlags & 0x800000) && (!vehicle || !GameObjectManager::isBoat(vehicle));
        break;
    case 119:
        value = vehicle && GameObjectManager::isBoat(vehicle);
        break;
    case 120:
        value = isInDeepWater();
        break;
    case 121:
        value = aiGetVehicle() != 0;
        break;
    case 122:
        value = target ? getClosestVehicleFrom(false) != 0 : taggedVehicle != 0;
        break;
    case 123:
        value = target && GameObjectManager::isCharacter(target)
            && static_cast<const Character*>(static_cast<Character*>(target))->isDriving()
            && static_cast<Character*>(target)->hasFinishedEnteringVehicle();
        break;
    case 124:
        value = b1149;
        break;
    case 125:
        value = m_coverShape && !static_cast<Box2DUserInfo*>(m_coverShape->m_body->GetUserData())->active;
        break;
    case 126:
        value = isCovered() && coverEntered;
        break;
    case 127:
        value = unknown1150;
        break;
    case 128:
        value = canMoveInCover(true);
        break;
    case 129:
        value = canMoveInCover(false);
        break;
    case 130:
        value = unknown1380 != 0;
        break;
    case 131:
        value = unknown1380 == 1;
        break;
    case 132:
        value = unknown1380 == 2;
        break;
    case 133:
        value = unknown1380 == 7;
        break;
    case 134:
        value = unknown1380 == 8;
        break;
    case 135:
        value = unknown1380 == 5;
        break;
    case 136:
        value = unknown1380 == 6;
        break;
    case 137:
        value = unknown1380 == 3;
        break;
    case 138:
        value = unknown1380 == 4;
        break;
    case 139:
        value = unknown1452 && isUnderVehicle();
        break;
    case 141:
        isSeatedInVehicle();
        value = isSeatedInVehicle();
        break;
    case 151:
        value = state__f62 != 0;
        break;
    case 152:
        state__f62 == 1 && isCurrentMainAnimation(164);
        value = state__f62 == 1 && isCurrentMainAnimation(164);
        break;
    case 153:
        state__f62 == 1 && isCurrentMainAnimation(123);
        value = state__f62 == 1 && isCurrentMainAnimation(123);
        break;
    case 154:
        value = state__f62 == 2;
        break;
    case 155:
        value = state__f62 == 3;
        break;
    case 156:
        value = state__f62 == 4;
        break;
    case 157:
        value = state__f62 == 5;
        break;
    case 159:
        value = unknown1444;
        break;
    case 160:
        value = unknown1445;
        break;
    case 161:
        value = unknown1416 == 0;
        break;
    case 162:
        value = unknown1416 == 1;
        break;
    case 163:
        heardGunshot();
        value = heardGunshot();
        break;
    case 164:
        value = m_farDetectionRadius > 0.0f;
        break;
    case 165:
        value = m_farDetectionRadius > 0.0f
            && (GetPosition() - getGuardZoneCenter()).getLengthSQ() > m_farDetectionRadius * m_farDetectionRadius;
        break;
    case 166:
        value = m_farDetectionRadius > 0.0f && (GetPosition() - getGuardZoneCenter()).getLengthSQ() > 900.0f;
        break;
    case 32:
        value = unknown1264
            ? (GameObjectManager::isVehicle(unknown1264)
                    ? (GetPosition() - unknown1264->GetPosition()).getLengthSQ() > 1080000.0f
                    : (GetPosition() - unknown1264->GetPosition()).getLengthSQ() > 360000.0f)
            : 0;
        break;
    case 33:
        value = unknown1264
            ? (GameObjectManager::isVehicle(unknown1264)
                    ? (GetPosition() - unknown1264->GetPosition()).getLengthSQ() <= 1080000.0f
                    : (GetPosition() - unknown1264->GetPosition()).getLengthSQ() <= 360000.0f)
            : 0;
        break;
    case 34:
        value = unknown1264
            ? (GameObjectManager::isVehicle(unknown1264)
                    ? (GetPosition() - unknown1264->GetPosition()).getLengthSQ() <= 120000.0f
                    : (GetPosition() - unknown1264->GetPosition()).getLengthSQ() <= 40000.0f)
            : 0;
        break;
    case 167:
        value = target != 0;
        break;
    case 168:
        value = fightAllowed && (!ScriptManager::getInstance()->isInCinematic() || unknown1118);
        break;
    case 169:
        value = getProperty(48) || getProperty(170);
        break;
    case 170:
        value = getProperty(107) || getProperty(108) || getProperty(49);
        break;
    case 171:
        value = !getProperty(110) || !getProperty(17) || getProperty(71) || getProperty(76);
        break;
    }
    return value;
}

inline bool Character::canUseAsCover(const Box2DUserInfo* info, LevelObject* owner) const
{
    Application::GetInstance();
    boost::intrusive_ptr<BatchMesh> mesh(GS3DStuff::s_batchMesh);
    if (info->segmentIndex != -1) {
        const SSegmentExt* segment = mesh->getSegment(info->segmentIndex);
        if (segment) {
            if (segment->type == 5)
                return true;
            if (segment->type == 4)
                return true;
        }
    }
    if (!owner)
        return false;
    if (isCurrentPlayer()) {
        if (GameObjectManager::isVehicle(owner) && (owner->isDead() || owner->getSpeed() > 1.0f))
            return false;
        return (owner->flags & 0x2000) != 0;
    }
    if (GameObjectManager::isVehicle(owner))
        return false;
    return (owner->flags & 0x2000) != 0;
}

inline void Character::resetCover()
{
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
}

// 0x311734, 2616 bytes
void Character::pollForCover()
{
    using glitch::video::SColor;

    if (!isCurrentPlayer() && isCovered()) {
        if (unknown1152 && !canMoveInCover(unknown1152 == 1))
            unknown1152 = 0;
        if (gDebugNPCCover) {
            SColor color(255, 255, 255, 255);
            GS3DStuff::drawShape(coverShape, color);
            const b2Vec2 position = body->m_xf.position;
            const b2Vec2 normal(coverNormal.X, coverNormal.Y);
            const b2Vec2 behind = position - normal;
            const b2Vec2 side(-normal.y, normal.x);
            b2Segment segment;
            segment.p1 = position - side;
            segment.p2 = behind - side;
            GS3DStuff::drawSegment(segment, 400.0f, color);
            segment.p1 = segment.p1 + side;
            segment.p2 = segment.p2 + side;
            GS3DStuff::drawSegment(segment, 400.0f, color);
        }
    } else if (body) {
        const b2Vec2 position = body->m_xf.position;
        b2AABB aabb;
        aabb.lowerBound.Set(position.x - 3.5f, position.y - 3.5f);
        aabb.upperBound.Set(position.x + 3.5f, position.y + 3.5f);
        if (isDebuggingCover())
            GS3DStuff::drawAABB(aabb, SColor(255, 147, 20, 255));

        b2Shape* shapes[100];
        const int count = body->m_world->Query(aabb, shapes, 100);
        b2Shape* bestShape = 0;
        glitch::core::vector3d<float> bestPoint(0.0f, 0.0f, 0.0f);
        b2Vec2 bestNormal;
        b2Vec2 bestEdge;
        int bestIndex;
        float bestDistance = -1.0f;
        if (count > 1) {
            for (int i = 0; i < count; ++i) {
                b2Shape* shape = shapes[i];
                if (shape->m_body == body || shape->m_isSensor)
                    continue;
                Box2DUserInfo* info = static_cast<Box2DUserInfo*>(shape->m_body->GetUserData());
                if (!info)
                    continue;
                if (!isCovered()) {
                    if (info->active)
                        continue;
                }
                LevelObject* owner = info->m_owner;
                const float height = owner ? owner->GetPosition().Z : info->bottom;
                if (GetPosition().Z > height + 50.0f || GetPosition().Z < height - 50.0f)
                    continue;
                if (!canUseAsCover(info, owner))
                    continue;

                b2Segment segment;
                const bool targeted = !isCurrentPlayer() && target && !isCovered();
                if (targeted)
                    segment.p1 = target->getBody()->m_xf.position;
                else
                    segment.p1 = body->m_xf.position;
                bool entered = false;
                if (coverEntered) {
                    segment.p2 = coverEdge;
                    entered = coverEntered;
                }
                float fraction;
                b2Vec2 normal;
                const int index = getCoverPoint(shape, fraction, normal, segment, entered, targeted);
                if (index == -1)
                    continue;

                const b2Vec2 hit = b2Vec2((1.0f - fraction) * segment.p1.x, (1.0f - fraction) * segment.p1.y)
                    + b2Vec2(fraction * segment.p2.x, fraction * segment.p2.y);
                const glitch::core::vector3d<float> point = glitch::core::vector3d<float>(hit.x, hit.y, 0.0f) * 100.0f;
                if (!isCovered()) {
                    b2Shape* blocker;
                    if (!TestRay(point + glitch::core::vector3d<float>(normal.x, normal.y, 0.0f) * 30.0f
                                + glitch::core::vector3d<float>(0.0f, 0.0f, GetPosition().Z + 50.0f),
                            glitch::core::vector3d<float>(0.0f, 0.0f, 0.0f), false, false, false, 0, 0, &blocker, 0)) {
                        if (!blocker)
                            continue;
                        Box2DUserInfo* blockerInfo = static_cast<Box2DUserInfo*>(blocker->m_body->GetUserData());
                        if (blockerInfo && blockerInfo->m_owner && !GameObjectManager::isCharacter(blockerInfo->m_owner))
                            continue;
                    }
                }

                const float distance = (point - GetPosition()).getLengthSQ();
                const bool closer = bestDistance < 0.0f || bestDistance > distance;
                if (closer) {
                    bestShape = shape;
                    bestDistance = distance;
                    bestPoint = point;
                    bestNormal = normal;
                    bestEdge = segment.p2;
                    bestIndex = index;
                }
                if (isDebuggingCover()) {
                    GS3DStuff::drawShape(shape, SColor(255, 255, 255, 255));
                    GS3DStuff::drawSegment(segment, 400.0f, SColor(255, 255, 255, 255));
                    GS3DStuff::drawPoint(point, 400.0f, 5.0f, SColor(255, 255, 255, 255));
                    const glitch::core::vector3d<float> end
                        = point + glitch::core::vector3d<float>(normal.x, normal.y, 0.0f) * 100.0f;
                    GS3DStuff::drawLine(point, end, 400.0f, SColor(255, 255, 255, 255));
                }
            }
        }

        int state;
        if (bestShape) {
            coverShape = bestShape;
            coverEdge = bestEdge;
            coverNormal = glitch::core::vector3d<float>(bestNormal.x, bestNormal.y, 0.0f);
            coverDestination = bestPoint + glitch::core::vector3d<float>(bestNormal.x, bestNormal.y, 0.0f) * 30.0f;
            if (bestShape->m_type == 0) {
                if (coverEntered && coverDirection != -2) {
                    unknown1036.X = bestNormal.x;
                    unknown1036.Y = bestNormal.y;
                    coverAngle = 0.7f;
                    coverMovingLeft = true;
                    coverMovingRight = false;
                }
                if (coverEntered && coverAnimation > 1
                    && coverAngle >= unknown1036.X * coverNormal.X + unknown1036.Y * coverNormal.Y
                            + unknown1036.Z * coverNormal.Z) {
                    coverAnimation = 0;
                    unknown1036.X = bestNormal.x;
                    unknown1036.Y = bestNormal.y;
                    coverAngle = 0.0f;
                    coverMovingRight = !coverMovingRight;
                }
            } else if (bestShape->m_type == 1) {
                if (coverDirection != bestIndex) {
                    const b2PolygonShape* polygon = static_cast<const b2PolygonShape*>(bestShape);
                    const b2Vec2 first = polygon->m_vertices[bestIndex];
                    const b2Vec2 second = polygon->m_vertices[(bestIndex + 1) % polygon->m_vertexCount];
                    const b2Vec2 half = 0.5f * (second - first);
                    const b2Vec2 outward(-half.y, half.x);
                    const b2Vec2 middle(half.x + first.x, half.y + first.y);
                    coverEdge = outward + middle;
                    const b2XForm& transform = bestShape->m_body->m_xf;
                    const b2Vec2 edge = coverEdge;
                    coverEdge = b2Vec2(edge.x * transform.R.col1.x + edge.y * transform.R.col2.x,
                                    edge.x * transform.R.col1.y + edge.y * transform.R.col2.y)
                        + transform.position;
                    if (coverEntered && (coverDirection != -2 || coverMovingRight)) {
                        coverMovingLeft = false;
                        coverMovingRight = false;
                        coverAnimation = 0;
                    }
                }
            }
            coverRequested = true;
            coverDirection = bestIndex;
            state = 2;
        } else {
            resetCover();
            state = 0;
        }
        if (isCurrentPlayer()) {
            switch (state) {
            case 0:
                leaveCover();
                break;
            case 2:
                takeCover();
                break;
            }
        }
    }
}

inline bool Character::isIncapacitated()
{
    return hasFlag(0x4000) && !hasFlag(0x2000) && !isInSnipingHUD();
}

inline bool Character::hasSniperWeapon()
{
    return getWeapon()->getWeaponType() == 14 || getWeapon()->getWeaponType() == 15;
}

inline bool Character::isShadowHidden()
{
    return isInWater() || isInAVehicle() || isDead();
}

inline void Character::aimAlong(float angle, const Vector3& direction, const Vector3& front)
{
    aim(angle * (180.0f / glitch::core::PI), -direction.X * front.Y + direction.Y * front.X);
}

// 0x3199d4, 3656 bytes
void Character::Update(int elapsed)
{
    if (hidden)
        show(true);
    if (health <= 0 && aiController->getBehavior() != BehaviorManager::DIE && !unknown1380)
        aiController->setBehavior(BehaviorManager::DIE);

    fireUpdate();
    if (isIncapacitated()) {
        if (fireNode) {
            fireNode->setVisible(false);
            freeFireObjects();
        }
    }
    if (isIncapacitated() && !unknown28 && !isCurrentPlayer()) {
        unknown1188 += elapsed;
        int alpha = (int)((float)unknown1188 / 3000.0f * -255.0f + 255.0f);
        if (alpha < 0)
            alpha = 0;
        else if (alpha >= 255)
            alpha = 255;
        if (alpha == 0) {
            flags |= 0x1000;
            return;
        }
    }

    if (getWeapon() && getWeapon()->getWeaponType() == 10) {
        if (getWeapon()->getClip() == 1)
            shoot(false);
        if (shootingStopped || getWeapon()->getClip() == 0)
            getWeapon()->animator->setCurrentFrame(getWeapon()->animator->endFrame);
        if (shootingStopped && !unknown1093)
            getWeapon()->flashNode->setVisible(false);
        if (ScriptManager::getInstance()->isInCinematic()) {
            getWeapon()->animator->setCurrentFrame(getWeapon()->animator->endFrame);
            getWeapon()->flashNode->setVisible(false);
            shootingStopped = true;
            unknown1093 = false;
        }
    }

    if (getWeapon() && getWeapon()->isGrenade()) {
        if (isCurrentMainAnimation(127)) {
            const Vector3 offset = getWeapon()->asLevelObject()->GetPosition() - GetPosition();
            if (unknown1472.Z > offset.Z && unknown1708) {
                coverLocked = true;
                unknown1708 = false;
            }
        }
        if (isCurrentSubAnimation(127)) {
            coverLocked = true;
            unknown1708 = false;
        }
        unknown1472 = getWeapon()->asLevelObject()->GetPosition() - GetPosition();
    }

    if (isInAVehicle() && (GameObjectManager::isBoat(vehicle) || GameObjectManager::isMoto(vehicle))) {
        const int animation = AnimationManager::getInstance()->getAnimation(animationSetRef(), 2);
        if (getWeapon() && WeaponManager::s_weaponManager->isWeaponUsableFromVehicle(*this, getWeapon())
            && animation == vehicleAimAnimation) {
            if (target) {
                const float angle = acosf((target->GetPosition() - GetPosition()).normalize().dotProduct(GetFront()));
                aimAlong(angle, (target->GetPosition() - GetPosition()).normalize(), GetFront());
            } else {
                treeSelector->setBlend2_5Weights(
                    AnimationManager::getInstance()->getAnimationDescriptor(animation)->blender, 0.0f, 0.0f);
            }
        }
        if (GameObjectManager::isBoat(vehicle)) {
            const float left = vehicle->getWheel(0)->waterDepth;
            const float right = vehicle->getWheel(1)->waterDepth;
            if (left > -250.0f || right > -250.0f)
                movementFlags |= 0x80;
            else
                movementFlags &= ~0x80;
        }
    }

    filterSpeed(elapsed);
    if ((GameObjectManager::isCop(this) || m_farDetectionRadius > 0.0f) && !isDead()) {
        Vector3 hit;
        unknown1185 = canSeeLevelObject(Player::s_player, hit);
        if (GameObjectManager::isCop(this)) {
            if (unknown1185)
                WantedLevelManager::getInstance()->playerSeen = true;
            if (WantedLevelManager::getInstance()->level <= 0) {
                b1105 = false;
                intentions &= ~0x40;
            }
        }
    }

    if (coverLocked && isReadyToShoot()) {
        if (isCurrentPlayer() && hasSniperWeapon())
            Application::GetInstance()->controls->enterSniping(true);
        else
            shoot(false);
        coverLocked = false;
    }

    Application::GetInstance();
    LevelObject::Update(elapsed);
    if (unknown1096 != 2.0f)
        pitch = unknown1096;

    if (gEnableAi && (isCurrentPlayer() || isVisible() || isInAVehicle())) {
        if (!isCurrentPlayer() && cover) {
            const Vector3 offset = GetPosition() - Player::s_player->GetPosition();
            float limit = (float)gPhonePerf.streamingRadius;
            limit += limit * 0.5f;
            if (limit * limit < offset.getLengthSQ()) {
                leaveCover();
                intentions &= ~0x80;
                coverEntered = false;
                coverMoving = true;
                coverMovingLeft = false;
                coverMovingRight = false;
                coverAnimation = 4;
                coverDirection = -1;
                coverAngle = 0.0f;
                cover = 0;
                b1149 = false;
            }
        }
        aiController->update(elapsed);
    }

    movementFlags &= ~0x40;
    if (isMainAnimationEnded() && m_nextAnimation.anim >= 0) {
        setAnimation2(m_nextAnimation.unknown18, m_nextAnimation.speed, m_nextAnimation.loop,
            m_nextAnimation.blendIn, m_nextAnimation.blendOut, 0);
        m_nextAnimation.unknown18 = -1;
    }
    if (isSubAnimationEnded() && m_nextSubAnimation.anim >= 0) {
        setAnimation2(m_nextSubAnimation.unknown18, m_nextSubAnimation.speed, m_nextSubAnimation.loop,
            m_nextSubAnimation.blendIn, m_nextSubAnimation.blendOut, 0);
        if (m_nextSubAnimation.unknown18 == 91)
            updateSubAnimation();
        m_nextSubAnimation.unknown18 = -1;
    }

    if (!hasFlag(0x800) && isInAVehicle() && !vehicle->unknown79__f98() && !vehicle->unknown80__f98())
        lean(turnLeft ? turnAmount : -turnAmount, pitch);
    if (reinterpret_cast<PhysicMaterialInfo*>(physics->planes)->materialType
        == PhysicAttributes::MATERIAL_TYPE_DEATH_WATER)
        health = 0;

    if (turning && !isDead()
        && !isIncapacitated()) {
        if (isInAVehicle()) {
            resetTurning(false);
        } else if (turnToward(turnDirection, turnSpeed)) {
            setAnimation2(83, 1.0f, false, 6, 125, 0);
            resetTurning(false);
        }
    }

    if (exitingVehicle && !isCurrentMainAnimation(147) && !isCurrentMainAnimation(151)
        && !isCurrentMainAnimation(152) && !isCurrentMainAnimation(160) && !isCurrentMainAnimation(161)) {
        resetCollisions();
        exitingVehicle = false;
    }
    if (state__f62 && !isCurrentMainAnimation(77) && !isCurrentMainAnimation(94)
        && !isCurrentMainAnimation(95) && !isCurrentMainAnimation(147)) {
        state__f62 = 0;
        unknown1160 = 0.0f;
        if (isCurrentPlayer())
            Application::GetInstance()->controls->unlock();
    }

    if (b1149 && !isInAVehicle())
        pollForCover();
    if (isCovered() && coverEntered && coverRequested) {
        if (isBehindCover() || isGoingBehindCover()) {
            updateCoverFacing();
            coverRequested = false;
            lastCombatTime = 0;
            aiming = false;
        }
        if (!isCurrentPlayer() && target) {
            Vector3 position = GetPosition();
            const Vector3& targetPosition = target->GetPosition();
            position.Z += 50.0f;
            const_cast<Vector3&>(targetPosition).Z += 50.0f;
            b2Shape* shape = 0;
            TestRay(position, targetPosition - position, false, false, false, 0, 0, &shape, 0);
            unknown1150 = m_coverShape == shape;
        }
    }

    if (b1637 && hasFlag(1))
        triggerSmallWaterSplash(0.0f);
    else if (!isIncapacitated() && isInWater() && hasFlag(1))
        triggerSmallWaterSplash(-50.0f - mountNode->getAbsolutePosition().Z);
    else
        stopParticlesFX(smallWaterSplash);

    if (isNodeVisible(m_shadow) && isShadowHidden())
        m_shadow->setVisible(false);
    else if (!isNodeVisible(m_shadow) && !isShadowHidden())
        m_shadow->setVisible(true);
    if (m_shadow && isNodeVisible(m_shadow))
        m_shadow->setVisible(gPhonePerf.shadows ? gTweakEnableShadow : false);

    if (b1105 && target && !isDead() && !isKnockedOut())
        onAttacked();
}

bool Character::canMoveInCover(bool left) const
{
    const b2Vec2& position = body->GetPosition();
    b2Segment segment;
    const b2Vec2 normal(coverNormal.X, coverNormal.Y);
    segment.p1 = position;
    const b2Vec2 behind = position - normal;
    const b2Vec2 side(-coverNormal.Y, coverNormal.X);
    const b2Vec2 offset = 1.001f * side;
    if (left) {
        segment.p1 = segment.p1 - side;
        segment.p2 = behind - offset;
    } else {
        segment.p1 = segment.p1 + side;
        segment.p2 = behind + offset;
    }
    float fraction;
    b2Vec2 point;
    const int result = getCoverPoint(m_coverShape, fraction, point, segment, m_crouched, false);
    if (gDebugNPCCover) {
        glitch::video::SColor color(255, 255, 255, 255);
        GS3DStuff::drawShape(m_coverShape, color);
        if (result != -1) {
            color.g = 0;
            color.r = 0;
        }
        GS3DStuff::drawSegment(segment, 400.0f, color);
    }
    return result != -1;
}

void Character::moveOutOfVehicle(bool)
{
    if (doorIndex == 2)
        reparentNodeAndInheritOrientation(getVehicle()->passengerDoor, sceneNode);
    else
        reparentNodeAndInheritOrientation(getVehicle()->driverDoor, sceneNode);
    if ((movementFlags & 0x2000000) && getVehicle())
        getVehicle()->removePassenger(this);
    else
        getVehicle()->setDriver(0);
    setVehicle(0);
    show(true);
    reparentToWorld();
    goToIdle();
    intentions = 0;
    movementFlags &= ~0x10000u;
    resetCollisions();
}
