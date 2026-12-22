// Reconstructed from Miami retail assembly.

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

template <class T>
class vector
{
public:
    bool empty() const { return _M_start == _M_finish; }
    unsigned int size() const { return _M_finish - _M_start; }
    T& operator[](unsigned int n) { return _M_start[n]; }
    void clear()
    {
        if (_M_start != _M_finish)
            _M_finish = _M_start;
    }

    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};

class LevelObject
{
public:
    static unsigned char s_nodePoolID[];

    virtual void v0();
    virtual void dropSceneNode();
    virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22(); virtual void v23();
    virtual void v24(); virtual void v25(); virtual void v26(); virtual void v27();
    virtual void v28(); virtual void v29(); virtual void v30(); virtual void v31();
    virtual void v32(); virtual void v33(); virtual void v34(); virtual void v35();
    virtual void v36(); virtual void v37(); virtual void v38(); virtual void v39();
    virtual void v40();
    virtual void Stop();
    virtual void v42(); virtual void v43(); virtual void v44();
    virtual void clean();

    void OnDespawn();
    bool hasSceneNodePool() const { return s_nodePoolID[m_type] != 255; }

    unsigned short m_flags4;    // 0x04
    char m_pad06[0x10 - 0x06];
    SceneNode* m_sceneNode;     // 0x10
    char m_pad14[0x24 - 0x14];
    unsigned char m_type;       // 0x24
};

class Character : public LevelObject
{
public:
    void reparentToWorld();
};

class GS3DStuff
{
public:
    static void forceDespawn(LevelObject* object);
};

class Vehicle : public LevelObject
{
public:
    void OnDespawn();
    void notifyCharactersOfDespawn();
    void stopSiren();
    void repair(bool full);
    void _cleanupSounds(bool all);
    void setDriver(Character* driver);

    char m_pad25[0x74 - 0x25];
    Vehicle* aiTarget;                  // 0x74
    char m_pad78[0x280 - 0x78];
    Character* m_driver;                // 0x280
    char m_pad284[0x3cc - 0x284];
    int m_x3cc;                         // 0x3cc
    char m_pad3d0[0x410 - 0x3d0];
    vector<Character*> m_passengers;    // 0x410
};

void Vehicle::OnDespawn()
{
    notifyCharactersOfDespawn();
    LevelObject::OnDespawn();
    m_x3cc = -5000;
    m_flags4 &= ~0x1000;
    stopSiren();
    repair(false);
    Stop();
    clean();
    _cleanupSounds(true);
    aiTarget = 0;
    if (m_driver)
    {
        m_driver->m_flags4 |= 0x80;
        m_driver->reparentToWorld();
        GS3DStuff::forceDespawn(m_driver);
    }
    if (!m_passengers.empty())
    {
    for (int i = 0; (unsigned int)i < m_passengers.size(); i++)
    {
        if (m_passengers[i])
        {
            m_passengers[i]->m_flags4 |= 0x80;
            m_passengers[i]->reparentToWorld();
            GS3DStuff::forceDespawn(m_passengers[i]);
        }
    }
    m_passengers.clear();
    }
    setDriver(0);
    if (hasSceneNodePool())
        dropSceneNode();
    else
        m_sceneNode->setVisible(false);
}
