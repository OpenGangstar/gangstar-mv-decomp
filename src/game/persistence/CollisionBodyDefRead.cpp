// Reconstructed from Miami retail assembly (emitted from GS3DStuff.cpp).
// operator>>(ReadFileStream&, CollisionBodyDef&) is the reader for
// CollisionBodyDefWrite.
// - Resets the embedded Box2D body definition, then reads its angle and
//   position.
// - An optional Box2DUserInfo, allocated from its pool.
// - An optional shape: type 1 is a circle, type 2 a polygon. The shape is
//   built in the definition's embedded storage, then its own fields are
//   read. Any other type keeps the current shape.
// - Last, the shared shape fields.
// The float, bool, unsigned short and Box2DUserInfo operators are retail
// externals. The int and unsigned char operators are the inline template.
// The Box2D shape definitions get placeholder key functions so their
// vtables stay external. Layouts are partial and inferred from offsets.

struct RawByteSource {
    virtual ~RawByteSource();
    virtual void slot08();
    virtual int read(void* destination, unsigned int size);   // +12
};

struct ReadFileStream {
    RawByteSource* file;   // +0
    bool swapBytes;        // +4
};

template <unsigned int Size>
struct ByteReverser;

template <>
struct ByteReverser<1> {
    static void Copy(unsigned char* target, const unsigned char* source)
    {
        target[0] = source[0];
    }
};

template <>
struct ByteReverser<4> {
    static void Copy(unsigned char* target, const unsigned char* source)
    {
        target[0] = source[3];
        target[1] = source[2];
        target[2] = source[1];
        target[3] = source[0];
    }
};

template <typename T>
inline void SwapBytes(T& value)
{
    unsigned char swapped[sizeof(T)];
    ByteReverser<sizeof(T)>::Copy(swapped, reinterpret_cast<const unsigned char*>(&value));
    value = *reinterpret_cast<T*>(swapped);
}

template <typename T>
ReadFileStream& operator>>(ReadFileStream& stream, T& value);

template <>
inline ReadFileStream& operator>>(ReadFileStream& stream, int& value)
{
    stream.file->read(&value, sizeof(int));
    if (stream.swapBytes)
        SwapBytes(value);
    return stream;
}

template <>
inline ReadFileStream& operator>>(ReadFileStream& stream, unsigned char& value)
{
    stream.file->read(&value, sizeof(unsigned char));
    if (stream.swapBytes)
        SwapBytes(value);
    return stream;
}

inline void* operator new(__SIZE_TYPE__, void* place) { return place; }

class LevelObject;

struct Box2DUserInfo {
    static Box2DUserInfo* Alloc();
    Box2DUserInfo(LevelObject* owner, float x, float y, float width, float height, bool sensor,
                  void* data, float a, float b);
};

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
ReadFileStream& operator>>(ReadFileStream& stream, CollisionBodyDef& def)
{
    def.bodyDef = b2BodyDef();
    stream >> def.bodyDef.angle >> def.bodyDef.position.x >> def.bodyDef.position.y;

    bool hasUserInfo;
    stream >> hasUserInfo;
    if (hasUserInfo) {
        Box2DUserInfo* userInfo = new (Box2DUserInfo::Alloc())
            Box2DUserInfo(0, 0.0f, 0.0f, 0.0f, 0.0f, false, reinterpret_cast<void*>(-1), 0.0f, 0.0f);
        stream >> *userInfo;
        def.bodyDef.userData = userInfo;
    }

    bool hasShape;
    stream >> hasShape;
    if (hasShape) {
        unsigned char type = 0;
        stream >> type;
        if (type == 1) {
            b2CircleDef* circle = new (def.circleStorage) b2CircleDef();
            stream >> circle->radius >> circle->localPosition.x >> circle->localPosition.y;
            def.shape = circle;
        } else if (type == 2) {
            b2PolygonDef* polygon = new (def.polygonStorage) b2PolygonDef();
            stream >> polygon->vertexCount;
            for (int i = 0; i < polygon->vertexCount; ++i)
                stream >> polygon->vertices[i].x >> polygon->vertices[i].y;
            def.shape = polygon;
        }
        stream >> def.shape->density >> def.shape->restitution >> def.shape->filter.categoryBits
               >> def.shape->filter.maskBits;
    }
    return stream;
}
