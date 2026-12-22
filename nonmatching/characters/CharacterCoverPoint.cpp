// Reconstructed from Miami retail assembly (no WCH counterpart).
// Character::getCoverPoint casts a cover-probe segment against one Box2D
// shape. When findEnd is false, the segment end becomes the shape's
// world position. When extend is true, the start moves past the end
// (start = start + 2 * (end - start)). Returns -1 for a missing shape,
// an unsupported type, or a miss, and -2 when a circle is hit. Polygons
// return the result of GS3DStuff::TestSegment.

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x_, float y_) : x(x_), y(y_) {}

    void operator+=(const b2Vec2& v)
    {
        x += v.x;
        y += v.y;
    }

    float x;
    float y;
};

struct b2Mat22 {
    b2Vec2 col1;
    b2Vec2 col2;
};

struct b2XForm {
    b2Vec2 position;
    b2Mat22 R;
};

struct b2Segment {
    b2Vec2 p1;
    b2Vec2 p2;
};

struct b2Body {
    void* unknown00;
    b2XForm xf;                             // +4
};

class b2Shape {
public:
    virtual void unknownSlot0();
    virtual int TestSegment(const b2XForm& xf, float* lambda, b2Vec2* normal,
                            const b2Segment& segment, float maxLambda) const;  // +4

    int type;                               // +4: 0 circle, 1 polygon
    void* unknown08;
    b2Body* body;                           // +12
};

class b2CircleShape : public b2Shape {
public:
    unsigned char unknown10[48 - 16];
    b2Vec2 localPosition;                   // +48
};

class b2PolygonShape : public b2Shape {
};

class GS3DStuff {
public:
    static int TestSegment(const b2PolygonShape& shape, const b2XForm& xf,
                           float* lambda, b2Vec2* normal,
                           const b2Segment& segment, float maxLambda);
};

class Character {
public:
    static int getCoverPoint(b2Shape* shape, float& lambda, b2Vec2& normal,
                             b2Segment& segment, bool keepEnd, bool extend);
};

inline b2Vec2 operator+(const b2Vec2& a, const b2Vec2& b)
{
    b2Vec2 v(a.x + b.x, a.y + b.y);
    return v;
}

inline b2Vec2 operator-(const b2Vec2& a, const b2Vec2& b)
{
    b2Vec2 v(a.x - b.x, a.y - b.y);
    return v;
}

inline b2Vec2 operator*(float s, const b2Vec2& a)
{
    b2Vec2 v(s * a.x, s * a.y);
    return v;
}

inline b2Vec2 b2Mul(const b2Mat22& A, const b2Vec2& v)
{
    b2Vec2 u(A.col1.x * v.x + A.col2.x * v.y, A.col1.y * v.x + A.col2.y * v.y);
    return u;
}

inline b2Vec2 b2Mul(const b2XForm& T, const b2Vec2& v)
{
    return b2Mul(T.R, v) + T.position;
}

int Character::getCoverPoint(b2Shape* shape, float& lambda, b2Vec2& normal,
                             b2Segment& segment, bool keepEnd, bool extend)
{
    if (!shape)
        return -1;

    switch (shape->type) {
    case 0:
        if (!keepEnd) {
            const b2XForm& xf = shape->body->xf;
            b2Vec2 end = b2Mul(xf.R, ((b2CircleShape*)shape)->localPosition);
            end += xf.position;
            segment.p2 = end;
        }
        if (extend) {
            b2Vec2 offset = 2.0f * (segment.p2 - segment.p1);
            offset += segment.p1;
            segment.p1 = offset;
        }
        if (shape->TestSegment(shape->body->xf, &lambda, &normal, segment, 1.0f) == 0)
            return -1;
        return -2;
    case 1:
        if (!keepEnd)
            segment.p2 = shape->body->xf.position;
        if (extend)
            segment.p1 = 2.0f * (segment.p2 - segment.p1) + segment.p1;
        return GS3DStuff::TestSegment(*(b2PolygonShape*)shape, shape->body->xf,
                                      &lambda, &normal, segment, 1.0f);
    }
    return -1;
}
