// Research reconstruction of Miami ManagedBroadPhasePair::getGroundHeight:
// barycentric height interpolation over the pair's ground triangle.
namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
};
}
}

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x_, float y_) : x(x_), y(y_) {}
    float x;
    float y;
};

inline b2Vec2 operator+(const b2Vec2& a, const b2Vec2& b) { return b2Vec2(a.x + b.x, a.y + b.y); }

struct GroundHeights {
    unsigned char before0c[12];
    float first;
    float second;
    unsigned char before1c[28 - 20];
    float third;
};

struct GroundBody {
    int unknown0;
    b2Vec2 position;
    unsigned char before90[144 - 12];
    GroundHeights* heights;
};

struct GroundPair {
    const b2Vec2* getVertices() const { return vertices; }
    unsigned char before0c[12];
    GroundBody* body;
    unsigned char before58[88 - 16];
    b2Vec2 vertices[3];
};

class ManagedBroadPhasePair {
public:
    float getGroundHeight(const glitch::core::vector3d<float>& point);

private:
    GroundPair* pair;
};

float ManagedBroadPhasePair::getGroundHeight(const glitch::core::vector3d<float>& point)
{
    GroundPair* ground = pair;
    GroundBody* body = ground->body;
    GroundHeights* heights = body->heights;
    const b2Vec2* vertices = ground->getVertices();
    b2Vec2 a = body->position + vertices[0];
    b2Vec2 b = body->position + vertices[1];
    b2Vec2 c = body->position + vertices[2];
    b2Vec2 edge(b.x - a.x, b.y - a.y);
    float inv = 1.0f / (-(a.y - c.y) * edge.x + edge.y * (a.x - c.x));
    float lambda = ((point.X - c.x) * (c.y - a.y) - (c.x - a.x) * (point.Y - c.y)) * inv;
    float mu = ((point.X - b.x) * (b.y - c.y) - (b.x - c.x) * (point.Y - b.y)) * inv;
    return heights->first + (heights->second - heights->first) * lambda
        - (heights->first - heights->third) * (1.0f - lambda - mu);
}
