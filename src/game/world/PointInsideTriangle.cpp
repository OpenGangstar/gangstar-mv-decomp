// Research reconstruction of Miami IsPointInsideTriangle (barycentric test).
// Vector helpers follow WCH core/Vector3.h (altered Irrlicht 1.4.2 excerpt;
// Irrlicht zlib notice: Copyright (C) 2002-2008 Nikolaus Gebhardt, provided
// 'as-is', altered versions marked as such, notice retained).
namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> operator-(const vector3d<T>& other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
    T dotProduct(const vector3d<T>& other) const
    {
        return X * other.X + Y * other.Y + Z * other.Z;
    }
};
}
}

bool IsPointInsideTriangle(const glitch::core::vector3d<float>& point,
    const glitch::core::vector3d<float>& a, const glitch::core::vector3d<float>& b,
    const glitch::core::vector3d<float>& c)
{
    glitch::core::vector3d<float> v0 = c - a;
    glitch::core::vector3d<float> v1 = b - a;
    glitch::core::vector3d<float> v2 = point - a;
    float dot00 = v0.dotProduct(v0);
    float dot01 = v0.dotProduct(v1);
    float dot02 = v0.dotProduct(v2);
    float dot11 = v1.dotProduct(v1);
    float dot12 = v1.dotProduct(v2);
    float invDenom = 1.0f / (dot00 * dot11 - dot01 * dot01);
    float u = (dot11 * dot02 - dot01 * dot12) * invDenom;
    float v = (dot00 * dot12 - dot01 * dot02) * invDenom;
    return (u > 0.0f) && (v > 0.0f) && (u + v < 1.0f);
}
