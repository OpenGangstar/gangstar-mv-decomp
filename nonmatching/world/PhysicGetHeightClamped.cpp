// Inactive research source (attempt 14); see PhysicGetHeightClamped.md. Uses the class views of
// src/game/world/PhysicAttributes.cpp plus the vector operator listed in the note.

template <class T> static inline const T& max_(const T& a, const T& b) { return a > b ? a : b; }

// Height of the ground under a position for one slot, clamped to the slot's plane or
// minimum height and to its low sentinel. Returns the stored height when the slot has no
// surface or the heightmap gives no result.
float PhysicAttributes::GetHeight(const vector3df& position, float range, int slot, bool exact)
{
    m_infos[slot].lastPosition = position;
    if (m_infos[slot].position.Z == 999999.0f)
        m_infos[slot].position = position;
    m_infos[slot].active = false;
    PhysicInfo* current = &m_infos[slot];
    float height;
    if (current->surface == kNoSurface)
        goto unchanged;
    s_currentUsed += 4;
    height = GetHeight(slot, position, true, exact);
    current = &m_infos[slot];
    if (height == 999999.0f) {
    unchanged:
        return current->position.Z;
    }
    current->position = position;
    const PhysicInfo& info = m_infos[slot];
    if (info.planeNormal != vector3df(0.0f, 0.0f, 0.0f)) {
        float ground;
        if (info.unknown200) {
            ground = info.minHeight;
        } else {
            const float x = position.X * 0.01f;
            const float y = position.Y * 0.01f;
            const vector3df& a = info.planeNormal;
            const vector3df& b = info.vector176;
            const vector3df& c = info.vector188;
            const vector3df ab = b - a;
            const vector3df ca = a - c;
            const float inverse = 1.0f / (ab.X * -ca.Y + ab.Y * ca.X);
            const float u = ((x - c.X) * (c.Y - a.Y) - (c.X - a.X) * (y - c.Y)) * inverse;
            const float v = ((x - b.X) * (b.Y - c.Y) - (b.X - c.X) * (y - b.Y)) * inverse;
            ground = ab.Z * u + a.Z - ca.Z * (1.0f - u - v);
        }
        if (ground > height)
            height = ground;
    }
    if (m_infos[slot].maxHeight < height && m_infos[slot].maxHeight + range > m_infos[slot].minHeight)
        m_dirty = true;
    height = max_(height, m_infos[slot].lowSentinel);
    m_infos[slot].position.Z = height;
    return m_infos[slot].position.Z;
}
