// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp (Vehicle::getCollisionRect).
// See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Box2D 2.0 transform and polygon layout follow the
// Miami retail loads (body xf at +0x04, shape list at +0x64, polygon
// vertices at +0x58).

namespace glitch { namespace core {
template<class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    vector3d<T> operator*(T scalar) const { return vector3d<T>(X * scalar, Y * scalar, Z * scalar); }
    vector3d<T>& operator+=(const vector3d<T>& other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    vector3d<T>& operator-=(const vector3d<T>& other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }

    T X;
    T Y;
    T Z;
};
} }

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x_, float y_) : x(x_), y(y_) {}
    float x;
    float y;
};

inline b2Vec2 operator+(const b2Vec2& a, const b2Vec2& b)
{
    return b2Vec2(a.x + b.x, a.y + b.y);
}

inline b2Vec2 operator*(float s, const b2Vec2& a)
{
    return b2Vec2(s * a.x, s * a.y);
}

struct b2Mat22 {
    b2Vec2 col1;
    b2Vec2 col2;
};

struct b2XForm {
    b2Vec2 position;
    b2Mat22 R;
};

inline b2Vec2 b2Mul(const b2Mat22& A, const b2Vec2& v)
{
    return b2Vec2(v.x * A.col1.x + v.y * A.col2.x, v.x * A.col1.y + v.y * A.col2.y);
}

inline b2Vec2 b2Mul(const b2XForm& T, const b2Vec2& v)
{
    return T.position + b2Mul(T.R, v);
}

struct b2Shape {
    unsigned char unknown0[8];
    b2Shape* next;               // +0x08
};

struct b2PolygonShape : b2Shape {
    unsigned char unknown0c[0x58 - 0x0c];
    b2Vec2 vertices[8];          // +0x58
};

class b2Body {
public:
    const b2XForm& GetXForm() const { return xf; }

    unsigned char unknown0[4];
    b2XForm xf;                  // +0x04
    unsigned char unknown1c[0x64 - 0x1c];
    b2Shape* shapeList;          // +0x64
};

class LevelObject {
public:
    bool isEnabled() const;
    glitch::core::vector3d<float> GetRight() const;
    glitch::core::vector3d<float> GetFront() const;
};

class Vehicle : public LevelObject {
public:
    void getCollisionRect(glitch::core::vector3d<float>* corners, float margin);

private:
    unsigned char unknown0[0x250];
    b2Body* collisionBody;       // +0x250
};

void Vehicle::getCollisionRect(glitch::core::vector3d<float>* corners, float margin)
{
    if (!isEnabled())
        return;

    b2Vec2 points[4];
    for (b2Shape* shape = collisionBody->shapeList; shape; shape = shape->next) {
        const b2PolygonShape* polygon = static_cast<const b2PolygonShape*>(shape);
        for (int i = 0; i < 4; ++i) {
            const b2Vec2 point = b2Mul(collisionBody->GetXForm(), polygon->vertices[i]);
            points[i] = b2Vec2(point.x * 100.0f, point.y * 100.0f);
        }
    }

    corners[0] = glitch::core::vector3d<float>(points[0].x, points[0].y, 0.0f);
    corners[1] = glitch::core::vector3d<float>(points[1].x, points[1].y, 0.0f);
    corners[2] = glitch::core::vector3d<float>(points[2].x, points[2].y, 0.0f);
    corners[3] = glitch::core::vector3d<float>(points[3].x, points[3].y, 0.0f);

    glitch::core::vector3d<float> right = GetRight();
    glitch::core::vector3d<float> front = GetFront();
    corners[0] += front * margin * 3.0f;
    corners[0] += right * margin;
    corners[1] += front * margin * 3.0f;
    corners[1] -= right * margin;
    corners[2] -= front * margin * 3.0f;
    corners[2] -= right * margin;
    corners[3] -= front * margin * 3.0f;
    corners[3] += right * margin;
}
