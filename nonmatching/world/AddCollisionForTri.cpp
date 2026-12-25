// Inactive research source (attempt 11); no credit. See AddCollisionForTri.md. Uses the class
// views of src/game/world/PhysicAttributes.cpp plus CCustomBatchGridSceneNode::CreateCollisions.

// Whether a triangle with this normal is too flat for a wall.
static inline bool isFlat(vector3df normal)
{
    normal.normalize();
    return normal.Z <= -0.173648223f || !(normal.Z >= 0.173648223f);
}

// Whether a neighbouring triangle exists and is not part of a cliff itself.
static inline bool isWallCandidate(unsigned short region, unsigned short surface)
{
    if (surface == kNoSurface)
        return false;
    return region != PhysicAttributes::MATERIAL_TYPE_CLIFF;
}

// Creates the wall collision of a triangle that shares an edge with the cliff triangle
// (a, b, c), unless its third vertex lies on the side the cliff normal points to, it is
// too small or it is too flat.
void PhysicAttributes::AddCollisionForTri(unsigned short region, unsigned short surface,
                                          vector3df normal, unsigned short a, unsigned short b,
                                          unsigned short c)
{
    if (!isWallCandidate(region, surface))
        return;
    const unsigned short i0 = s_heightmapIndex[region][surface];
    const unsigned short i1 = s_heightmapIndex[region][surface + 1];
    const unsigned short i2 = s_heightmapIndex[region][surface + 2];
    const vector3df p0 = GetHeightmapPosition(region, surface);
    const vector3df p1 = GetHeightmapPosition(region, surface + 1);
    const vector3df p2 = GetHeightmapPosition(region, surface + 2);
    if ((i0 == a || i0 == b || i0 == c)
        && (i1 == a || i1 == b || i1 == c)) {
        if ((p2 - p0).dotProduct(normal) >= 0.0f)
            return;
        if (i2 == a || i2 == b || i2 == c) {
            if ((p1 - p2).dotProduct(normal) >= 0.0f)
                return;
            if ((i1 == a || i1 == b || i1 == c)
                && (i2 == a || i2 == b || i2 == c)) {
                if ((p0 - p1).dotProduct(normal) >= 0.0f)
                    return;
            }
        }
    }
    const vector3df edge1 = p1 - p0;
    const vector3df edge2 = p2 - p0;
    const vector3df offset(0.0f, 0.0f, 0.0f);
    const vector3df wall = edge1.crossProduct(edge2);
    if (!(wall.getLengthSQ() * 0.5f > 100000000.0f))
        return;
    if (!isFlat(wall))
        CCustomBatchGridSceneNode::CreateCollisions(
            p0, p1, p2, true, reinterpret_cast<void*>(-1),
            reinterpret_cast<std::vector<b2Body*, GameAllocator<b2Body*> >*>(&m_dynamicBodies), offset, -1,
            false);
}
