// Reconstructed from Miami retail assembly (no WCH counterpart).
// BulletTraceManager is a scene node: it registers its trace buffer
// (+0x2f0, count +0x2ec) with the scene manager (+0x110) while automatic
// culling (+0x118) is temporarily disabled.

namespace glitch { namespace scene {
enum E_CULLING_TYPE { EAC_OFF = 0, EAC_FORCE_32BIT = 0x7fffffff };

class ISceneManager {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void registerNodeForRendering(void* node, void* data, int pass, int type,
                                          int layer, int order);  // +36
};

class ISceneNode {
public:
    void setAutomaticCulling(E_CULLING_TYPE state);

protected:
    unsigned char unknown000[0x110];
    ISceneManager* sceneManager;            // +0x110
    unsigned char unknown114[0x118 - 0x114];
    E_CULLING_TYPE automaticCulling;        // +0x118
};
} }

class BulletTraceManager : public glitch::scene::ISceneNode {
public:
    bool onRegisterSceneNode();

private:
    unsigned char unknown11c[0x2ec - 0x11c];
    int traceCount;                         // +0x2ec
    unsigned char traces[4];                // +0x2f0
};

bool BulletTraceManager::onRegisterSceneNode()
{
    if (traceCount > 0) {
        glitch::scene::E_CULLING_TYPE culling = automaticCulling;
        setAutomaticCulling(glitch::scene::EAC_OFF);
        sceneManager->registerNodeForRendering(this, traces, 0, 8, 0, 0x7fffffff);
        setAutomaticCulling(culling);
    }
    return true;
}
