// Reconstructed from Miami retail assembly.
// Moller-Trumbore ray/triangle test (two-sided, division deferred): returns
// the ray parameter and the intersection point.

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d<T> operator*(T scalar) const { return vector3d<T>(X * scalar, Y * scalar, Z * scalar); }
    vector3d<T> operator+(const vector3d<T>& other) const { return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d<T> operator-(const vector3d<T>& other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    // Signed products plus adds, as established for the West Coast Hustle fork.
    vector3d<T> crossProduct(const vector3d<T>& other) const
    {
        return vector3d<T>(-other.Y * Z + other.Z * Y,
                           -other.Z * X + Z * other.X,
                           Y * -other.X + other.Y * X);
    }
    T dotProduct(const vector3d<T>& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
};
}
}
typedef glitch::core::vector3d<float> vector3df;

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
        if (u < 0.0f || __builtin_expect(u > det, 1)) return false;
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
