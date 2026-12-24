// Helicopter::handleRotorCollision (0x33ff44, 1176 bytes): near match, see the .md file.
// The declarations below extend the class view of src/game/vehicles/Helicopter.cpp; each comment
// names the place. The function goes before Helicopter::~Helicopter().

// namespace glitch::core, before aabbox3d:
// template<class T>
// class line3d {
// public:
//     line3d(const vector3d<T>& start_, const vector3d<T>& end_) : start(start_), end(end_) {}
//
//     vector3d<T> start;
//     vector3d<T> end;
// };
//
// template<class T>
// class plane3d {
// public:
//     plane3d(const vector3d<T>& point, const vector3d<T>& normal) : Normal(normal)
//     {
//         recalculateD(point);
//     }
//     void recalculateD(const vector3d<T>& point) { D = -point.dotProduct(Normal); }
//     bool getIntersectionWithLimitedLine(const vector3d<T>& linePoint1,
//         const vector3d<T>& linePoint2, vector3d<T>& outIntersection) const;
//
//     vector3d<T> Normal;
//     T D;
// };

// glitch::core::aabbox3d:
//     bool intersectsWithSegment(const line3d<T>& line, T& outStart, T& outEnd) const;

// glitch::scene::ISceneNode:
//     core::vector3df getAbsolutePosition() const;

// replaces 'class b2Shape;':
// class b2Body;
//
// class b2Shape {
// public:
//     virtual ~b2Shape();
//
//     b2ShapeType m_type;              // +0x04
//     b2Shape* m_next;                 // +0x08
//     b2Body* m_body;                  // +0x0c
//     unsigned char unknown10[0x30 - 0x10];
// };
//
// class b2CircleShape : public b2Shape {
// public:
//     b2Vec2 m_localPosition;          // +0x30
//     float m_radius;                  // +0x38
// };
//
// class b2PolygonShape : public b2Shape {
// public:
//     unsigned char unknown30[0x58 - 0x30];
//     b2Vec2 m_vertices[4];            // +0x58
//     unsigned char unknown78[0xb8 - 0x78];
//     int m_vertexCount;               // +0xb8
// };

// end of b2Body (after linearVelocity):
//     unsigned char unknown48[0x90 - 0x48];
//     void* userData;                  // +0x90

// replaces 'class Box2DUserInfo;':
// class LevelObject;
//
// class Box2DUserInfo {
// public:
//     LevelObject* object;                // +0x00
// };

// after class Player:
// class GameObjectManager {
// public:
//     static bool isVehicle(const LevelObject* object);
//     static bool isCharacter(const LevelObject* object);
// };

// class Vehicle, next to CreateBody():
//     glitch::scene::ISceneNode* getMesh();

// Tests the rotor disc along the direction of a contact reported by the rotor sensor. The
// contact height comes from the plane of the scene node's up axis.
void Helicopter::handleRotorCollision(LevelObject* object, b2Vec2 point, b2Shape* shape)
{
    if (engineState == HELICOPTER_ENGINE_OFF)
        return;
    const Vector3 rotor = rotorMeshes[0]->getAbsolutePosition();
    Vector3 contact(point.x * 100.0f, point.y * 100.0f, 0.0f);
    const glitch::core::CMatrix4<float>& transform = sceneNode->getAbsoluteTransformation();
    contact.Z = rotor.Z - ((contact.X - rotor.X) * transform[8] + (contact.Y - rotor.Y) * transform[9]) / transform[10];
    Vector3 direction = contact - rotor;
    const float length = direction.getLength();
    if (rotorRadius < length)
        return;
    direction.normalize();
    glitch::core::line3d<float> blade(rotor, direction * rotorRadius + rotor);
    if (object) {
        const Vector3 objectPosition = object->GetPosition();
        if (GameObjectManager::isCharacter(object)) {
            float start;
            float end;
            LevelObject* target = static_cast<Box2DUserInfo*>(static_cast<const b2Body*>(object->getBody())->userData)->object;
            if (static_cast<glitch::core::aabbox3d<float>*>(target->getBoundingBox())->intersectsWithSegment(blade, start, end))
                object->applyDamage(0, 9, driver);
        } else if (GameObjectManager::isVehicle(object)) {
            const glitch::core::aabbox3d<float> box = static_cast<Vehicle*>(object)->getMesh()->getBoundingBox();
            const Vector3 position = object->GetPosition();
            const Vector3 maxEdge = box.MaxEdge + position;
            const Vector3 minEdge = box.MinEdge + position;
            if (blade.start.Z > maxEdge.Z && blade.end.Z > maxEdge.Z)
                return;
            if (blade.start.Z < minEdge.Z && blade.end.Z < minEdge.Z)
                return;
            bool hit = false;
            if (blade.start.Z < maxEdge.Z && blade.end.Z < maxEdge.Z
                && blade.start.Z > minEdge.Z && blade.end.Z > minEdge.Z) {
                hit = true;
            } else {
                const glitch::core::plane3d<float> bottom(minEdge, Vector3(0.0f, 0.0f, 1.0f));
                const glitch::core::plane3d<float> top(maxEdge, Vector3(0.0f, 0.0f, 1.0f));
                Vector3 crossing;
                switch (shape->m_type) {
                case e_circleShape:
                    if (top.getIntersectionWithLimitedLine(blade.start, blade.end, crossing)) {
                        const Vector3 hitPoint(crossing);
                        const Vector3 centre(rotor);
                        const float x = hitPoint.X - centre.X;
                        const float y = hitPoint.Y - centre.Y;
                        const float radius = static_cast<b2CircleShape*>(shape)->m_radius * 100.0f;
                        if (radius * radius > x * x + y * y)
                            hit = true;
                    } else if (bottom.getIntersectionWithLimitedLine(blade.start, blade.end, crossing)) {
                        const Vector3 hitPoint(crossing);
                        const Vector3 centre(rotor);
                        const float x = hitPoint.X - centre.X;
                        const float y = hitPoint.Y - centre.Y;
                        const float radius = static_cast<b2CircleShape*>(shape)->m_radius * 100.0f;
                        if (radius * radius > x * x + y * y)
                            hit = true;
                    }
                    break;
                case e_polygonShape: {
                    b2PolygonShape* polygon = static_cast<b2PolygonShape*>(shape);
                    if (top.getIntersectionWithLimitedLine(blade.start, blade.end, crossing)) {
                        if (isPointInB2Poly(polygon->m_vertices, polygon->m_vertexCount,
                                b2Vec2(crossing.X / 100.0f, crossing.Y / 100.0f)))
                            hit = true;
                    } else if (bottom.getIntersectionWithLimitedLine(blade.start, blade.end, crossing)) {
                        if (isPointInB2Poly(polygon->m_vertices, polygon->m_vertexCount,
                                b2Vec2(crossing.X / 100.0f, crossing.Y / 100.0f)))
                            hit = true;
                    }
                    break;
                }
                default:
                    break;
                }
            }
            if (hit) {
                applyDamage(1, 2, 0);
                object->applyDamage(1, 2, driver);
            }
        }
    } else {
        applyDamage(1, 2, 0);
    }
}
