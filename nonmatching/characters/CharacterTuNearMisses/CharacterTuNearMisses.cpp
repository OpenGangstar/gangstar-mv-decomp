// Near misses measured inside src/game/characters/Character.cpp.
// Not a standalone source: apply declarations.patch to Character.cpp, then append this file.
// See README.md for the comparison against retail.

extern "C" float cosf(float);

/// 0x31783c, 1444 bytes. Uses position2d, line3d and ISceneCollisionManager from Character.cpp.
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

static inline glitch::core::vector3d<float> toVector3d(const b2Vec2& v)
{
    return glitch::core::vector3d<float>(v.x, v.y, 0.0f);
}

// Inferred only from the branch estimates that retail's block order needs; retail holds no
// trace of these names. GCC inlines the empty function after it has estimated the branches,
// so a call leaves no code but makes its branch less likely.
template <typename T>
struct CharacterTrace {
    static void event() {}
};
extern template struct CharacterTrace<int>;

static inline void trace(void (*event)())
{
    event();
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

// Inferred from the block frequencies. GCC inlines a member of an extern template after the branch estimates,
// so the tests that lead to the end of the function count as early returns.
template <typename T>
struct CharacterCover {
    // Inferred. The index passed as a plain int gives the comparison with coverDirection the other operand order.
    struct Edge {
        int index;
    };

    // Inferred. With the corners as references GCC splits them into scalars after this function is inlined,
    // which gives the operand order of the sums.
    static void setEdge(Character* self, b2Shape* shape, const b2Vec2& first, const b2Vec2& second)
    {
        b2Vec2 side;
        side = second - first;
        const b2Vec2 half(0.5f * side.x, 0.5f * side.y);
        const b2Vec2 outward(-half.y, half.x);
        const b2Vec2 middle(half.x + first.x, half.y + first.y);
        self->coverEdge = outward + middle;
        const b2XForm& transform = shape->m_body->m_xf;
        const b2Vec2 edge = self->coverEdge;
        self->coverEdge = b2Vec2(edge.x * transform.R.col1.x + edge.y * transform.R.col2.x,
                        edge.x * transform.R.col1.y + edge.y * transform.R.col2.y)
            + transform.position;
    }

    static void applyCover(Character* self, b2Shape* bestShape, float pointX, float pointY, float pointZ, float normalX, float normalY, Edge edge)
    {
        self->coverDestination = glitch::core::vector3d<float>(pointX, pointY, pointZ)
            + glitch::core::vector3d<float>(normalX, normalY, 0.0f) * 30.0f;
        if (bestShape->m_type == 0) {
            if (self->coverEntered && self->coverDirection != -2) {
                self->unknown1036.X = normalX;
                self->unknown1036.Y = normalY;
                self->coverAngle = 0.7f;
                self->coverMovingLeft = true;
                self->coverMovingRight = false;
            }
            if (self->coverEntered && self->coverAnimation > 1
                && self->coverAngle >= self->unknown1036.X * self->coverNormal.X + self->unknown1036.Y * self->coverNormal.Y
                        + self->unknown1036.Z * self->coverNormal.Z) {
                self->coverAnimation = 0;
                self->unknown1036.X = normalX;
                self->unknown1036.Y = normalY;
                self->coverAngle = 0.0f;
                self->coverMovingRight = !self->coverMovingRight;
            }
        } else if (bestShape->m_type == 1) {
            if (self->coverDirection != edge.index) {
                const b2PolygonShape* polygon = static_cast<const b2PolygonShape*>(bestShape);
                const b2Vec2 first = polygon->m_vertices[edge.index];
                const b2Vec2 second = polygon->m_vertices[(edge.index + 1) % polygon->m_vertexCount];
                setEdge(self, bestShape, first, second);
                if (self->coverEntered && (self->coverDirection != -2 || self->coverMovingRight)) {
                    self->coverMovingLeft = false;
                    self->coverMovingRight = false;
                    self->coverAnimation = 0;
                }
            }
        }
        self->coverRequested = true;
        self->coverDirection = edge.index;
    }
};
extern template struct CharacterCover<int>;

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
        if ((gDebugPlayerCover && isCurrentPlayer()) || (gDebugNPCCover && !isCurrentPlayer()))
            GS3DStuff::drawAABB(aabb, SColor(255, 147, 20, 255));

        b2Shape* shapes[100];
        const int count = body->m_world->Query(aabb, shapes, 100);
        b2Vec2 bestEdge;
        b2Vec2 bestNormal;
        float bestDistance = -1.0f;
        b2Shape* bestShape = 0;
        glitch::core::vector3d<float> bestPoint(0.0f, 0.0f, 0.0f);
        int state = 0;
        int bestIndex;
        if (count > 1) {
            for (int i = 0; i < count; ++i) {
                b2Shape* shape = shapes[i];
                if (body != shape->m_body) {
                    if (shape->m_isSensor) {
                        trace(CharacterTrace<int>::event); // Inferred.
                        continue;
                    }
                    Box2DUserInfo* info = static_cast<Box2DUserInfo*>(shape->m_body->GetUserData());
                    if (!info)
                        continue;
                    if (isCovered() || !info->active) {
                        LevelObject* owner = info->m_owner;
                        const float height = owner ? owner->GetPosition().Z : info->bottom;
                        {
                            bool usable = false;
                            bool near;
                            if (GetPosition().Z > height + 50.0f)
                                near = false;
                            else if (GetPosition().Z < height - 50.0f)
                                near = false;
                            else
                                near = true;
                            if (near)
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
                                            if (blockerInfo && blockerInfo->m_owner) {
                                                if (!GameObjectManager::isCharacter(blockerInfo->m_owner))
                                                    continue;
                                            }
                                        }
                                    }

                                    const float distance = (point - GetPosition()).getLengthSQ();
                                    if (bestDistance < 0.0f || bestDistance > distance) {
                                        bestShape = shape;
                                        bestDistance = distance;
                                        bestEdge = segment.p2;
                                        bestNormal = normal;
                                        bestPoint = point;
                                        bestIndex = index;
                                    }
                                    if ((gDebugPlayerCover && isCurrentPlayer()) || (gDebugNPCCover && !isCurrentPlayer())) {
                                        GS3DStuff::drawShape(shape, SColor(255, 255, 255, 255));
                                        GS3DStuff::drawSegment(segment, 400.0f, SColor(255, 255, 255, 255));
                                        GS3DStuff::drawPoint(point, 400.0f, 5.0f, SColor(255, 255, 255, 255));
                                        const glitch::core::vector3d<float> end = point + toVector3d(normal) * 100.0f;
                                        GS3DStuff::drawLine(point, end, 400.0f, SColor(255, 255, 255, 255));
                                    }
                                }
                            }
                        }
                    } else {
                        trace(CharacterTrace<int>::event); // Inferred.
                    }
                }
            }
            if (bestShape) {
                coverShape = bestShape;
                coverEdge = bestEdge;
                const float normalX = bestNormal.x;
                const float normalY = bestNormal.y;
                coverNormal.set(normalX, normalY, 0.0f);
                const float pointX = bestPoint.X;
                CharacterCover<int>::Edge edge;
                edge.index = bestIndex;
                CharacterCover<int>::applyCover(this, bestShape, pointX, bestPoint.Y, bestPoint.Z, normalX, normalY, edge);
                state = 2;
            } else {
                trace(CharacterTrace<int>::event); // Inferred.
            }
        }
        if (state == 0)
            resetCover();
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
