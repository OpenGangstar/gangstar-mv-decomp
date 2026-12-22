// Research reconstruction of Miami CollisionMesh::intersectRayTriangle: the
// two-sided Moller-Trumbore ray/triangle test (division deferred) over an
// indexed triangle. vector3d follows WCH core/Vector3.h (altered Irrlicht
// 1.4.2 excerpt with the fork's crossProduct; Irrlicht zlib notice: Copyright
// (C) 2002-2008 Nikolaus Gebhardt, provided 'as-is', altered versions marked
// as such, notice retained).
namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d<T> operator*(T scalar) const { return vector3d<T>(X * scalar, Y * scalar, Z * scalar); }
    vector3d<T> operator+(const vector3d<T>& other) const { return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d<T> operator-(const vector3d<T>& other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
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

class CollisionMesh {
public:
    struct Triangle {
        unsigned int indices[3];
    };

    bool intersectRayTriangle(const vector3df& orig, const vector3df& dir, unsigned int triangle,
        float& t, vector3df& out) const;

private:
    unsigned char before0c[0x0c];
    vector3df* vertices;
    unsigned char before18[0x18 - 0x10];
    Triangle* triangles;
};

bool CollisionMesh::intersectRayTriangle(const vector3df& orig, const vector3df& dir, unsigned int triangle,
    float& t, vector3df& out) const
{
    Triangle tri = triangles[triangle];
    vector3df v0 = vertices[tri.indices[0]];
    vector3df v1 = vertices[tri.indices[1]];
    vector3df v2 = vertices[tri.indices[2]];
    vector3df edge1 = v1 - v0;
    vector3df edge2 = v2 - v0;
    vector3df pvec = edge2.crossProduct(dir);
    float det = edge1.dotProduct(pvec);
    vector3df qvec;
    float u, v;

    if (det > EPSILON) {
        vector3df tvec = orig - v0;
        u = tvec.dotProduct(pvec);
        if (u < 0.0f || u > det) return false;
        qvec = edge1.crossProduct(tvec);
        v = dir.dotProduct(qvec);
        if (v < 0.0f || u + v > det) return false;
    } else if (det < -EPSILON) {
        vector3df tvec = orig - v0;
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
