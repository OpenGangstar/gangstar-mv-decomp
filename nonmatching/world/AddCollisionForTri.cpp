// Inactive research source; see AddCollisionForTri.md. Uses the class views of
// src/game/world/PhysicAttributes.cpp plus the members listed in the note.

static inline bool isFlat(const vector3df& normal)
{
    return normal.Z <= -0.173648223f || !(normal.Z >= 0.173648223f);
}

static inline bool isTriangleVertex(unsigned short vertex, unsigned short a, unsigned short b,
                                    unsigned short c)
{
    return vertex == a || vertex == b || vertex == c;
}

// Creates the wall collision of a triangle that shares an edge with the cliff triangle
// (a, b, c), unless its third vertex lies on the side the cliff normal points to, it is
// too small or it is too flat.
void PhysicAttributes::AddCollisionForTri(unsigned short region, unsigned short surface,
                                          vector3df normal, unsigned short a, unsigned short b,
                                          unsigned short c)
{
    if (surface == kNoSurface || region == MATERIAL_TYPE_CLIFF)
        return;
    const unsigned short i0 = s_heightmapIndex[region][surface];
    const unsigned short i1 = s_heightmapIndex[region][surface + 1];
    const unsigned short i2 = s_heightmapIndex[region][surface + 2];
    const vector3df p0 = GetHeightmapPosition(region, surface);
    const vector3df p1 = GetHeightmapPosition(region, surface + 1);
    const vector3df p2 = GetHeightmapPosition(region, surface + 2);
    if (isTriangleVertex(i0, a, b, c) && isTriangleVertex(i1, a, b, c)) {
        if ((p2 - p0).dotProduct(normal) >= 0.0f)
            return;
        if (isTriangleVertex(i2, a, b, c)) {
            if ((p1 - p2).dotProduct(normal) >= 0.0f)
                return;
            if (isTriangleVertex(i1, a, b, c) && isTriangleVertex(i2, a, b, c)) {
                if ((p0 - p1).dotProduct(normal) >= 0.0f)
                    return;
            }
        }
    }
    const vector3df edge1 = p1 - p0;
    const vector3df edge2 = p2 - p0;
    vector3df wall = edge1.crossProduct(edge2);
    if (!(wall.getLengthSQ() * 0.5f > 100000000.0f))
        return;
    const vector3df offset(0.0f, 0.0f, 0.0f);
    wall.normalize();
    if (!isFlat(wall))
        CCustomBatchGridSceneNode::CreateCollisions(
            p0, p1, p2, true, reinterpret_cast<void*>(-1),
            reinterpret_cast<std::vector<b2Body*, GameAllocator<b2Body*> >*>(&m_cell), offset, -1,
            false);
}
