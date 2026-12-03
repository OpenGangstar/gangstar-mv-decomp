// Adapted from matched WCH MeshCollision.cpp:18 at
// 69988911f45f44aa0abe5305ed57be7161e1d984.
// Reference notice: src/game/world/WCH-LICENSE.txt.
// Isolated declarations describe the measured storage and reference arguments.
namespace glitch {
namespace scene {
class IMesh;
class ISceneNode;
}
namespace core {
template<class T> struct vector3d {
    T X;
    T Y;
    T Z;
};

template<class T> struct line3d {
    vector3d<T> start;
    vector3d<T> end;
};

template<class T> struct triangle3d {
    vector3d<T> pointA;
    vector3d<T> pointB;
    vector3d<T> pointC;

    bool getIntersectionWithLine(const vector3d<T>& start, const vector3d<T>& direction,
                                 vector3d<T>& intersection) const;
};
}
}

class MeshCollision {
public:
    bool checkCollision(const glitch::core::triangle3d<float>& triangle,
                        const glitch::core::line3d<float>& line) const;

private:
    const glitch::scene::ISceneNode* node;
    const glitch::scene::IMesh* mesh;
    float lowerX;
    float upperX;
    float lowerY;
    float upperY;
    float lowerZ;
    float upperZ;
    float lengthSquared;
    glitch::core::vector3d<float> rayDirection;
};

bool MeshCollision::checkCollision(const glitch::core::triangle3d<float>& triangle,
                                   const glitch::core::line3d<float>& line) const
{
    if (lowerX > triangle.pointA.X && lowerX > triangle.pointB.X && lowerX > triangle.pointC.X)
        return false;
    if (triangle.pointA.X > upperX && upperX < triangle.pointB.X && upperX < triangle.pointC.X)
        return false;
    if (lowerY > triangle.pointA.Y && lowerY > triangle.pointB.Y && lowerY > triangle.pointC.Y)
        return false;
    if (triangle.pointA.Y > upperY && upperY < triangle.pointB.Y && upperY < triangle.pointC.Y)
        return false;
    if (lowerZ > triangle.pointA.Z && lowerZ > triangle.pointB.Z && lowerZ > triangle.pointC.Z)
        return false;
    if (triangle.pointA.Z > upperZ && upperZ < triangle.pointB.Z && upperZ < triangle.pointC.Z)
        return false;

    glitch::core::vector3d<float> intersection = {0.0f, 0.0f, 0.0f};
    if (triangle.getIntersectionWithLine(line.start, rayDirection, intersection)) {
        const float startX = intersection.X - line.start.X;
        const float startY = intersection.Y - line.start.Y;
        const float startZ = intersection.Z - line.start.Z;
        const float fromStart = startX * startX + startY * startY + startZ * startZ;
        if (lengthSquared > fromStart) {
            const float endZ = intersection.Z - line.end.Z;
            const float endY = intersection.Y - line.end.Y;
            const float endX = intersection.X - line.end.X;
            const float fromEnd = endX * endX + endY * endY + endZ * endZ;
            return lengthSquared > fromEnd;
        }
    }
    return false;
}
