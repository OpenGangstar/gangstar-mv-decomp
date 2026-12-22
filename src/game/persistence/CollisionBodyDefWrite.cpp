// Reconstructed from Miami retail assembly (emitted from GS3DStuff.cpp).
// operator<<(WriteFileStream&, const CollisionBodyDef&) writes, in order:
// - the body angle and position;
// - an optional Box2DUserInfo;
// - an optional shape, tagged 1 for a circle or 2 for a polygon, followed
//   by the shared shape fields.
// The shape test must be an if/else chain: a switch reorders the blocks.
// Box2D types mirror CollisionBodyDefRead.cpp. Primitive and Box2DUserInfo
// operators are retail externals. Layouts are partial.
// Flags: -fno-short-enums.

struct WriteFileStream;
struct Box2DUserInfo;
template <typename T>
WriteFileStream& operator<<(WriteFileStream& stream, const T& value);
class LevelObject;
struct b2Vec2 {
    float x;
    float y;
    void SetZero()
    {
        x = 0.0f;
        y = 0.0f;
    }
    void Set(float newX, float newY)
    {
        x = newX;
        y = newY;
    }
};

enum b2ShapeType { e_unknownShape = -1, e_circleShape, e_polygonShape };

struct b2FilterData {
    unsigned short categoryBits;   // +26
    unsigned short maskBits;       // +28
    short groupIndex;              // +30
};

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
    b2ShapeType type;      // +4
    void* userData;        // +8
    float friction;        // +12
    float restitution;     // +16
    float density;         // +20
    bool isSensor;         // +24
    b2FilterData filter;   // +26
};

struct b2CircleDef : public b2ShapeDef {
    b2CircleDef()
    {
        type = e_circleShape;
        localPosition.SetZero();
        radius = 1.0f;
    }
    virtual void keyFunction();   // placeholder, defined elsewhere
    b2Vec2 localPosition;   // +32
    float radius;           // +40
};

struct b2PolygonDef : public b2ShapeDef {
    b2PolygonDef()
    {
        type = e_polygonShape;
        vertexCount = 0;
    }
    virtual void keyFunction();   // placeholder, defined elsewhere
    b2Vec2 vertices[4];   // +32: b2_maxPolygonVertices is 4
    int vertexCount;      // +64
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
    b2MassData massData;    // +0
    void* userData;         // +16
    b2Vec2 position;        // +20
    float angle;            // +28
    float linearDamping;    // +32
    float angularDamping;   // +36
    bool allowSleep;        // +40
    bool isSleeping;
    bool fixedRotation;
    bool isBullet;
};

struct CollisionBodyDef {
    void* bodies[3];        // +0: vector<b2Body*>
    b2BodyDef bodyDef;      // +12
    b2ShapeDef* shape;      // +56
    union {
        unsigned char circleStorage[sizeof(b2CircleDef)];
        unsigned char polygonStorage[sizeof(b2PolygonDef)];
    };                      // +60
};


template <>
WriteFileStream& operator<<(WriteFileStream& stream, const CollisionBodyDef& def)
{
    stream << def.bodyDef.angle << def.bodyDef.position.x << def.bodyDef.position.y;
    bool hasUserInfo = def.bodyDef.userData != 0;
    stream << hasUserInfo;
    if (hasUserInfo)
        stream << *static_cast<Box2DUserInfo*>(def.bodyDef.userData);
    bool hasShape = def.shape != 0;
    stream << hasShape;
    if (hasShape) {
        unsigned char type = 0;
        const b2ShapeDef* shape = def.shape;
        if (shape->type == e_circleShape) {
            const b2CircleDef* circle = static_cast<const b2CircleDef*>(shape);
            type = 1;
            stream << type << circle->radius << circle->localPosition.x << circle->localPosition.y;
        } else if (shape->type == e_polygonShape) {
            const b2PolygonDef* polygon = static_cast<const b2PolygonDef*>(shape);
            type = 2;
            stream << type << polygon->vertexCount;
            for (int i = 0; i < polygon->vertexCount; ++i)
                stream << polygon->vertices[i].x << polygon->vertices[i].y;
        }
        stream << def.shape->density << def.shape->restitution << def.shape->filter.categoryBits
               << def.shape->filter.maskBits;
    }
    return stream;
}
