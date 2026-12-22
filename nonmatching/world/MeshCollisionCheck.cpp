// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/MeshCollision.cpp, MeshCollision.h, core/Vector3.h and
// core/Geometry.h (altered Irrlicht 1.4.2 excerpts; Irrlicht zlib notice:
// Copyright (C) 2002-2008 Nikolaus Gebhardt, provided 'as-is', altered
// versions marked as such, notice retained). See ../world/WCH-LICENSE.txt.
// Miami uses the glitch namespace for the Irrlicht-derived engine.
namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d<T> operator-(const vector3d<T>& other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
};
template<class T> class line3d {
public:
    vector3d<T> start, end;
};
template<class T> class triangle3d {
public:
    vector3d<T> pointA, pointB, pointC;
    bool getIntersectionWithLine(const vector3d<T>&, const vector3d<T>&,
        vector3d<T>&) const __attribute__((weak));
};
}
namespace scene {
class IMesh;
class ISceneNode;
}
}

class MeshCollision {
public:
    bool checkCollision(const glitch::core::triangle3d<float>&, const glitch::core::line3d<float>&) const;

private:
    const glitch::scene::ISceneNode* node;
    const glitch::scene::IMesh* mesh;
    mutable float lowerX, upperX, lowerY, upperY, lowerZ, upperZ;
    mutable float lengthSquared;
    mutable glitch::core::vector3d<float> rayDirection;
};

bool MeshCollision::checkCollision(const glitch::core::triangle3d<float>& triangle,
    const glitch::core::line3d<float>& line) const
{
    if (lowerX > triangle.pointA.X && lowerX > triangle.pointB.X && lowerX > triangle.pointC.X) return false;
    if (upperX < triangle.pointA.X && upperX < triangle.pointB.X && upperX < triangle.pointC.X) return false;
    if (lowerY > triangle.pointA.Y && lowerY > triangle.pointB.Y && lowerY > triangle.pointC.Y) return false;
    if (upperY < triangle.pointA.Y && upperY < triangle.pointB.Y && upperY < triangle.pointC.Y) return false;
    if (lowerZ > triangle.pointA.Z && lowerZ > triangle.pointB.Z && lowerZ > triangle.pointC.Z) return false;
    if (upperZ < triangle.pointA.Z && upperZ < triangle.pointB.Z && upperZ < triangle.pointC.Z) return false;
    glitch::core::vector3d<float> intersection;
    bool result = false;
    if (triangle.getIntersectionWithLine(line.start, rayDirection, intersection))
        result = intersection.getDistanceFromSQ(line.start) < lengthSquared
            && intersection.getDistanceFromSQ(line.end) < lengthSquared;
    return result;
}
