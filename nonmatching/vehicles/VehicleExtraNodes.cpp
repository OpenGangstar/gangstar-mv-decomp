// Reconstructed from Miami retail assembly.
// BLOCKED: Car/Helicopter::loadExtraNodeElements; see VehicleExtraNodes.md.

class LevelObject;

namespace glitch { namespace scene {
class ISceneNode
{
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17();
    virtual void setVisible(bool visible);

    ISceneNode* getSceneNodeFromUID(const char* uid);
};
} }

class Application
{
public:
    static Application* GetInstance();
};

class SceneNodeManager
{
public:
    static SceneNodeManager* getInstance();
    glitch::scene::ISceneNode* grab(int pool, LevelObject* owner, int flags, void*** userData);
};

struct WheelInfo
{
    glitch::scene::ISceneNode* node;        // 0x00
    glitch::scene::ISceneNode* skidNode;    // 0x04
    char m_pad08[0x48 - 0x08];
};

class Vehicle
{
public:
    void toggleInterior(bool on);

    char m_pad0[0x10];
    glitch::scene::ISceneNode* m_sceneNode;     // 0x10
    char m_pad14[0x84 - 0x14];
    int m_wheelCount;                           // 0x84
    WheelInfo* m_wheels;                        // 0x88
    char m_pad8c[0x160 - 0x8c];
    glitch::scene::ISceneNode* m_bodySkin;      // 0x160
    glitch::scene::ISceneNode* m_interiorNode;  // 0x164
    char m_pad168[0x278 - 0x168];
    glitch::scene::ISceneNode* m_bodyNode;      // 0x278
};

class Car : public Vehicle
{
public:
    void loadExtraNodeElements();

    char m_pad27c[0x41c - 0x27c];
    int m_skidPool;                             // 0x41c
};

class Helicopter : public Vehicle
{
public:
    void loadExtraNodeElements();

    char m_pad27c[0x424 - 0x27c];
    glitch::scene::ISceneNode* m_rotorMeshes[2];        // 0x424
    glitch::scene::ISceneNode* m_rotorAlphaMeshes[2];   // 0x42c
};

void Car::loadExtraNodeElements()
{
    Application::GetInstance();
    m_wheels[0].node = m_sceneNode->getSceneNodeFromUID("wheel_front_left-node");
    m_wheels[1].node = m_sceneNode->getSceneNodeFromUID("wheel_front_right-node");
    m_wheels[2].node = m_sceneNode->getSceneNodeFromUID("wheel_back_left-node");
    m_wheels[3].node = m_sceneNode->getSceneNodeFromUID("wheel_back_right-node");
    if (m_skidPool >= 0)
    {
        for (int i = 0; i < m_wheelCount; i++)
        {
            m_wheels[i].skidNode = SceneNodeManager::getInstance()->grab(m_skidPool, 0, 0, 0);
            m_wheels[i].skidNode->setVisible(false);
        }
    }
    m_interiorNode = m_sceneNode->getSceneNodeFromUID("interior-node");
    m_bodyNode = m_sceneNode->getSceneNodeFromUID("root-node");
    m_bodySkin = m_sceneNode->getSceneNodeFromUID("car_body-mesh-morpher-skin");
    toggleInterior(false);
}

void Helicopter::loadExtraNodeElements()
{
    Application::GetInstance();
    m_rotorMeshes[0] = m_sceneNode->getSceneNodeFromUID("Helis_00-mesh");
    m_rotorMeshes[1] = m_sceneNode->getSceneNodeFromUID("Helis_01-mesh");
    m_rotorAlphaMeshes[0] = m_sceneNode->getSceneNodeFromUID("Helis_00_alpha-mesh");
    m_rotorAlphaMeshes[1] = m_sceneNode->getSceneNodeFromUID("Helis_01_alpha-mesh");
    m_wheels[0].node = m_sceneNode->getSceneNodeFromUID("wheel_front_left-node");
    m_wheels[1].node = m_sceneNode->getSceneNodeFromUID("wheel_front_right-node");
    m_wheels[2].node = m_sceneNode->getSceneNodeFromUID("wheel_back_left-node");
    m_wheels[3].node = m_sceneNode->getSceneNodeFromUID("wheel_back_right-node");
    m_interiorNode = m_sceneNode->getSceneNodeFromUID("interior-node");
    m_bodyNode = m_sceneNode->getSceneNodeFromUID("car_body-node");
    m_bodySkin = m_sceneNode->getSceneNodeFromUID("car_body-mesh-morpher-skin");
    toggleInterior(false);
}
