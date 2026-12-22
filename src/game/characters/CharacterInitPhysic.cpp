// Character::initPhysic(), Miami reconstruction.
// Adapted from gangstar-wch 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/Character.cpp:2449 (see src/game/world/WCH-LICENSE.txt).
// Miami no longer returns early when the body exists: both paths finish with resetCollisions().
// Box2D declarations are partial ABI views of Box2D 2.0 (zlib licence, Erin Catto).

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

#define CHARACTER_FILE "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Character.cpp"

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
};
} }
typedef glitch::core::vector3d<float> Vector3;

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void SetZero() { x = 0.0f; y = 0.0f; }
    void Set(float x_, float y_) { x = x_; y = y_; }
    float x, y;
};

struct b2MassData {
    float mass;
    b2Vec2 center;
    float I;
};

struct b2BodyDef {
    b2BodyDef()
    {
        massData.center.SetZero();
        massData.mass = 0.0f;
        massData.I = 0.0f;
        userData = 0;
        position.Set(0.0f, 0.0f);
        angle = 0.0f;
        linearDamping = 0.0f;
        angularDamping = 0.0f;
        allowSleep = true;
        isSleeping = false;
        fixedRotation = false;
        isBullet = false;
    }
    b2MassData massData;
    void* userData;
    b2Vec2 position;
    float angle;
    float linearDamping;
    float angularDamping;
    bool allowSleep;
    bool isSleeping;
    bool fixedRotation;
    bool isBullet;
};

struct b2FilterData {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

enum b2ShapeType { e_unknownShape = -1, e_circleShape, e_polygonShape };

struct b2ShapeDef {
    b2ShapeDef()
    {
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
    b2ShapeType type;
    void* userData;
    float friction;
    float restitution;
    float density;
    bool isSensor;
    b2FilterData filter;
};

struct b2CircleDef : public b2ShapeDef {
    b2CircleDef()
    {
        type = e_circleShape;
        localPosition.SetZero();
        radius = 1.0f;
    }
    b2Vec2 localPosition;
    float radius;
};

class b2Body {
public:
    void* CreateShape(b2ShapeDef* def);
    void SetMassFromShapes();
    void SetUserData(void* data) { userData = data; }

    unsigned char unobserved0[144];
    void* userData;                                          // +144
};

class b2World {
public:
    b2Body* CreateBody(const b2BodyDef* def);
};

class PhysicAttributes {
public:
    PhysicAttributes(int type, b2Body* body, bool owned);
    void SetPhysicInfo(const PhysicAttributes& other, int, int);
    int getIndex() const { return index; }

    static b2World* s_world;

    int index;
    unsigned char unknown4[88 - 4];
};

class LevelObject {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22();
    virtual Vector3 GetPosition();                           // slot 23

    unsigned char unknown4[24 - 4];
    PhysicAttributes* physics;                               // +24
};

class Box2DUserInfo {
public:
    Box2DUserInfo(LevelObject* owner, float, float, float, float, bool, void*, float, float);
    unsigned char storage[36];
};

class Vehicle : public LevelObject {
};

class Character : public LevelObject {
public:
    void initPhysic();
    void resetCollisions();

    unsigned char unknown28[0x4f4 - 28];
    b2FilterData collisionFilter;                            // +0x4f4
    unsigned char unknown4fa[0x550 - 0x4fa];
    b2Body* collisionBody;                                   // +0x550
    unsigned char unknown554[0x558 - 0x554];
    Vehicle* vehicle;                                        // +0x558
};

class SavePositionInterface {
public:
    virtual void SavePosition();
};

class Player : public SavePositionInterface, public Character {
public:
    static Player* s_player;
};

void Character::initPhysic()
{
    if (!collisionBody) {
        if (!physics)
            physics = new (CHARACTER_FILE, 3921, 1) PhysicAttributes(1, 0, true);
        if (vehicle)
            physics->SetPhysicInfo(*vehicle->physics, 0, 0);
        b2BodyDef body;
        body.linearDamping = 0.0f;
        body.angularDamping = 0.0f;
        body.isBullet = false;
        body.position = b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f);
        body.allowSleep = false;
        collisionBody = PhysicAttributes::s_world->CreateBody(&body);
        b2CircleDef shape;
        shape.radius = 0.3f;
        shape.restitution = 0.0f;
        shape.density = 1.0f;
        shape.friction = 0.3f;
        if (static_cast<Character*>(Player::s_player) == this) {
            shape.filter.categoryBits = 2;
            shape.filter.maskBits = 0xffff;
        } else {
            shape.filter.categoryBits = 4;
            shape.filter.maskBits = 0xffff;
        }
        shape.filter.groupIndex = physics->getIndex() + 1;
        collisionFilter = shape.filter;
        collisionBody->CreateShape(&shape);
        collisionBody->SetMassFromShapes();
        collisionBody->SetUserData(new (CHARACTER_FILE, 3955, 0)
            Box2DUserInfo(this, 0.0f, 0.0f, 0.0f, 0.0f, false, reinterpret_cast<void*>(-1), 0.0f, 0.0f));
    }
    resetCollisions();
}
