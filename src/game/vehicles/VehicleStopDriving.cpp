// Reconstructed from Miami retail assembly.

class Trail;

class TrailMgr
{
public:
    void FreeTrail(Trail* trail);
};

class GS3DStuff
{
public:
    static TrailMgr* GetTrailMgr();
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

class SoundManager
{
public:
    static SoundManager* getInstance();
    void stop(int sound, int handle, float fadeTime);
    void stopRadio();

    char m_pad[0x22c];
    int m_radioStation;     // 0x22c
};

class Character
{
public:
    virtual void characterVirtual();
};

class PlayerBase
{
public:
    virtual void playerBaseVirtual();
};

class Player : public PlayerBase, public Character
{
public:
    static Player* s_player;
};

struct VehicleWheel
{
    int m_x0;
    SceneNode* m_node;      // 0x04
    char m_pad08[0x44 - 0x08];
    Trail* m_trail;         // 0x44
};

class Vehicle
{
public:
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
    virtual void stopEngineSounds();

    void stopDriving();
    void _cleanupSounds(bool all);

    unsigned short m_flags4;            // 0x04
    char m_pad06[0x84 - 0x06];
    int m_wheelCount;                   // 0x84
    VehicleWheel* m_wheels;             // 0x88
    char m_pad8c[0xc8 - 0x8c];
    int m_radioStation;                 // 0xc8
    int m_engineSound;                  // 0xcc
    int m_engineSound2;                 // 0xd0
    int m_engineHandle;                 // 0xd4
    int m_engineHandle2;                // 0xd8
    char m_paddc[0x180 - 0xdc];
    unsigned int m_flags180;            // 0x180
    char m_pad184[0x1e4 - 0x184];
    int m_x1e4;                         // 0x1e4
    char m_pad1e8[0x280 - 0x1e8];
    Character* m_driver;                // 0x280
    char m_pad284[0x2b0 - 0x284];
    int m_skidHandle;                   // 0x2b0
    bool m_skidPlaying;                 // 0x2b4
    char m_pad2b5[0x390 - 0x2b5];
    bool m_x390;                        // 0x390
    bool m_x391;                        // 0x391
    char m_pad392[0x3dc - 0x392];
    int m_x3dc;                         // 0x3dc
    int m_x3e0;                         // 0x3e0
    int m_x3e4;                         // 0x3e4
    int m_x3e8;                         // 0x3e8
};

void Vehicle::stopDriving()
{
    _cleanupSounds(false);
    for (int i = 0; i < m_wheelCount; i++)
    {
        if (m_wheels[i].m_node)
            m_wheels[i].m_node->setVisible(false);
    }
    Character* driver = m_driver;
    if (Player::s_player == driver)
    {
        for (int i = 0; i < m_wheelCount; i++)
        {
            if (m_wheels[i].m_trail)
            {
                GS3DStuff::GetTrailMgr()->FreeTrail(m_wheels[i].m_trail);
                m_wheels[i].m_trail = 0;
            }
        }
    }
    m_flags180 &= ~0x10u;
    m_flags4 |= 4;
    m_x3e0 = 0;
    m_x3dc = 0;
    m_x3e8 = 0;
}

void Vehicle::_cleanupSounds(bool all)
{
    Character* driver = m_driver;
    if (Player::s_player == driver)
    {
        m_radioStation = SoundManager::getInstance()->m_radioStation;
        SoundManager::getInstance()->stopRadio();
        SoundManager::getInstance()->stop(299, -1, 0.0f);
        SoundManager::getInstance()->stop(282, -1, 0.0f);
        m_x390 = false;
        m_x391 = false;
    }
    else
    {
        if (m_engineHandle != -1)
        {
            SoundManager::getInstance()->stop(m_engineSound, m_engineHandle, 1000.0f);
            m_engineHandle = -1;
        }
        if (m_engineHandle2 != -1)
        {
            SoundManager::getInstance()->stop(m_engineSound2, m_engineHandle2, 1000.0f);
            m_engineHandle2 = -1;
        }
    }
    m_x1e4 = 2;
    stopEngineSounds();
    if (all && m_skidPlaying)
    {
        SoundManager::getInstance()->stop(288, m_skidHandle, 0.0f);
        m_skidHandle = -1;
        m_skidPlaying = false;
    }
}
