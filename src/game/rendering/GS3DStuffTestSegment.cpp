// Reconstructed from Miami retail assembly.
//
// GS3DStuff::TestSegment is the Box2D 2.0 b2PolygonShape::TestSegment
// clipping loop (Box2D, Copyright (c) 2006-2007 Erin Catto, zlib licence),
// taken out of the shape and returning the index of the entering edge (-1 for
// no hit) instead of a bool. Retail forms the second local point with the
// matrix column as the first b2Dot operand.

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    float x, y;
};

inline b2Vec2 operator-(const b2Vec2& a, const b2Vec2& b) { return b2Vec2(a.x - b.x, a.y - b.y); }
inline float b2Dot(const b2Vec2& a, const b2Vec2& b) { return a.x * b.x + a.y * b.y; }

struct b2Mat22 {
    b2Vec2 col1, col2;
};

struct b2XForm {
    b2Vec2 position;
    b2Mat22 R;
};

inline b2Vec2 b2Mul(const b2Mat22& A, const b2Vec2& v)
{
    return b2Vec2(A.col1.x * v.x + A.col2.x * v.y, A.col1.y * v.x + A.col2.y * v.y);
}

inline b2Vec2 b2MulT(const b2Mat22& A, const b2Vec2& v)
{
    return b2Vec2(b2Dot(v, A.col1), b2Dot(v, A.col2));
}

struct b2Segment {
    b2Vec2 p1, p2;
};

// Miami polygon view: four vertices at +88, their normals at +120 and the
// vertex count at +184.
class b2PolygonShape {
public:
    unsigned char unknown0[88];
    b2Vec2 m_vertices[4];
    b2Vec2 m_normals[4];
    unsigned char unknown152[32];
    int m_vertexCount;
};

class GS3DStuff {
public:
    static int TestSegment(const b2PolygonShape& shape, const b2XForm& xf, float* lambda,
                           b2Vec2* normal, const b2Segment& segment, float maxLambda);
};

int GS3DStuff::TestSegment(const b2PolygonShape& shape, const b2XForm& xf, float* lambda,
                           b2Vec2* normal, const b2Segment& segment, float maxLambda)
{
    float lower = 0.0f, upper = maxLambda;

    b2Vec2 p1 = b2MulT(xf.R, segment.p1 - xf.position);
    b2Vec2 v2 = segment.p2 - xf.position;
    b2Vec2 p2(b2Dot(xf.R.col1, v2), b2Dot(xf.R.col2, v2));
    b2Vec2 d = p2 - p1;
    int index = -1;

    for (int i = 0; i < shape.m_vertexCount; ++i) {
        float numerator = b2Dot(shape.m_normals[i], shape.m_vertices[i] - p1);
        float denominator = b2Dot(shape.m_normals[i], d);

        if (denominator < 0.0f && numerator < lower * denominator) {
            lower = numerator / denominator;
            index = i;
        } else if (denominator > 0.0f && numerator < upper * denominator) {
            upper = numerator / denominator;
        }

        if (upper < lower)
            return -1;
    }

    if (index >= 0) {
        *lambda = lower;
        *normal = b2Mul(xf.R, shape.m_normals[index]);
        return index;
    }

    return -1;
}
