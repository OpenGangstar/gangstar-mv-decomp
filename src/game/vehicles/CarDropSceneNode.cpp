// Miami Car::dropSceneNode, reconstructed from the pinned Miami listing
// (no WCH counterpart). Observed offsets: wheel count +0x84, wheel array +0x88
// (72-byte entries, scene node at +4), body node +0x27c, body pool +0x420,
// wheel pool +0x41c.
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

struct CarWheel {
    int unknown0;
    glitch::scene::ISceneNode* node;
    unsigned char pad[64];
};

class Vehicle {
public:
    void dropSceneNode();

    unsigned char pad0[0x84];
    int m_wheelCount;
    CarWheel* m_wheels;
    unsigned char pad1[0x27c - 0x8c];
    glitch::scene::ISceneNode* m_bodyNode;
    unsigned char pad2[0x41c - 0x280];
    int m_wheelPool;
    int m_bodyPool;
};

class Car : public Vehicle {
public:
    void dropSceneNode();
};

void Car::dropSceneNode()
{
    Vehicle::dropSceneNode();
    SceneNodeManager* manager = SceneNodeManager::getInstance();
    if (m_bodyNode)
        manager->drop(m_bodyPool, m_bodyNode);
    for (int i = 0; i < m_wheelCount; ++i)
        manager->drop(m_wheelPool, m_wheels[i].node);
}
