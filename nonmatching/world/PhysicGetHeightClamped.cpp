// Inactive research source; see PhysicGetHeightClamped.md. Uses the class views of
// src/game/world/PhysicAttributes.cpp plus the members listed in the note.

template <class T> static inline T max_(T a, T b) { return a > b ? a : b; }

// Height of the ground under a position for one slot, clamped to the slot's plane or
// minimum height and to its low sentinel. Returns the stored height when the slot has no
// surface or the heightmap gives no result.
float PhysicAttributes::GetHeight(const vector3df& position, float range, int slot, bool exact)
{
    m_infos[slot].lastPosition = position;
    if (m_infos[slot].position.Z == 999999.0f)
        m_infos[slot].position = position;
    m_infos[slot].active = false;
    const PhysicInfo* current = &m_infos[slot];
    if (current->surface != kNoSurface) {
        s_currentUsed += 4;
        float height = GetHeight(slot, position, true, exact);
        current = &m_infos[slot];
        if (height != 999999.0f) {
            m_infos[slot].position = position;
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
                height = max_(ground, height);
            }
            if (info.maxHeight < height && info.maxHeight + range > info.minHeight)
                m_dirty = true;
            m_infos[slot].position.Z = max_(height, m_infos[slot].lowSentinel);
            current = &m_infos[slot];
        }
    }
    return current->position.Z;
}
