// Miami Boat::dropSceneNode, reconstructed from the pinned Miami listing
// (no WCH counterpart). Field names describe observed use only.
namespace glitch {
namespace scene {
class ISceneNode;
}
}

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    bool drop(int pool, glitch::scene::ISceneNode* node);
};

class Vehicle {
public:
    void dropSceneNode();

    unsigned char pad0[0x27c];
    glitch::scene::ISceneNode* m_bodyNode;
    unsigned char pad1[0x41c - 0x280];
};

class Boat : public Vehicle {
public:
    void dropSceneNode();

    int m_cached41c;
    int m_cached420;
    int m_cached424;
    glitch::scene::ISceneNode* m_wakeNodeA;
    glitch::scene::ISceneNode* m_wakeNodeB;
    glitch::scene::ISceneNode* m_wakeNodeA2;
    glitch::scene::ISceneNode* m_wakeNodeB2;
    int m_wakePool;
    unsigned char pad2[0x454 - 0x43c];
    int m_bodyPool;
};

void Boat::dropSceneNode()
{
    Vehicle::dropSceneNode();
    m_cached41c = 0;
    m_cached420 = 0;
    m_cached424 = 0;
    SceneNodeManager* manager = SceneNodeManager::getInstance();
    if (m_wakeNodeA)
        manager->drop(m_wakePool, m_wakeNodeA2);
    if (m_wakeNodeB)
        manager->drop(m_wakePool, m_wakeNodeB2);
    if (m_bodyNode)
        manager->drop(m_bodyPool, m_bodyNode);
    m_wakeNodeA = 0;
    m_wakeNodeB = 0;
    m_bodyNode = 0;
    m_wakeNodeA2 = 0;
    m_wakeNodeB2 = 0;
}
