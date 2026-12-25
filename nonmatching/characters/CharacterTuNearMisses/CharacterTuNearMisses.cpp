// Near misses measured inside src/game/characters/Character.cpp.
// Not a standalone source: apply declarations.patch to Character.cpp, then append this file.
// See README.md for the comparison against retail.

extern "C" float cosf(float);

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

/// 0x31783c, 1444 bytes. Uses position2d, line3d and ISceneCollisionManager from Character.cpp.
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

inline bool Character::canUseAsCover(const Box2DUserInfo* info, LevelObject* owner) const
{
    Application::GetInstance();
    boost::intrusive_ptr<BatchMesh> mesh(GS3DStuff::s_batchMesh);
    const SSegmentExt* segment = mesh->getSegment(info->segmentIndex);
    if (segment && (segment->getType() == 5 || segment->getType() == 4))
        return true;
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

// Inferred from the block frequencies; retail has no symbol for this helper.
static inline Box2DUserInfo* getShapeInfo(b2Shape* shape)
{
    if (shape->m_isSensor)
        return 0;
    return static_cast<Box2DUserInfo*>(shape->m_body->GetUserData());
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
                if (body != shape->m_body) {
                    Box2DUserInfo* info = getShapeInfo(shape);
                    if (!info)
                        continue;
                    if (isCovered() || !info->active) {
                        LevelObject* owner = info->m_owner;
                        const float height = owner ? owner->GetPosition().Z : info->bottom;
                        {
                            bool usable = false;
                            if (!(GetPosition().Z > height + 50.0f || GetPosition().Z < height - 50.0f))
                                usable = canUseAsCover(info, owner);
                            if (usable) {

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
                                if (index != -1) {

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
                                    if (bestDistance < 0.0f || bestDistance > distance) {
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
                        }
                    }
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
