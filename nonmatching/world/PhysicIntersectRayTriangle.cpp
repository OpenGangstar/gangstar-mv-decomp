// Inactive research source; no credit. See PhysicIntersectRayTriangle.md.
// Uses the class views of src/game/world/PhysicAttributes.cpp.

// Two-sided Moller-Trumbore test with a deferred division. Hits outside 0..1 are rejected;
// the hit point is optional.
bool PhysicAttributes::IntersectRayTriangle(const vector3df& origin, const vector3df& direction,
                                            const vector3df& v0, const vector3df& v1,
                                            const vector3df& v2, float* t, vector3df* point)
{
    const float epsilon = 0.000001f;
    const vector3df edge1 = v1 - v0;
    const vector3df edge2 = v2 - v0;
    const vector3df p = edge2.crossProduct(direction);
    const float determinant = edge1.dotProduct(p);
    vector3df q;
    if (determinant > epsilon) {
        const vector3df offset(origin.X - v0.X, origin.Y - v0.Y, origin.Z - v0.Z);
        const float u = offset.dotProduct(p);
        if (u < 0.0f || __builtin_expect(u > determinant, 1))
            return false;
        q = edge1.crossProduct(offset);
        const float v = direction.dotProduct(q);
        if (v < 0.0f || u + v > determinant)
            return false;
    } else if (determinant < -epsilon) {
        const vector3df offset(origin.X - v0.X, origin.Y - v0.Y, origin.Z - v0.Z);
        const float u = offset.dotProduct(p);
        if (u > 0.0f || __builtin_expect(u < determinant, 0))
            return false;
        q = edge1.crossProduct(offset);
        const float v = direction.dotProduct(q);
        if (v > 0.0f || u + v < determinant)
            return false;
    } else {
        return false;
    }
    const float distance = edge2.dotProduct(q) * (1.0f / determinant);
    if (distance < 0.0f || distance > 1.0f)
        return false;
    *t = distance;
    if (point)
        *point = origin + direction * distance;
    return true;
}
