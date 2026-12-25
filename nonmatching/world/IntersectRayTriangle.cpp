// Inactive form of intersectRayTriangle (0x2a8dc8, 1020 bytes). It belongs into PhysicAttributes.cpp directly before
// PhysicAttributes::IntersectRayTriangle and uses the vector3df of that unit. 6 bytes differ. See IntersectRayTriangle.md.

#define EPSILON 0.000001f

bool intersectRayTriangle(const vector3df& orig, const vector3df& dir, const vector3df* vert,
    float& t, vector3df& out)
{
    const vector3df v0 = vert[0];
    const vector3df v1 = vert[1];
    const vector3df v2 = vert[2];
    vector3df edge1 = v1 - v0;
    vector3df edge2 = v2 - v0;
    vector3df pvec = edge2.crossProduct(dir);
    float det = edge1.dotProduct(pvec);
    vector3df tvec, qvec;
    float u, v;

    if (det > EPSILON) {
        tvec = orig - v0;
        u = tvec.dotProduct(pvec);
        if (u < 0.0f || u > det) return false;
        qvec = edge1.crossProduct(tvec);
        v = dir.dotProduct(qvec);
        if (v < 0.0f || u + v > det) return false;
    } else if (det < -EPSILON) {
        tvec = orig - v0;
        u = tvec.dotProduct(pvec);
        if (u > 0.0f || u < det) return false;
        qvec = edge1.crossProduct(tvec);
        v = dir.dotProduct(qvec);
        if (v > 0.0f || u + v < det) return false;
    } else {
        return false;
    }

    float inv_det = 1.0f / det;
    t = edge2.dotProduct(qvec) * inv_det;
    out = orig + dir * t;
    return true;
}
