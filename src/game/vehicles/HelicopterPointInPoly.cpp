// Research reconstruction of Miami Helicopter::isPointInB2Poly. WCH has no
// Helicopter class; Box2D's b2Vec2 layout is used.
struct b2Vec2 {
    float x;
    float y;
};

class Helicopter {
public:
    bool isPointInB2Poly(const b2Vec2* vertices, int count, const b2Vec2& point);
};

bool Helicopter::isPointInB2Poly(const b2Vec2* vertices, int count, const b2Vec2& point)
{
    b2Vec2 first = vertices[0];
    b2Vec2 second = vertices[1];
    b2Vec2 third = vertices[2];
    for (int i = 0; i < count; ++i) {
        float pointSide = point.y - first.y
            - (point.x - first.x) * (second.y - first.y) / (second.x - first.x);
        if (pointSide == 0.0f)
            continue;
        float vertexSide = third.y - first.y
            - (third.x - first.x) * (second.y - first.y) / (second.x - first.x);
        if (vertexSide < 0.0f && pointSide > 0.0f)
            return false;
        if (vertexSide > 0.0f && pointSide < 0.0f)
            return false;
    }
    return true;
}
