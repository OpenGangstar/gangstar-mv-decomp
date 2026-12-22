// Reconstructed from Miami retail assembly.
// NONMATCHING: Vehicle::SetPosition 0x3482f0; see VehicleSetPosition.md.

namespace glitch {
namespace core {
template <class T> class vector3d
{
public:
    T X, Y, Z;
};
template <class T> class CMatrix4;
} // namespace core
} // namespace glitch

struct b2Vec2
{
    b2Vec2(float x_, float y_) : x(x_), y(y_) {}
    float x, y;
};

struct b2Shape
{
    char m_pad[8];
    b2Shape* m_next;    // 0x08
};

class b2Body
{
public:
    void SetXForm(const b2Vec2& position, float angle);

    char m_pad[0x38];
    float m_angle;          // 0x38
    char m_pad3c[0x64 - 0x3c];
    b2Shape* m_shapeList;   // 0x64
};

class b2World
{
public:
    void Refilter(b2Shape* shape);
};

class PhysicAttributes
{
public:
    static b2World* s_world;
};

class CollisionMesh
{
public:
    void transform(const glitch::core::CMatrix4<float>& matrix);
};

class SceneNode
{
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13();
    virtual const glitch::core::CMatrix4<float>& getAbsoluteTransformation();
    virtual void v15(); virtual void v16(); virtual void v17();
    virtual void setVisible(bool visible);
};

class LevelObject
{
public:
    static unsigned char s_nodePoolID[];

    virtual void grabSceneNode(int, int);
    virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22(); virtual void v23();
    virtual void v24(); virtual void v25(); virtual void v26(); virtual void v27();
    virtual void v28(); virtual void v29(); virtual void v30(); virtual void v31();
    virtual void v32(); virtual void v33(); virtual void v34(); virtual void v35();
    virtual void v36(); virtual void v37(); virtual void v38(); virtual void v39();
    virtual void v40(); virtual void v41(); virtual void v42(); virtual void v43();
    virtual void init();
    virtual void v45(); virtual void v46(); virtual void v47();
    virtual void v48(); virtual void v49(); virtual void v50(); virtual void v51();
    virtual void v52(); virtual void v53(); virtual void v54(); virtual void v55();
    virtual void v56(); virtual void v57(); virtual void v58(); virtual void v59();
    virtual void v60(); virtual void v61(); virtual void v62(); virtual void v63();
    virtual void v64(); virtual void v65(); virtual void v66(); virtual void v67();
    virtual void v68(); virtual void v69(); virtual void v70(); virtual void v71();
    virtual void v72(); virtual void v73();
    virtual void ResetBodyPosition();

    void OnSpawn();
    void SetPosition(const glitch::core::vector3d<float>& position);
    bool hasSceneNodePool() const { return s_nodePoolID[m_type] != 255; }

    unsigned short m_flags4;    // 0x04
    char m_pad06[0x10 - 0x06];
    SceneNode* m_sceneNode;     // 0x10
    char m_pad14[0x24 - 0x14];
    unsigned char m_type;       // 0x24
};

class Vehicle : public LevelObject
{
public:
    void OnSpawn();
    void SetPosition(const glitch::core::vector3d<float>& position);
    void SetUv(bool enable);
    void _resetLights();

    char m_pad25[0x180 - 0x25];
    unsigned int m_flags180;            // 0x180
    char m_pad184[0x21c - 0x184];
    bool m_hasBeenStolen;               // 0x21c
    char m_pad21d[0x250 - 0x21d];
    b2Body* m_collisionBody;            // 0x250
    char m_pad254[0x270 - 0x254];
    SceneNode* m_enabledSceneNode;      // 0x270
    char m_pad274[0x348 - 0x274];
    CollisionMesh m_collisionMesh;      // 0x348
};

void Vehicle::SetPosition(const glitch::core::vector3d<float>& position)
{
    LevelObject::SetPosition(position);
    if (m_sceneNode)
        m_collisionMesh.transform(m_sceneNode->getAbsoluteTransformation());
    if (m_collisionBody)
    {
        m_collisionBody->SetXForm(b2Vec2(position.X / 100.0f, position.Y / 100.0f), m_collisionBody->m_angle);
        ResetBodyPosition();
        for (b2Shape* shape = m_collisionBody->m_shapeList; shape; shape = shape->m_next)
            PhysicAttributes::s_world->Refilter(shape);
    }
}
