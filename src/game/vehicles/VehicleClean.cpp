// Reconstructed from Miami retail assembly.

class Vehicle;

class IEvent
{
public:
    IEvent(int id) : m_id(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const { return m_id; }

    int m_id;
};

class EvVehicleDeactivated : public IEvent
{
public:
    EvVehicleDeactivated(Vehicle* vehicle) : IEvent(22), m_vehicle(vehicle) {}

    Vehicle* m_vehicle;
};

class EventManager
{
public:
    static EventManager* s_eventManager;
    void raise(const IEvent& event);
};

class b2Body
{
public:
    void* GetUserData() { return m_userData; }

    char m_pad[0x90];
    void* m_userData;   // 0x90
};

class b2World
{
public:
    void DestroyBody(b2Body* body);
};

class Box2DUserInfo
{
public:
    ~Box2DUserInfo();
    static void Free(void* p);
    static void operator delete(void* p) { Free(p); }
};

class PhysicAttributes
{
public:
    static b2World* s_world;
    ~PhysicAttributes();
};

class SceneNode
{
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17();
    virtual void setVisible(bool visible);
};

class ScriptManager
{
public:
    static ScriptManager* getInstance();
    void setLockedVehicle(Vehicle* vehicle);

    char m_pad[0x328];
    Vehicle* m_lockedVehicle;   // 0x328
};

class Vehicle
{
public:
    struct LightNodeInfo
    {
        void SetVisible(bool visible);
    };

    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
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
    virtual void v44(); virtual void v45(); virtual void v46(); virtual void v47();
    virtual void v48(); virtual void v49(); virtual void v50(); virtual void v51();
    virtual void v52(); virtual void v53(); virtual void v54(); virtual void v55();
    virtual void v56(); virtual void v57(); virtual void v58(); virtual void v59();
    virtual void v60(); virtual void v61(); virtual void v62(); virtual void v63();
    virtual void v64(); virtual void v65(); virtual void v66(); virtual void v67();
    virtual void v68(); virtual void v69(); virtual void v70(); virtual void v71();
    virtual void v72();
    virtual void DestroyWheels();

    void clean();

    char m_pad04[0x18 - 0x04];
    PhysicAttributes* m_physicAttributes;   // 0x18
    char m_pad1c[0x114 - 0x1c];
    int m_x114;                             // 0x114
    char m_pad118[0x180 - 0x118];
    unsigned int m_flags180;                // 0x180
    char m_pad184[0x250 - 0x184];
    b2Body* m_collisionBody;                // 0x250
    char m_pad254[0x270 - 0x254];
    SceneNode* m_enabledSceneNode;          // 0x270
    char m_pad274[0x280 - 0x274];
    int m_x280;                             // 0x280
    char m_pad284[0x2f0 - 0x284];
    LightNodeInfo m_lights;                 // 0x2f0
    char m_pad2f1[0x3fa - 0x2f1];
    bool m_x3fa;                            // 0x3fa
};

void Vehicle::clean()
{
    if (m_collisionBody)
    {
        DestroyWheels();
        Box2DUserInfo* info = static_cast<Box2DUserInfo*>(m_collisionBody->GetUserData());
        PhysicAttributes::s_world->DestroyBody(m_collisionBody);
        m_collisionBody = 0;
        delete info;
        if (m_enabledSceneNode)
            m_enabledSceneNode->setVisible(false);
        if (m_physicAttributes)
        {
            delete m_physicAttributes;
            m_physicAttributes = 0;
        }
        EventManager::s_eventManager->raise(EvVehicleDeactivated(this));
    }
    m_x280 = 0;
    if (ScriptManager::getInstance()->m_lockedVehicle == this)
        ScriptManager::getInstance()->setLockedVehicle(0);
    m_x114 = 0;
    m_x3fa = false;
    m_flags180 &= ~0x20000000u;
    m_lights.SetVisible(false);
}
