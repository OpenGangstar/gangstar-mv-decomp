// Reconstructed from Miami retail assembly; near miss, see LevelObjectTestRay.md. The operation
// order follows LevelObject::CastRay in gangstar-wch-decomp src/game/world/LevelObject.cpp (MIT,
// src/game/world/WCH-LICENSE.txt).
// Fragment: it was compiled inside src/game/world/LevelObject.cpp, directly before
// LevelObject::grabSceneNode, with the view changes listed in the note.
// This is attempt 52. RayTrace/trace and the unused b2Vec2 locals are inferred from branch estimates
// and block splits only; see the note.

// ---------------------------------------------------------------------------
// Views used by TestRay only. Box2D 2.0 types are partial ABI views; offsets are those of
// the retail loads. Virtuals are declared out of line, so no vtable is emitted here.

namespace std {
template<class T> inline const T& min(const T& a, const T& b) { return b < a ? b : a; }
template<class T> inline const T& max(const T& a, const T& b) { return a < b ? b : a; }
}

namespace glitch {
namespace core {
template<class T> struct line3d {
    line3d(const vector3d<T>& start, const vector3d<T>& end) : start(start), end(end) {}
    T getLength() const { return start.getDistanceFrom(end); }
    vector3d<T> start;
    vector3d<T> end;
};
}
namespace video {
class SColor {
public:
    SColor(unsigned char r, unsigned char g, unsigned char b, unsigned char a)
    {
        color[0] = r;
        color[1] = g;
        color[2] = b;
        color[3] = a;
    }
    unsigned char color[4];
};
}
}

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void Set(float x_, float y_) { x = x_; y = y_; }
    float Length() const { return sqrtf(x * x + y * y); }
    float Normalize();
    void operator-=(const b2Vec2& v) { x -= v.x; y -= v.y; }
    void operator*=(float a) { x *= a; y *= a; }
    float x, y;
};
inline b2Vec2 operator+(const b2Vec2& a, const b2Vec2& b) { b2Vec2 v; v.Set(a.x + b.x, a.y + b.y); return v; }
inline b2Vec2 operator-(const b2Vec2& a, const b2Vec2& b) { b2Vec2 v; v.Set(a.x - b.x, a.y - b.y); return v; }
inline b2Vec2 operator*(float s, const b2Vec2& a) { b2Vec2 v; v.Set(s * a.x, s * a.y); return v; }
inline bool operator==(const b2Vec2& a, const b2Vec2& b) { return a.x == b.x && a.y == b.y; }

struct b2Mat22 { b2Vec2 col1, col2; };
struct b2XForm {
    b2Vec2 position;
    b2Mat22 R;
};
inline b2Vec2 b2Mul(const b2Mat22& A, const b2Vec2& v)
{
    b2Vec2 u;
    u.Set(A.col1.x * v.x + A.col2.x * v.y, A.col1.y * v.x + A.col2.y * v.y);
    return u;
}
inline b2Vec2 b2Mul(const b2XForm& T, const b2Vec2& v) { return T.position + b2Mul(T.R, v); }

struct b2AABB { b2Vec2 lowerBound, upperBound; };
struct b2Segment { b2Vec2 p1, p2; };
struct b2FilterData {
    unsigned short categoryBits;                    // +0x22 in b2Shape
    unsigned short maskBits;                        // +0x24
    short groupIndex;                               // +0x26
};

// Body user data: owner, height sentinels and the four corner heights.
struct Box2DUserInfo {
    LevelObject* owner;                             // +0x00
    float low;                                      // +0x04, -999999 on a sloped top
    float high;                                     // +0x08, 999999 on a sloped underside
    float first;                                    // +0x0c
    float second;                                   // +0x10
    unsigned char unobserved14[8];
    float third;                                    // +0x1c
    float fourth;                                   // +0x20
};

class b2Shape;
struct b2Body {
    void* unobserved0;
    b2XForm xf;                                     // +0x04
    unsigned char unobserved1c[100 - 28];
    b2Shape* shapeList;                             // +0x64
    unsigned char unobserved68[144 - 104];
    Box2DUserInfo* userData;                        // +0x90
};

class b2Shape {
public:
    virtual bool TestPoint(const b2XForm& xf, const b2Vec2& point) const;
    virtual bool TestSegment(const b2XForm& xf, float* lambda, b2Vec2* normal,
                             const b2Segment& segment, float maxLambda) const;
    int GetType() const { return type; }
    b2Body* GetBody() const { return body; }
    b2Shape* GetNext() const { return next; }
    bool IsSensor() const { return isSensor; }

    int type;                                       // +0x04, 0 circle, 1 polygon
    b2Shape* next;                                  // +0x08
    b2Body* body;                                   // +0x0c
    float sweepRadius;                              // +0x10
    unsigned char unobserved14[34 - 20];
    b2FilterData filter;                            // +0x22
    bool isSensor;                                  // +0x28
};

class b2CircleShape : public b2Shape {
public:
    unsigned char unobserved2c[48 - 44];
    b2Vec2 localPosition;                           // +0x30
    float radius;                                   // +0x38
};

class b2PolygonShape : public b2Shape {
public:
    unsigned char unobserved2c[88 - 44];
    b2Vec2 firstVertex;                             // +0x58, four of them
    unsigned char unobserved60[120 - 96];
    b2Vec2 normals[4];                              // +0x78
    unsigned char unobserved98[184 - 152];
    int vertexCount;                                // +0xb8

    const b2Vec2* GetVertices() const { return &firstVertex; }
    int GetVertexCount() const { return vertexCount; }
};

class b2World {
public:
    int Query(const b2AABB& aabb, b2Shape** shapes, int maxCount);
};

class CollisionMesh {
public:
    bool intersectLine(const glitch::core::line3d<float>& line, float& t, Vector3& point) const;
};

namespace CollisionHelpers {
class Base2D {
public:
    virtual int getType();
};
class Circle2D : public Base2D {
public:
    Circle2D() : radius(0) {}
    Circle2D(const b2Vec2& center, float radius) : center(center), radius(radius) {}
    virtual int getType();
    b2Vec2 center;                                  // +0x04
    float radius;                                   // +0x0c
};
class Capsule2D : public Base2D {
public:
    Capsule2D() : radius(0) {}
    Capsule2D(const b2Vec2& start, const b2Vec2& end, float radius)
        : start(start), end(end), radius(radius) {}
    virtual int getType();
    b2Vec2 start;                                   // +0x04
    b2Vec2 end;                                     // +0x0c
    float radius;                                   // +0x14
};
bool intersect(const Circle2D& circle, const Capsule2D& capsule, float& t, b2Vec2& normal);
bool intersect(const Capsule2D& first, const Capsule2D& second, float& s, float& t, b2Vec2& normal);
bool canGoToPoint(const Circle2D& circle, const Capsule2D& capsule, float& t, b2Vec2& destination);
}

namespace GS3DStuff {
void draw3DLineBuffered(const Vector3& start, const Vector3& end, glitch::video::SColor color);
}
extern bool gDebugTestRay;

class VehicleView : public LevelObject {
public:
    unsigned char unobserved2c[0x344 - 0x2c];
    void* collisionMeshData;                        // +0x344
    CollisionMesh collisionMesh;                    // +0x348
};

class CharacterView : public LevelObject {
public:
    virtual void slot52(); virtual void slot53(); virtual void slot54(); virtual void slot55();
    virtual void slot56(); virtual void slot57(); virtual void slot58(); virtual void slot59();
    virtual void slot60(); virtual void slot61(); virtual void slot62(); virtual void slot63();
    virtual void slot64(); virtual void slot65(); virtual void slot66();
    virtual LevelObject* getVehicle() const;        // 67 (+0x10c)
};

// Inferred only from the branch estimates that retail's block order needs; retail holds no
// trace of these names. GCC inlines the empty function after it has estimated the branches.
template <typename T>
struct RayTrace {
    static void event() {}
};
extern template struct RayTrace<int>;

static inline void trace(void (*event)())
{
    event();
}

static const float kNoLow = -999999.0f;
static const float kNoHigh = 999999.0f;

// Casts the ray in 2000-unit steps. Each step gathers the shapes under it and keeps the
// nearest hit (closest) and the nearest hit on a sloped surface (sloped), which only counts
// when both the slope's top and underside were met.
//  useMesh:      vehicles are tested against their collision mesh
//  useHeightMap: the height map also stops the ray
//  moving:       the object's own circle is swept (capsule), and freePoint receives the
//                point to go to around the obstacle
// Returns true when nothing was hit.
bool LevelObject::TestRay(const Vector3& start, const Vector3& direction, bool useMesh,
                          bool useHeightMap, bool moving, Vector3* hitPoint, Vector3* hitNormal,
                          b2Shape** hitShape, Vector3* freePoint)
{
    if (gDebugTestRay)
        GS3DStuff::draw3DLineBuffered(start, start + direction,
                                      glitch::video::SColor(0, 0, 255, 255));

    Vector3 step;
    step = direction;
    const float length = step.getLength();
    const float inverse = 1.0f / length;
    step = direction * inverse * 2000.0f;
    Vector3 position = start - step;
    float travelled = 0.0f;
    while (travelled < length) {
        travelled += 2000.0f;
        position = position + step;
        if (travelled >= length)
            step = direction * inverse * (length - (travelled - 2000.0f));

        b2World* world = PhysicAttributes::s_world;
        b2Shape* shapes[100] = {0};
        b2AABB bounds;
        if (step.X < -5.0f) {
            bounds.lowerBound.x = (step.X + position.X) / 100.0f;
            bounds.upperBound.x = position.X / 100.0f;
        } else if (step.X > 5.0f) {
            bounds.lowerBound.x = position.X / 100.0f;
            bounds.upperBound.x = (position.X + step.X) / 100.0f;
        } else {
            bounds.lowerBound.x = (position.X - 5.0f) / 100.0f;
            bounds.upperBound.x = (position.X + 5.0f) / 100.0f;
        }
        if (step.Y < -5.0f) {
            bounds.lowerBound.y = (step.Y + position.Y) / 100.0f;
            bounds.upperBound.y = position.Y / 100.0f;
        } else if (step.Y > 5.0f) {
            bounds.lowerBound.y = position.Y / 100.0f;
            bounds.upperBound.y = (position.Y + step.Y) / 100.0f;
        } else {
            bounds.lowerBound.y = (position.Y - 5.0f) / 100.0f;
            bounds.upperBound.y = (position.Y + 5.0f) / 100.0f;
        }

        CollisionHelpers::Capsule2D capsule;
        CollisionHelpers::Circle2D circleObstacle;
        CollisionHelpers::Capsule2D capsuleObstacle;
        float radius = 0.0f;
        if (moving) {
            switch (s_type[objectType]) {
            case 8:
            case 11:
                radius = static_cast<b2CircleShape*>(getBody()->shapeList)->radius + 0.01f;
                break;
            case 3:
            case 5:
            case 6:
                radius = 1.5f;
                break;
            case 4:
                radius = 0.5f;
                break;
            }
            const b2Vec2 from(position.X / 100.0f, position.Y / 100.0f);
            const b2Vec2 to((position.X + step.X) / 100.0f, (position.Y + step.Y) / 100.0f);
            b2Vec2 delta = to - from;
            b2Vec2 margin = delta;
            const float distance = margin.Normalize();
            if (radius * distance < delta.Length()) {
                margin *= radius;
                delta -= margin;
            }
            const b2Vec2 end(from.x + delta.x, from.y + delta.y);
            capsule.start = from;
            capsule.end = end;
            capsule.radius = radius;
        }

        const int count = world->Query(bounds, shapes, 100);
        Vector3 normal;
        float fraction = 1.0f;
        float backFraction = 1.0f;
        b2Vec2 frontNormal;
        b2Vec2 backNormal;
        b2Segment segment;
        segment.p1.x = position.X / 100.0f;
        segment.p1.y = position.Y / 100.0f;
        segment.p2.x = (position.X + step.X) / 100.0f;
        segment.p2.y = (position.Y + step.Y) / 100.0f;
        b2Segment reversed;
        reversed.p1.x = segment.p2.x;
        reversed.p1.y = segment.p2.y;
        reversed.p2.x = segment.p1.x;
        reversed.p2.y = segment.p1.y;

        Vector3 closestNormal;
        Vector3 slopedNormal;
        CollisionHelpers::Base2D* obstacle = 0;
        b2Shape* polygon = 0;
        b2Shape* slopedPolygon = 0;
        float closest = 1.0f;
        float sloped = 1.0f;
        float maxTop = kNoLow;
        float minBottom = kNoHigh;
        bool slopedIsTop = false;
        b2Shape* slopedShape = 0;
        b2Vec2 contact;
        b2Vec2 slopedContact;

        for (int i = 0; i < count; ++i) {
            Box2DUserInfo* info = shapes[i]->GetBody()->userData;
            if (info) {
                if (info->owner == this)
                    continue;
                if (GameObjectManager::isCharacter(this)) {
                    if (info->owner) {
                        if (info->owner == static_cast<CharacterView*>(this)->getVehicle())
                            continue;
                    }
                }
            }
            if (shapes[i]->filter.categoryBits == 0) {
                if (shapes[i]->filter.groupIndex != physics->index + 1)
                    continue;
                if (shapes[i]->filter.maskBits == 0) {
                    trace(RayTrace<int>::event);
                    continue;
                }
            }
            if (shapes[i]->IsSensor() && info->owner)
                continue;

            if (info->low == kNoLow) {
                const float top = std::max(std::max(std::max(info->first, info->second),
                                                    info->third), info->fourth);
                if (maxTop < top)
                    maxTop = top;
                if (!slopedIsTop && sloped != 1.0f && (step * sloped + position).Z > top)
                    sloped = 1.0f;
            } else if (info->high == kNoHigh) {
                const float bottom = std::min(std::min(std::min(info->first, info->second),
                                                       info->third), info->fourth);
                if (minBottom > bottom)
                    minBottom = bottom;
                if (slopedIsTop && sloped != 1.0f && (step * sloped + position).Z < bottom)
                    sloped = 1.0f;
            } else {
                trace(RayTrace<int>::event);
            }

            if (!moving) {
            if (!shapes[i]->TestPoint(shapes[i]->GetBody()->xf, segment.p1)
                || !shapes[i]->TestPoint(shapes[i]->GetBody()->xf, segment.p2)) {
                b2Vec2 unusedStart;  // inferred: keeps the frequency of this block
                const b2XForm& xf = shapes[i]->GetBody()->xf;
                b2Vec2 unused;  // inferred: block split
                const bool frontHit = shapes[i]->TestSegment(xf, &fraction,
                                                             &frontNormal, segment, 1.0f);
                const bool backHit = shapes[i]->TestSegment(shapes[i]->GetBody()->xf,
                                                            &backFraction, &backNormal, reversed, 1.0f);
                if (frontHit || backHit) {
                if (useMesh && info->owner && GameObjectManager::isVehicle(info->owner)) {
                    VehicleView* vehicle = static_cast<VehicleView*>(info->owner);
                    if (vehicle->collisionMeshData) {
                        glitch::core::line3d<float> line(position, position + step);
                        Vector3 point;
                        if (vehicle->collisionMesh.intersectLine(line, fraction, point)) {
                            fraction = (point - position).getLength() / line.getLength();
                            if (!(closest > fraction))
                                continue;
                            if (hitPoint)
                                *hitPoint = point;
                        }
                    }
                } else {
                    float low, high;
                    if (info->owner) {
                        const glitch::core::aabbox3d<float>& box = info->owner->getBoundingBox();
                        low = box.MinEdge.Z;
                        high = box.MaxEdge.Z;
                    } else {
                        low = info->low;
                        high = info->high;
                    }
                    if (frontHit) {
                        normal = Vector3(frontNormal.x, frontNormal.y, 0.0f);
                        const float entry = (step * fraction + position).Z;
                        if (high < entry) {
                            if (backHit) {
                                const float exit = (step * (1.0f - backFraction) + position).Z;
                                if (high < exit) {
                                    trace(RayTrace<int>::event);
                                    continue;
                                }
                            } else {
                                trace(RayTrace<int>::event);
                                if (position.Z + step.Z > high) {
                                    trace(RayTrace<int>::event);
                                    continue;
                                }
                            }
                            if (low == kNoLow || high == kNoHigh) {
                                if (!PhysicAttributes::IntersectRayCapping(
                                        position, step, static_cast<b2PolygonShape*>(shapes[i]),
                                        info, &fraction, hitPoint, &normal)) {
                                    trace(RayTrace<int>::event);
                                    continue;
                                }
                            } else {
                                fraction = (high - position.Z) / step.Z;
                                normal = Vector3(0.0f, 0.0f, 1.0f);
                            }
                        } else {
                        if (low > entry) {
                            if (backHit) {
                                const float exit = (step * (1.0f - backFraction) + position).Z;
                                if (low > exit) {
                                    trace(RayTrace<int>::event);
                                    continue;
                                }
                            } else {
                                if (position.Z + step.Z < low) {
                                    trace(RayTrace<int>::event);
                                    continue;
                                }
                            }
                            if (low == kNoLow || high == kNoHigh) {
                                if (!PhysicAttributes::IntersectRayCapping(
                                        position, step, static_cast<b2PolygonShape*>(shapes[i]),
                                        info, &fraction, hitPoint, &normal)) {
                                    trace(RayTrace<int>::event);
                                    continue;
                                }
                            } else {
                                fraction = (low - position.Z) / step.Z;
                                normal = Vector3(0.0f, 0.0f, -1.0f);
                            }
                        } else if (low == kNoLow) {
                            if (!PhysicAttributes::IntersectRayCapping(
                                    position, step, static_cast<b2PolygonShape*>(shapes[i]), info,
                                    &fraction, hitPoint, &normal)) {
                                {
                                const float height = (step * fraction + position).Z;
                                if (std::min(std::min(std::min(info->first, info->second),
                                                      info->third), info->fourth) < height) {
                                    trace(RayTrace<int>::event);
                                    continue;
                                }
                                if (minBottom < maxTop) {
                                    trace(RayTrace<int>::event);
                                    continue;
                                }
                                }
                                goto slopedHit;
                            }
                        } else if (high == kNoHigh) {
                            if (!PhysicAttributes::IntersectRayCapping(
                                    position, step, static_cast<b2PolygonShape*>(shapes[i]), info,
                                    &fraction, hitPoint, &normal)) {
                                {
                                const float height = (step * fraction + position).Z;
                                if (std::max(std::max(std::max(info->first, info->second),
                                                      info->third), info->fourth) > height) {
                                    trace(RayTrace<int>::event);
                                    continue;
                                }
                                if (maxTop > minBottom) {
                                    trace(RayTrace<int>::event);
                                    continue;
                                }
                                }
                            slopedHit:
                                if (fraction < sloped) {
                                    sloped = fraction;
                                    slopedNormal = normal;
                                    slopedIsTop = info->low == kNoLow;
                                    if (hitShape)
                                        slopedShape = shapes[i];
                                }
                                continue;
                            }
                        }
                        }
                    } else if (backHit) {
                        normal = Vector3(backNormal.x, backNormal.y, 0.0f);
                        const float exit = (step * (1.0f - backFraction) + position).Z;
                        if (high < exit) {
                            if (high < position.Z) {
                                trace(RayTrace<int>::event);
                                continue;
                            }
                            if (low == kNoLow || high == kNoHigh) {
                                if (!PhysicAttributes::IntersectRayCapping(
                                        position, step, static_cast<b2PolygonShape*>(shapes[i]),
                                        info, &fraction, hitPoint, &normal)) {
                                    trace(RayTrace<int>::event);
                                    continue;
                                }
                            } else {
                                fraction = (high - position.Z) / step.Z;
                                normal = Vector3(0.0f, 0.0f, 1.0f);
                            }
                        } else {
                        if (low == kNoLow || high == kNoHigh) {
                            if (!PhysicAttributes::IntersectRayCapping(
                                    position, step, static_cast<b2PolygonShape*>(shapes[i]), info,
                                    &fraction, hitPoint, &normal)) {
                                trace(RayTrace<int>::event);
                                continue;
                            }
                        } else if (high < position.Z) {
                            fraction = (high - position.Z) / step.Z;
                            normal = Vector3(0.0f, 0.0f, 1.0f);
                        } else if (low > exit) {
                            if (low > position.Z) {
                                trace(RayTrace<int>::event);
                                continue;
                            }
                            fraction = (low - position.Z) / step.Z;
                            normal = Vector3(0.0f, 0.0f, -1.0f);
                        }
                        }
                    }
                }
                } else {
                    continue;
                }
            }
            else {
                trace(RayTrace<int>::event);
                float low, high;
                if (info->owner) {
                    const glitch::core::aabbox3d<float>& box = info->owner->getBoundingBox();
                    low = box.MinEdge.Z;
                    high = box.MaxEdge.Z;
                } else {
                    low = info->low;
                    high = info->high;
                }
                if (step.Z > 0.0f) {
                    if (position.Z + step.Z < low || high < position.Z) {
                        trace(RayTrace<int>::event);
                        continue;
                    }
                    if (low == kNoLow || high == kNoHigh) {
                        if (!PhysicAttributes::IntersectRayCapping(
                                position, step, static_cast<b2PolygonShape*>(shapes[i]), info,
                                &fraction, hitPoint, &normal)) {
                            trace(RayTrace<int>::event);
                            continue;
                        }
                    } else {
                        if (low < position.Z)
                            fraction = 0.0f;
                        else
                            fraction = (low - position.Z) / step.Z;
                        normal = Vector3(0.0f, 0.0f, -1.0f);
                    }
                } else {
                    if (position.Z < low || position.Z + step.Z > high) {
                        trace(RayTrace<int>::event);
                        continue;
                    }
                    if (low == kNoLow || high == kNoHigh) {
                        if (!PhysicAttributes::IntersectRayCapping(
                                position, step, static_cast<b2PolygonShape*>(shapes[i]), info,
                                &fraction, hitPoint, &normal)) {
                            trace(RayTrace<int>::event);
                            continue;
                        }
                    } else {
                        if (high > position.Z)
                            fraction = 0.0f;
                        else
                            fraction = (high - position.Z) / step.Z;
                        normal = Vector3(0.0f, 0.0f, 1.0f);
                    }
                }
            }
            if (closest > fraction) {
                trace(RayTrace<int>::event);
                closest = fraction;
                closestNormal = normal;
                if (hitShape)
                    *hitShape = shapes[i];
            }
            } else {
                float low, high;
                if (info->owner) {
                    const glitch::core::aabbox3d<float>& box = info->owner->getBoundingBox();
                    low = box.MinEdge.Z;
                    high = box.MaxEdge.Z;
                } else {
                    low = info->low;
                    high = info->high;
                }
                bool outside;
                if (step.Z > 0.0f)
                    outside = position.Z + step.Z < low || high < position.Z;
                else
                    outside = position.Z < low || position.Z + step.Z > high;
                if (outside)
                    continue;
                trace(RayTrace<int>::event);
                if (shapes[i]->GetBody() && info->owner
                    && GameObjectManager::isVehicle(info->owner)) {
                    b2Body* body = shapes[i]->GetBody();
                    b2CircleShape* front = 0;
                    b2CircleShape* back = 0;
                    float circleRadius;
                    for (b2Shape* shape = body->shapeList; shape; shape = shape->GetNext()) {
                        if (shape->GetType() == 0) {
                            circleRadius = static_cast<b2CircleShape*>(shape)->radius;
                            if (!front)
                                front = static_cast<b2CircleShape*>(shape);
                            else
                                back = static_cast<b2CircleShape*>(shape);
                        }
                    }
                    CollisionHelpers::Capsule2D other(b2Mul(body->xf, front->localPosition),
                                                      b2Mul(body->xf, back->localPosition),
                                                      circleRadius);
                    float otherFraction;
                    b2Vec2 otherNormal;
                    if (!CollisionHelpers::intersect(other, capsule, otherFraction, fraction,
                                                     otherNormal))
                        continue;
                    if (fraction < closest) {
                        closest = fraction;
                        capsuleObstacle = other;
                        obstacle = &capsuleObstacle;
                    }
                } else if (shapes[i]->GetBody()) {
                    trace(RayTrace<int>::event);
                    switch (shapes[i]->GetType()) {
                    case 1: {
                    if (!shapes[i]->TestSegment(shapes[i]->GetBody()->xf, &fraction, &frontNormal,
                                                segment, 1.0f)) {
                        trace(RayTrace<int>::event);
                        continue;
                    }
                    if (info->low == kNoLow) {
                        if (step.Z * fraction + position.Z
                            > std::min(std::min(std::min(info->first, info->second), info->third),
                                       info->fourth)) {
                            trace(RayTrace<int>::event);
                            continue;
                        }
                        if (minBottom < maxTop)
                            continue;
                        trace(RayTrace<int>::event);
                    } else if (info->high == kNoHigh) {
                        if (step.Z * fraction + position.Z
                            < std::max(std::max(std::max(info->first, info->second), info->third),
                                       info->fourth)) {
                            trace(RayTrace<int>::event);
                            continue;
                        }
                        if (maxTop > minBottom)
                            continue;
                        trace(RayTrace<int>::event);
                    } else {
                        if (fraction < closest) {
                            closest = fraction;
                            polygon = shapes[i];
                            contact = frontNormal;
                            obstacle = 0;
                        }
                        continue;
                    }
                    if (fraction < sloped) {
                        sloped = fraction;
                        slopedPolygon = shapes[i];
                        slopedIsTop = info->low == kNoLow;
                        slopedContact = frontNormal;
                        obstacle = 0;
                    }
                    break;
                    }
                    case 0: {
                    b2CircleShape* shape = static_cast<b2CircleShape*>(shapes[i]);
                    CollisionHelpers::Circle2D other(b2Mul(shape->GetBody()->xf,
                                                           shape->localPosition),
                                                     shape->radius);
                    b2Vec2 otherNormal;
                    if (!CollisionHelpers::intersect(other, capsule, fraction, otherNormal))
                        continue;
                    if (fraction < closest) {
                        closest = fraction;
                        circleObstacle = other;
                        obstacle = &circleObstacle;
                    }
                    break;
                    }
                    }
                }
            }
        }

        float ground = 1.0f;
        if (moving) {
            if (closest > sloped) {
                closest = sloped;
                contact = slopedContact;
                polygon = slopedPolygon;
                obstacle = 0;
            }
            *freePoint = position + step;
            *hitPoint = GetPosition() + (position + step - GetPosition()) * closest;
            if (obstacle) {
                if (closest != 1.0f) {
                    switch (obstacle->getType()) {
                    case 1: {
                        float t;
                        b2Vec2 destination;
                        CollisionHelpers::canGoToPoint(
                            *static_cast<CollisionHelpers::Circle2D*>(obstacle), capsule, t,
                            destination);
                        freePoint->X = destination.x * 100.0f;
                        freePoint->Y = destination.y * 100.0f;
                        freePoint->Z = GetPosition().Z;
                        break;
                    }
                    case 3: {
                        const CollisionHelpers::Capsule2D* other =
                            static_cast<CollisionHelpers::Capsule2D*>(obstacle);
                        const b2Vec2 otherStart = other->start;
                        const b2Vec2 otherEnd = other->end;
                        const float otherRadius = other->radius;
                        CollisionHelpers::Circle2D circle(
                            0.5f * (otherStart + otherEnd),
                            (otherStart - otherEnd).Length() * 0.5f + otherRadius);
                        float t;
                        b2Vec2 destination;
                        CollisionHelpers::canGoToPoint(circle, capsule, t, destination);
                        freePoint->X = destination.x * 100.0f;
                        freePoint->Y = destination.y * 100.0f;
                        freePoint->Z = GetPosition().Z;
                        break;
                    }
                    }
                }
            } else if (polygon && polygon->GetType() == 1) {
                b2PolygonShape* shape = static_cast<b2PolygonShape*>(polygon);
                int edge;
                for (edge = 0; edge < shape->GetVertexCount(); ++edge) {
                    if (b2Mul(shape->GetBody()->xf.R, shape->normals[edge]) == contact)
                        break;
                }
                const int vertexCount = shape->GetVertexCount();
                const b2Vec2 bodyPosition = shape->GetBody()->xf.position;
                const b2Vec2 p1 = segment.p1;
                const b2Vec2 p2 = segment.p2;
                Vector3 offset(bodyPosition.x * 100.0f, bodyPosition.y * 100.0f, GetPosition().Z);
                // Bit 6 asks for a new side; bit 7 is the side to go round; bit 8 is set
                // once the other side has been tried.
                if (packedProperties & 0x40) {
                    const float bodyX = (bodyPosition.x - p1.x) * 100.0f;
                    const float bodyY = (bodyPosition.y - p1.y) * 100.0f;
                    const float rayX = (p2.x - p1.x) * 100.0f;
                    const float rayY = (p2.y - p1.y) * 100.0f;
                    if (bodyY * rayX - bodyX * rayY > 0.0f)
                        packedProperties &= ~0x80;
                    else
                        packedProperties |= 0x80;
                    packedProperties &= ~0x140;
                }
                {
                    b2Vec2 vertex = b2Mul(shape->GetBody()->xf,
                        shape->GetVertices()[(packedProperties & 0x80) ? edge : (edge + 1) % vertexCount]);
                    const Vector3 corner(vertex.x * 100.0f, vertex.y * 100.0f, GetPosition().Z);
                    offset = corner - offset;
                    offset.normalize();
                    offset = offset * (radius * 100.0f + 50.0f);
                    *freePoint = corner + offset;
                }
                b2Shape* found = 0;
                if (!(packedProperties & 0x100)) {
                    if (!TestRay(GetPosition(), *freePoint - GetPosition(), false, false, false, 0,
                                 0, &found, 0)
                        && found && !found->GetBody()->userData->owner) {
                        const float sweep = found->sweepRadius;
                        if (sweep * 100.0f * sweep * 100.0f
                            > (*freePoint - GetPosition()).getLengthSQ()) {
                            if (!(packedProperties & 0x80))
                                packedProperties |= 0x80;
                            else
                                packedProperties &= ~0x80;
                            packedProperties |= 0x100;
                            b2Vec2 vertex = b2Mul(shape->GetBody()->xf,
                                shape->GetVertices()[(packedProperties & 0x80) ? (edge + 1) % vertexCount : edge]);
                            const Vector3 corner(vertex.x * 100.0f, vertex.y * 100.0f,
                                                 hitPoint->Z);
                            offset = corner - offset;
                            offset.normalize();
                            *freePoint = corner + offset;
                        }
                    }
                }
                if ((*freePoint - GetPosition()).getLengthSQ() < 900.0f) {
                    b2Vec2 vertex = b2Mul(shape->GetBody()->xf,
                        shape->GetVertices()[(packedProperties & 0x80) ? (edge + 3) % vertexCount : (edge + 2) % vertexCount]);
                    const Vector3 corner(vertex.x * 100.0f, vertex.y * 100.0f, hitPoint->Z);
                    offset = corner - offset;
                    offset.normalize();
                    *freePoint = corner + offset;
                }
            }
        } else {
            if (useHeightMap)
                ground = physics->IntersectSegmentWithHeightMap(position, position + step,
                                                                hitPoint, hitNormal);
            if (ground > closest) {
                if (hitPoint)
                    *hitPoint = step * closest + position;
                if (hitNormal)
                    *hitNormal = closestNormal;
                if (closest > sloped) {
                    if (hitPoint)
                        *hitPoint = step * sloped + position;
                    if (hitNormal)
                        *hitNormal = slopedNormal;
                    if (hitShape)
                        *hitShape = slopedShape;
                }
            } else {
                trace(RayTrace<int>::event);
                if (ground > sloped) {
                    if (hitPoint)
                        *hitPoint = step * sloped + position;
                    if (hitNormal)
                        *hitNormal = slopedNormal;
                    if (hitShape)
                        *hitShape = slopedShape;
                }
            }
        }
        if (ground == 1.0f && closest == 1.0f && sloped == 1.0f)
            continue;
        return false;
    }
    return true;
}
