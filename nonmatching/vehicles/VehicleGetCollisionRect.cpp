// Adaptation of Vehicle::getCollisionRect from pinned WCH Vehicle.cpp.
// WCH MIT notice retained at src/game/world/WCH-LICENSE.txt.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpt of Irrlicht 1.4.2 vector3d.h: partial three-component value interface only.
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgement in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be clearly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;

    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d& operator+=(const vector3d& other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
};
class quaternion;
} namespace scene { class ISceneNode; } }

typedef glitch::core::vector3d<float> CollisionCorner;

// The primary virtual prefix and hidden 12-byte return agree with
// VehicleVelocityDirection.cpp. The calls below name the base implementations.

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual int getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual CollisionCorner GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual CollisionCorner GetRight() const;
    virtual CollisionCorner GetFront() const;
    bool isEnabled() const;
};

namespace {
struct Point2D {
    float x;
    float y;

    // The empty default and paired value constructors follow WCH's b2Vec2.
    Point2D() {}
    Point2D(float x, float y) : x(x), y(y) {}
};

struct CollisionShape {
    unsigned char prefix[8];
    const CollisionShape* next;
    unsigned char beforeVertices[76];
    Point2D vertices[4];
};

struct CollisionTransform {
    Point2D position;
    Point2D xAxis;
    Point2D yAxis;
};

struct CollisionBody {
    unsigned char prefix[4];
    CollisionTransform transform;
    unsigned char beforeShapeList[72];
    const CollisionShape* firstShape;
};

// These are consumed storage prefixes. No complete Vehicle or Box2D layout is asserted.
inline const CollisionBody* collisionBodyOf(const void* vehicle)
{
    return *reinterpret_cast<CollisionBody* const*>(
        reinterpret_cast<const unsigned char*>(vehicle) + 592);
}

inline void addFront(CollisionCorner& corner, const CollisionCorner& front)
{
    corner.X = front.X + corner.X;
    corner.Y = front.Y + corner.Y;
    corner.Z = front.Z + corner.Z;
}

inline void subtractVector(CollisionCorner& corner, const CollisionCorner& direction)
{
    corner.X -= direction.X;
    corner.Y -= direction.Y;
    corner.Z -= direction.Z;
}
}

class Vehicle : public LevelObject {
public:
    void getCollisionRect(CollisionCorner* corners, float margin);
};

void Vehicle::getCollisionRect(CollisionCorner* corners, float margin)
{
    if (!isEnabled())
        return;

    Point2D points[4];
    Point2D* const firstPoint = points;
    Point2D* const endPoint = firstPoint + 4;
    const CollisionBody* body = collisionBodyOf(this);
    const CollisionShape* shape = body->firstShape;
    if (shape) {
        const float yAxisX = body->transform.yAxis.x;
        const float xAxisX = body->transform.xAxis.x;
        const float xAxisY = body->transform.xAxis.y;
        const float yAxisY = body->transform.yAxis.y;
        const float positionX = body->transform.position.x;
        const float positionY = body->transform.position.y;
        do {
            const Point2D* vertex = shape->vertices;
            Point2D* point = firstPoint;
            do {
                const Point2D local = *vertex;
                ++vertex;
                const float rotatedX = local.x * xAxisX + local.y * yAxisX;
                const float rotatedY = local.x * xAxisY + local.y * yAxisY;
                const Point2D rotated(rotatedX, rotatedY);
                const float y = rotated.y + positionY;
                const float x = rotated.x + positionX;
                *point = Point2D(x * 100.0f, y * 100.0f);
                ++point;
            } while (point != endPoint);
            shape = shape->next;
        } while (shape);
    }

    // Enabled collision bodies supply a nonempty polygon list.
    // Each shape replaces all four points, leaving the final polygon's corners.
    corners[0] = CollisionCorner(points[0].x, points[0].y, 0.0f);
    corners[1] = CollisionCorner(points[1].x, points[1].y, 0.0f);
    corners[2] = CollisionCorner(points[2].x, points[2].y, 0.0f);
    corners[3] = CollisionCorner(points[3].x, points[3].y, 0.0f);

    const CollisionCorner right = LevelObject::GetRight();
    const CollisionCorner front = LevelObject::GetFront();

    const float frontY = (margin * front.Y) * 3.0f;
    const float frontZ = (margin * front.Z) * 3.0f;
    const float frontX = (margin * front.X) * 3.0f;
    const CollisionCorner frontMargin(frontX, frontY, frontZ);
    addFront(corners[0], frontMargin);

    const float rightY = margin * right.Y;
    const float rightZ = margin * right.Z;
    const float rightX = margin * right.X;
    const CollisionCorner rightMargin(rightX, rightY, rightZ);
    corners[0] += rightMargin;
    addFront(corners[1], frontMargin);
    subtractVector(corners[1], rightMargin);
    subtractVector(corners[2], frontMargin);
    subtractVector(corners[2], rightMargin);
    subtractVector(corners[3], frontMargin);
    corners[3] += rightMargin;
}

