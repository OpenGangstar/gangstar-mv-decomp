// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/vehicles/Vehicle.cpp:5262.
// See WCH-LICENSE.txt. Also lines 5207-5341 and VehicleBodyShapes.h. Nonmatching checkpoint C5.
// Partial views below describe only this call path in the 32-bit game.

/*
* Copyright (c) 2006-2007 Erin Catto http://www.gphysics.com
*
* This software is provided 'as-is', without any express or implied
* warranty.  In no event will the authors be held liable for any damages
* arising from the use of this software.
* Permission is granted to anyone to use this software for any purpose,
* including commercial applications, and to alter it and redistribute it
* freely, subject to the following restrictions:
* 1. The origin of this software must not be misrepresented; you must not
* claim that you wrote the original software. If you use this software
* in a product, an acknowledgment in the product documentation would be
* appreciated but is not required.
* 2. Altered source versions must be plainly marked as such, and must not be
* misrepresented as being the original software.
* 3. This notice may not be removed or altered from any source distribution.
*/
// Further altered Box2D 2.0.1 excerpts for Miami. Only four polygon vertices
// precede vertexCount. Definition vtables are distinct from live shapes.
struct b2Vec2 {
    float x, y;
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
};

struct b2MassData {
    float mass;
    b2Vec2 center;
    float I;
};

struct b2BodyDef {
    b2MassData massData;
    void* userData;
    b2Vec2 position;
    float angle, linearDamping, angularDamping;
    bool allowSleep, isSleeping, fixedRotation, isBullet;

    b2BodyDef() {
        massData.center.x = 0.0f;
        massData.center.y = 0.0f;
        massData.mass = 0.0f;
        massData.I = 0.0f;
        userData = 0;
        position.x = 0.0f;
        position.y = 0.0f;
        angle = 0.0f;
        linearDamping = 0.0f;
        angularDamping = 0.0f;
        allowSleep = true;
        isSleeping = false;
        fixedRotation = false;
        isBullet = false;
    }
};

struct b2FilterData {
    unsigned short categoryBits, maskBits;
    short groupIndex;
};

enum b2ShapeType { e_unknownShape = -1, e_circleShape, e_polygonShape, e_shapeTypeCount };

struct b2ShapeDef {
    b2ShapeType type;
    void* userData;
    float friction, restitution, density;
    bool isSensor;
    b2FilterData filter;

    b2ShapeDef() {
        type = e_unknownShape;
        userData = 0;
        friction = 0.2f;
        restitution = 0.0f;
        density = 0.0f;
        filter.categoryBits = 0x0001;
        filter.maskBits = 0xFFFF;
        filter.groupIndex = 0;
        isSensor = false;
    }

    virtual ~b2ShapeDef() {}
};

struct b2PolygonDef : b2ShapeDef {
    b2Vec2 vertices[4];
    int vertexCount;

    b2PolygonDef() { type = e_polygonShape; vertexCount = 0; }
    void SetAsBox(float, float, const b2Vec2&, float);
};

struct b2CircleDef : b2ShapeDef {
    b2Vec2 localPosition;
    float radius;

    b2CircleDef() {
        type = e_circleShape;
        localPosition.x = 0.0f;
        localPosition.y = 0.0f;
        radius = 1.0f;
    }
};

class b2Shape;
struct Box2DUserInfo;
struct b2Body {
    unsigned char unknown00[0x90];
    Box2DUserInfo* userData;

    b2Shape* CreateShape(b2ShapeDef*);
    bool SetXForm(const b2Vec2&, float);
    void SetMassFromShapes();
    void SetMass(const b2MassData*);
};

struct b2World {
    b2Body* CreateBody(const b2BodyDef*);
};

void* CustomAlloc(unsigned int, const char*, int, int);
inline void* operator new(unsigned int, void* memory) { return memory; }

struct PhysicAttributes {
    static b2World* s_world;

    int index;
    b2Body* body;
    unsigned char unknown08[0x58 - 8];

    PhysicAttributes(int, b2Body*, bool);
    void SetIsOnGround(int, bool);
};

struct LevelObject;
struct Box2DUserInfo {
    LevelObject* owner;
    float values[4];
    bool flag;
    void* context;
    float tail[2];

    Box2DUserInfo(LevelObject*, float, float, float, float, bool, void*, float, float);
};

// Function pointers model observed slots relative to each address point.
// Position uses a hidden result buffer. Bounds returns a reference.
struct Position { float x, y, z; };
struct Bounds { Position min, max; };
struct SceneNode;
struct NodeSlots {
    unsigned char unknown00[0x30];
    const Bounds& (*getBoundingBox)(const SceneNode*);
};
struct SceneNode { const NodeSlots* slots; };

struct Vehicle;
struct VehicleSlots {
    unsigned char unknown00[0x5c];
    Position (*GetPosition)(const LevelObject*);
    unsigned char unknown60[0x120 - 0x60];
    void (*CreateWheels)(Vehicle*, Box2DUserInfo*);
};

struct LevelObject {
    const VehicleSlots* slots;
    unsigned char unknown04[0x18 - 4];
    PhysicAttributes* physic;
};

struct Wheel {
    unsigned char unknown00[0x38];
    b2Vec2 initial;
    unsigned char unknown40[8];
};

struct Vehicle {
    LevelObject object;
    unsigned char unknown1c[0x78 - 0x1c];
    float rotationZ;
    unsigned char unknown7c[8];
    int wheelCount;
    Wheel* wheels;
    unsigned char unknown8c[0x98 - 0x8c];
    unsigned int mass;
    unsigned char unknown9c[0xc0 - 0x9c];
    float length, width;
    unsigned char unknownc8[0x160 - 0xc8];
    void* field160; // nonnull selects allocator line 1244; meaning unresolved
    unsigned char unknown164[0x250 - 0x164];
    b2Body* collisionBody;
    b2MassData bodyMass;
    unsigned char unknown264[0x278 - 0x264];
    SceneNode* fallbackNode;
    unsigned char unknown27c[0x344 - 0x27c];
    SceneNode* mesh;

    void CreateBody();
};

typedef char DefinitionSizes[
    sizeof(b2BodyDef) == 44 && sizeof(b2ShapeType) == 4 &&
    sizeof(b2ShapeDef) == 32 && sizeof(b2PolygonDef) == 68 &&
    sizeof(b2CircleDef) == 44 ? 1 : -1];
typedef char AllocationSizes[
    sizeof(PhysicAttributes) == 88 && sizeof(Box2DUserInfo) == 36 ? 1 : -1];
typedef char CallOffsets[
    __builtin_offsetof(VehicleSlots, CreateWheels) == 0x120 &&
    __builtin_offsetof(Vehicle, wheelCount) == 0x84 &&
    __builtin_offsetof(Vehicle, field160) == 0x160 &&
    __builtin_offsetof(Vehicle, collisionBody) == 0x250 &&
    __builtin_offsetof(Vehicle, mesh) == 0x344 && sizeof(Wheel) == 0x48 ? 1 : -1];

void Vehicle::CreateBody()
{
    b2World* world = PhysicAttributes::s_world;
    b2BodyDef definition;
    definition.isBullet = true;
    collisionBody = world->CreateBody(&definition);
    collisionBody->userData = 0;

    const char* file = "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp";
    void* storage = CustomAlloc(sizeof(PhysicAttributes), file, 1165, 1);
    object.physic = new (storage) PhysicAttributes(wheelCount + 1, collisionBody, true);
    for (int i = 0; i < wheelCount; ++i)
        object.physic->SetIsOnGround(i + 1, true);

    float minX, minY, maxX, maxY;
    if (mesh) {
        const Bounds& box = mesh->slots->getBoundingBox(mesh);
        minX = box.min.x;
        minY = box.min.y;
        maxX = box.max.x;
        maxY = box.max.y;
    } else {
        const Bounds& box = fallbackNode->slots->getBoundingBox(fallbackNode);
        const float lowX = box.min.x;
        const float lowY = box.min.y;
        const float highX = box.max.x;
        const float highY = box.max.y;
        const Position first = object.slots->GetPosition(&object);
        maxX = highX - first.x;
        maxY = highY - first.y;
        const Position second = object.slots->GetPosition(&object);
        minX = lowX - second.x;
        minY = lowY - second.y;
    }
    length = maxY - minY;
    width = maxX - minX;
    // Both scaled operands are named, so GCC keeps halfWidth as the first
    // soft-float argument of the front sum.
    const float halfWidth = maxX / 100.0f;
    const float back = minY / 100.0f;
    const float front = halfWidth + back;
    const float rear = maxY / 100.0f - halfWidth;

    b2PolygonDef hull;
    hull.vertexCount = 4;
    hull.vertices[0].x = -halfWidth; hull.vertices[0].y = front;
    hull.vertices[1].x = halfWidth; hull.vertices[1].y = front;
    hull.vertices[2].x = halfWidth; hull.vertices[2].y = rear;
    hull.vertices[3].x = -halfWidth; hull.vertices[3].y = rear;
    hull.density = 1.0f;
    hull.filter.categoryBits = 8;
    hull.filter.maskBits = 0xffff;
    hull.filter.groupIndex = object.physic->index + 1;

    b2CircleDef frontCap;
    frontCap.density = 1.0f;
    frontCap.filter = hull.filter;
    frontCap.radius = halfWidth;
    frontCap.localPosition.x = 0.0f;
    frontCap.localPosition.y = rear;

    b2CircleDef rearCap;
    rearCap.density = 1.0f;
    rearCap.filter = hull.filter;
    rearCap.localPosition.y = front;
    rearCap.localPosition.x = 0.0f;
    rearCap.radius = halfWidth;

    b2PolygonDef sensor;
    b2Vec2 center;
    center.x = 0.0f;
    center.y = (length + 200.0f) * -0.5f / 100.0f;
    sensor.SetAsBox(halfWidth, 2.0f, center, 0.0f);
    sensor.isSensor = true;
    sensor.density = 0.0f;

    collisionBody->CreateShape(&hull);
    collisionBody->CreateShape(&frontCap);
    collisionBody->CreateShape(&rearCap);
    collisionBody->CreateShape(&sensor);

    b2Body* body = collisionBody;
    const float x = object.slots->GetPosition(&object).x / 100.0f;
    const float y = object.slots->GetPosition(&object).y / 100.0f;
    body->SetXForm(b2Vec2(x, y), rotationZ * -0.0174532924f);
    collisionBody->SetMassFromShapes();

    const float diameter = halfWidth * 2.0f;
    const float span = halfWidth * 2.0f + (rear - front);
    const float inertia = static_cast<float>(mass) *
        (diameter * halfWidth * 2.0f + span * span) / 12.0f;
    bodyMass.center.x = 0.0f;
    bodyMass.center.y = 0.0f;
    bodyMass.mass = static_cast<float>(mass);
    bodyMass.I = inertia;
    collisionBody->SetMass(&bodyMass);

    // Only the allocation line changes. The field and sentinel meanings are open.
    if (field160) {
        b2Body* const target = collisionBody;
        target->userData = new (CustomAlloc(sizeof(Box2DUserInfo), file, 1244, 0))
            Box2DUserInfo(&object, 0, 0, 0, 0, false, reinterpret_cast<void*>(-1), 0, 0);
    } else {
        b2Body* const target = collisionBody;
        target->userData = new (CustomAlloc(sizeof(Box2DUserInfo), file, 1246, 0))
            Box2DUserInfo(&object, 0, 0, 0, 0, false, reinterpret_cast<void*>(-1), 0, 0);
    }
    object.slots->CreateWheels(this, collisionBody->userData);
    for (int i = 0; i < wheelCount; ++i) {
        wheels[i].initial.x = static_cast<float>(mass) * 0.25f;
        wheels[i].initial.y = 0;
    }
}
