// Research reconstruction of Miami ManagedBroadPhasePair::GetStaticCollisionNormal.
// vector3d follows WCH core/Vector3.h (altered Irrlicht 1.4.2 excerpt with the
// fork's crossProduct; Irrlicht zlib notice: Copyright (C) 2002-2008 Nikolaus
// Gebhardt, provided 'as-is', altered versions marked as such, notice retained).
namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> operator-(const vector3d<T>& other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d<T> crossProduct(const vector3d<T>& other) const
    {
        return vector3d<T>(-other.Y * Z + other.Z * Y,
                           -other.Z * X + Z * other.X,
                           Y * -other.X + other.Y * X);
    }
    vector3d<T>& normalize();
};
}
}

struct b2Vec2 {
    float x;
    float y;
};

struct GroundHeights {
    unsigned char before0c[12];
    float first;
    float second;
    unsigned char before1c[28 - 20];
    float third;
    float fourth;
};

struct GroundBody {
    unsigned char before90[144];
    GroundHeights* heights;
};

struct GroundPair {
    const b2Vec2* getVertices() const { return vertices; }

    unsigned char before0c[12];
    GroundBody* body;
    unsigned char before58[88 - 16];
    b2Vec2 vertices[12];
    int vertexCount;
};

class ManagedBroadPhasePair {
public:
    glitch::core::vector3d<float> GetStaticCollisionNormal();

private:
    GroundPair* pair;
};

glitch::core::vector3d<float> ManagedBroadPhasePair::GetStaticCollisionNormal()
{
    GroundPair* ground = pair;
    GroundHeights* heights = ground->body->heights;
    const b2Vec2* vertices = ground->getVertices();
    float average;
    if (ground->vertexCount > 3)
        average = (heights->first + heights->second + heights->third + heights->fourth) * 0.25f;
    else
        average = (heights->first + heights->second + heights->third) / 3.0f;
    glitch::core::vector3d<float> a(vertices[0].x * 100.0f, vertices[0].y * 100.0f, heights->first - average);
    glitch::core::vector3d<float> b(vertices[1].x * 100.0f, vertices[1].y * 100.0f, heights->second - average);
    glitch::core::vector3d<float> c(vertices[2].x * 100.0f, vertices[2].y * 100.0f, heights->third - average);
    glitch::core::vector3d<float> normal = (b - a).crossProduct(c - a);
    return normal.normalize();
}
