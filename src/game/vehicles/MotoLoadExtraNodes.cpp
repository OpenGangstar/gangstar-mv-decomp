// Reconstructed from Miami retail assembly.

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

class Moto
{
public:
    void loadExtraNodeElements();

    char m_pad0[0x10];
    glitch::scene::ISceneNode* m_sceneNode;     // 0x10
    char m_pad14[0x84 - 0x14];
    int m_wheelCount;                           // 0x84
    WheelInfo* m_wheels;                        // 0x88
    char m_pad8c[0x278 - 0x8c];
    glitch::scene::ISceneNode* m_bodyMorpher;   // 0x278
    char m_pad27c[0x424 - 0x27c];
    glitch::scene::ISceneNode* m_bodyNode;      // 0x424
    char m_pad428[0x454 - 0x428];
    int m_skidPool;                             // 0x454
};

void Moto::loadExtraNodeElements()
{
    Application::GetInstance();
    m_wheels[0].node = m_sceneNode->getSceneNodeFromUID("wheel_front-node");
    m_wheels[1].node = m_sceneNode->getSceneNodeFromUID("wheel_back-node");
    m_bodyMorpher = m_sceneNode->getSceneNodeFromUID("car_body-mesh-morpher");
    m_bodyNode = m_sceneNode->getSceneNodeFromUID("car_body-node");
    if (m_skidPool >= 0)
    {
        for (int i = 0; i < m_wheelCount; i++)
        {
            m_wheels[i].skidNode = SceneNodeManager::getInstance()->grab(m_skidPool, 0, 0, 0);
            m_wheels[i].skidNode->setVisible(false);
        }
    }
}
