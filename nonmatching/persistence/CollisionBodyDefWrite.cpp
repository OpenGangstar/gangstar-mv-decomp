// Reconstructed from Miami retail assembly (emitted from GS3DStuff.cpp).
// Serializes a Box2D-style body definition with optional user info and an
// optional circle or polygon shape. Primitive and Box2DUserInfo operators
// are retail externals. Layouts are partial and inferred from offsets.
// Flags: -fno-short-enums.

struct WriteFileStream;
struct Box2DUserInfo;

template <typename T>
WriteFileStream& operator<<(WriteFileStream& stream, const T& value);

struct CollisionVec2 {
    float x;
    float y;
};

struct CollisionShapeDef {
    unsigned int unknown0;      // +0
    int type;                   // +4: 0 circle, 1 polygon
    unsigned int unknown8[2];   // +8
    float density;              // +16
    float friction;             // +20
    unsigned short unknown24;   // +24
    unsigned short categoryBits; // +26
    unsigned short maskBits;    // +28
    unsigned short unknown30;   // +30
};

struct CollisionCircleDef : CollisionShapeDef {
    float localX; // +32
    float localY; // +36
    float radius; // +40
};

struct CollisionPolygonDef : CollisionShapeDef {
    CollisionVec2 vertices[4]; // +32
    int vertexCount;           // +64
};

struct CollisionBodyDef {
    unsigned int unknown0[7]; // +0
    Box2DUserInfo* userInfo;  // +28
    float x;                  // +32
    float y;                  // +36
    float angle;              // +40
    unsigned int unknown44[3]; // +44
    CollisionShapeDef* shape; // +56
};

// The shape block is modelled as an inlined helper.
static inline void WriteShape(WriteFileStream& stream, const CollisionBodyDef& def)
{
    unsigned char type = 0;
    const CollisionShapeDef* shape = def.shape;
    switch (shape->type) {
    case 0: {
        const CollisionCircleDef* circle = static_cast<const CollisionCircleDef*>(shape);
        type = 1;
        stream << type << circle->radius << circle->localX << circle->localY;
        break;
    }
    case 1: {
        const CollisionPolygonDef* polygon = static_cast<const CollisionPolygonDef*>(shape);
        type = 2;
        stream << type << polygon->vertexCount;
        for (int i = 0; i < polygon->vertexCount; ++i)
            stream << polygon->vertices[i].x << polygon->vertices[i].y;
        break;
    }
    }
    stream << def.shape->friction << def.shape->density << def.shape->categoryBits
           << def.shape->maskBits;
}

template <>
WriteFileStream& operator<<(WriteFileStream& stream, const CollisionBodyDef& def)
{
    stream << def.angle << def.x << def.y;

    bool hasUserInfo = def.userInfo != 0;
    stream << hasUserInfo;
    if (hasUserInfo)
        stream << *def.userInfo;

    bool hasShape = def.shape != 0;
    stream << hasShape;
    if (hasShape)
        WriteShape(stream, def);
    return stream;
}
