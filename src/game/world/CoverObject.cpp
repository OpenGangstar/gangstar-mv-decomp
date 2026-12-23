// Translation unit Game/Gangstar/CoverObject.cpp (CoverObject.cpp#12278),
// in retail address order. Reconstructed from Miami retail assembly.
// Partial Miami ABI views: LevelObject's 52 virtual slots follow its retail
// vtable, and only its 44-byte extent is modelled. The destructor is
// CoverObject's key function, so this file emits _ZTV11CoverObject, as
// retail does. The partial Box2D declarations are altered excerpts of Box2D
// 2.0 (zlib licence, Erin Catto), as in GS3DStuff.cpp.

void* CustomAlloc(unsigned int size, const char* file, int line, int category);

inline void* operator new(unsigned int size, const char* file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace glitch {
namespace core {
template <class T> struct vector3d {
    T X, Y, Z;
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
};
template <class T> struct aabbox3d {
    vector3d<T> MinEdge, MaxEdge;
};
class quaternion {
public:
    void toEulerDegree(vector3d<float>& euler) const;
};
}
namespace collada { class CColladaFactory; }
namespace scene {
// Partial view: only the bounding box slot is established.
class ISceneNode {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual const core::aabbox3d<float>& getBoundingBox() const; // +0x30
};
}
namespace video { class IVideoDriver; }
}

namespace Structs {
struct GameObjectBasic;
struct CoverObject;
}

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

typedef glitch::core::vector3d<float> Vec3;

typedef void (*SceneNodeCleanup)(void*, glitch::scene::ISceneNode*, int, char*);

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
    void* userData;         // +16
    b2Vec2 position;
    float angle;
    float linearDamping;
    float angularDamping;
    bool allowSleep;        // +40
    bool isSleeping;
    bool fixedRotation;
    bool isBullet;
};

struct b2FilterData {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

enum b2ShapeType {
    e_unknownShape = -1,
    e_circleShape,
    e_polygonShape,
    e_forceWordSize = 0x7fffffff // the ARM EABI toolchain uses short enums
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
    virtual void keyFunction();   // placeholder, defined elsewhere
    b2ShapeType type;      // +4
    void* userData;        // +8
    float friction;        // +12
    float restitution;     // +16
    float density;         // +20
    bool isSensor;         // +24
    b2FilterData filter;   // +26
};

struct b2PolygonDef : public b2ShapeDef {
    b2PolygonDef()
    {
        type = e_polygonShape;
        vertexCount = 0;
    }
    virtual void keyFunction();   // placeholder, defined elsewhere
    b2Vec2 vertices[4];   // +32
    int vertexCount;      // +64
};

class b2Body {
public:
    void* CreateShape(b2ShapeDef* def);
    void SetXForm(const b2Vec2& position, float angle);
};

class b2World {
public:
    b2Body* CreateBody(const b2BodyDef* def);
    void DestroyBody(b2Body* body);
};

class PhysicAttributes {
public:
    static b2World* s_world;
};

class LevelObject {
public:
    virtual void* grabSceneNode(int, void***);                        // 0
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);                           // 5
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;                         // 10
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual Vec3 getTargetingOffset() const;                          // 15
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();                                       // 20
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vec3 GetPosition() const;                                 // 23 (+0x5c)
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vec3 GetRight() const;                                    // 25
    virtual Vec3 GetFront() const;
    virtual void SetPosition(const Vec3&);
    virtual void SetRotation(const Vec3&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);                                // 30
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;                                 // 32 (+0x80)
    virtual int getHealth() const;                                    // 33 (+0x84)
    virtual bool isDead() const;
    virtual float getSpeed() const;                                   // 35
    virtual Vec3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual glitch::scene::ISceneNode* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int);                                         // 40
    virtual void Stop();
    virtual void enable();                                            // 42 (+0xa8)
    virtual void disable();                                           // 43 (+0xac)
    virtual void init();
    virtual void clean();                                             // 45
    virtual int applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);                 // 50
    virtual void playSFX(int);

    LevelObject();
    void Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory);

protected:
    unsigned char unknown4[12];
    glitch::scene::ISceneNode* sceneNode; // +16
    unsigned char unknown20[24];
};

// Physics user data of a body: its owner and its vertical extent. The other
// arguments are not identified.
class Box2DUserInfo {
public:
    Box2DUserInfo(LevelObject* owner, float bottom, float top, float, float, bool, void*, float, float);

private:
    unsigned char storage[36];
};

class CoverObject : public LevelObject {
public:
    CoverObject();
    virtual ~CoverObject();
    void Load(const Structs::CoverObject& data);

private:
    b2Body* body; // +44
};

// Builds a static box body from the scene node's bounding box, in metres.
void CoverObject::Load(const Structs::CoverObject& data)
{
    LevelObject::Load(reinterpret_cast<const Structs::GameObjectBasic&>(data), 0);

    b2BodyDef bodyDef;
    const glitch::core::aabbox3d<float> box = sceneNode->getBoundingBox();
    const float bottom = box.MinEdge.Z + GetPosition().Z;
    const float top = box.MaxEdge.Z + GetPosition().Z;
    bodyDef.userData = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\CoverObject.cpp", 33, 0)
        Box2DUserInfo(this, bottom, top, 0.0f, 0.0f, false, reinterpret_cast<void*>(-1), 0.0f, 0.0f);
    body = PhysicAttributes::s_world->CreateBody(&bodyDef);

    b2PolygonDef shape;
    shape.vertexCount = 4;
    shape.vertices[0].Set(box.MaxEdge.X / 100.0f, box.MaxEdge.Y / 100.0f);
    shape.vertices[1].Set(box.MinEdge.X / 100.0f, box.MaxEdge.Y / 100.0f);
    shape.vertices[2].Set(box.MinEdge.X / 100.0f, box.MinEdge.Y / 100.0f);
    shape.vertices[3].Set(box.MaxEdge.X / 100.0f, box.MinEdge.Y / 100.0f);
    shape.density = 1.0f;

    Vec3 euler(0.0f, 0.0f, 0.0f);
    GetRotation().toEulerDegree(euler);
    body->CreateShape(&shape);
    body->SetXForm(b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f), euler.Z * -0.01745329252f);
}

CoverObject::~CoverObject()
{
    PhysicAttributes::s_world->DestroyBody(body);
    body = 0;
}

CoverObject::CoverObject()
{
    body = 0;
}
